import { getUser } from "@netlify/identity";
import { getDatabase } from "@netlify/database";
import type { Config } from "@netlify/functions";
const db = getDatabase();
export default async (req: Request) => {
  const actor = await getUser();
  if (!actor) return Response.json({ error: "Unauthorized" }, { status: 401 });
  if (!actor.roles?.includes("admin")) return Response.json({ error: "Forbidden" }, { status: 403 });
  if (req.method !== "POST") return new Response("Method not allowed", { status: 405 });
  let body: { userId?: string; delta?: number; reason?: string };
  try { body = await req.json(); } catch { return Response.json({ error: "Invalid JSON" }, { status: 400 }); }
  const userId = String(body.userId ?? "").trim();
  const delta = Number(body.delta);
  const reason = String(body.reason ?? "").trim().slice(0, 240);
  if (!userId || !Number.isSafeInteger(delta) || delta === 0 || Math.abs(delta) > 100000 || !reason) return Response.json({ error: "Enter a member ID, a non-zero whole-number adjustment (up to 100,000), and a reason." }, { status: 400 });
  const client = await db.pool.connect();
  try {
    await client.query("BEGIN");
    const account = await client.query("SELECT balance FROM rewards_points_accounts WHERE identity_user_id = $1 FOR UPDATE", [userId]);
    if (!account.rowCount) { await client.query("ROLLBACK"); return Response.json({ error: "Member account not found." }, { status: 404 }); }
    const next = Number(account.rows[0].balance) + delta;
    if (next < 0) { await client.query("ROLLBACK"); return Response.json({ error: "This adjustment would make the balance negative." }, { status: 409 }); }
    await client.query("UPDATE rewards_points_accounts SET balance = $2, updated_at = NOW() WHERE identity_user_id = $1", [userId, next]);
    await client.query("INSERT INTO rewards_points_ledger (identity_user_id, delta, reason, actor_identity_user_id) VALUES ($1, $2, $3, $4)", [userId, delta, reason, actor.id]);
    await client.query("COMMIT");
    return Response.json({ success: true, balance: next });
  } catch (error) {
    await client.query("ROLLBACK");
    console.error("Admin points adjustment failed", error);
    return Response.json({ error: "Could not save the points adjustment." }, { status: 500 });
  } finally { client.release(); }
};
export const config: Config = { path: "/api/admin/points" };

import { getUser } from "@netlify/identity";
import { getDatabase } from "@netlify/database";
import type { Config } from "@netlify/functions";
const db = getDatabase();
export default async () => {
  const user = await getUser();
  if (!user) return Response.json({ error: "Unauthorized" }, { status: 401 });
  const rows = await db.sql`SELECT delta, reason, created_at FROM rewards_points_ledger WHERE identity_user_id = ${user.id} ORDER BY created_at DESC LIMIT 100`;
  return Response.json(rows.map(row => ({ ...row, delta: Number(row.delta) })));
};
export const config: Config = { path: "/api/points" };

import { getUser } from "@netlify/identity";
import { getDatabase } from "@netlify/database";
import type { Config } from "@netlify/functions";
const db = getDatabase();
export default async () => {
  const user = await getUser();
  if (!user) return Response.json({ error: "Unauthorized" }, { status: 401 });
  const rows = await db.sql`SELECT balance FROM rewards_points_accounts WHERE identity_user_id = ${user.id}`;
  return Response.json({ balance: Number(rows[0]?.balance ?? 0) });
};
export const config: Config = { path: "/api/me" };

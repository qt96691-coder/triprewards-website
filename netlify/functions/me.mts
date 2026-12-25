import { getUser } from "@netlify/identity";
import { getDatabase } from "@netlify/database";
import type { Config } from "@netlify/functions";
const db = getDatabase();
export default async () => {
  const user = await getUser();
  if (!user) return Response.json({ error: "Unauthorized" }, { status: 401 });
  const rows = await db.sql`
    SELECT a.balance,
      COALESCE(SUM(CASE WHEN l.delta > 0 THEN l.delta ELSE 0 END), 0) AS lifetime_earned
    FROM rewards_points_accounts a
    LEFT JOIN rewards_points_ledger l ON l.identity_user_id = a.identity_user_id
    WHERE a.identity_user_id = ${user.id}
    GROUP BY a.identity_user_id, a.balance
  `;
  const balance = Number(rows[0]?.balance ?? 0);
  const lifetimeEarned = Number(rows[0]?.lifetime_earned ?? 0);
  const tier = lifetimeEarned >= 7000 ? "Diamond" : lifetimeEarned >= 3000 ? "Platinum" : lifetimeEarned >= 1000 ? "Gold" : "Silver";
  return Response.json({ balance, lifetimeEarned, tier });
};
export const config: Config = { path: "/api/me" };

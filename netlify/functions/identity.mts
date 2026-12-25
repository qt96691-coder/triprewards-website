import type { UserSignupEvent } from "@netlify/functions";
import { getDatabase } from "@netlify/database";
const db = getDatabase();
export default {
  async userSignup(event: UserSignupEvent) {
    const email = event.user.email;
    if (!email) return;
    await db.sql`INSERT INTO rewards_members (identity_user_id, email) VALUES (${event.user.id}, ${email}) ON CONFLICT (identity_user_id) DO UPDATE SET email = EXCLUDED.email`;
    await db.sql`INSERT INTO rewards_points_accounts (identity_user_id, balance) VALUES (${event.user.id}, 0) ON CONFLICT (identity_user_id) DO NOTHING`;
    const initialAdminEmail = Netlify.env.get("INITIAL_ADMIN_EMAIL")?.trim().toLowerCase();
    const roles = initialAdminEmail && email.toLowerCase() === initialAdminEmail ? ["admin"] : ["member"];
    return { user: { ...event.user, appMetadata: { ...event.user.appMetadata, roles } } };
  }
};

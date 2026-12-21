# Expense Manager setup
1. In Supabase project **xjspawizazyabdxttcay**, open SQL Editor and run the complete contents of `schema.sql`.
2. In Supabase Authentication → URL Configuration set **Site URL** to `https://app-fahim.github.io/expense/`.
3. Add this exact URL to **Redirect URLs**: `https://app-fahim.github.io/expense/**`.
4. In Authentication → Providers → Email, keep Email provider enabled. If email confirmation is enabled, confirm using the email link; it should return to the GitHub Pages app.
5. In GitHub repository Settings → Pages, choose **Deploy from a branch**, branch **main**, folder **/(root)**, then Save.
6. Open https://app-fahim.github.io/expense/ on PC or Android. Sign up/sign in. On Android Chrome, use menu → Install app / Add to Home screen.
## Notes
- The browser uses the Supabase publishable key; never replace it with a service-role key.
- The SQL creates per-user row-level security. Each signed-in user can access only their own transactions.
- The app stores data in Supabase cloud; currency conversion uses the public open.er-api.com endpoint and is an indicative rate.
- If the app says database setup needed, run schema.sql first.

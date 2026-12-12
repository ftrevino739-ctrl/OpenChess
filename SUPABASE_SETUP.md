# Supabase setup

OpenChess uses Supabase Auth for email/password accounts and OAuth providers. The browser integration is configured for the OpenChess Supabase project; this guide completes provider setup and verifies sign-in.

## 1. Add the public project settings

In Supabase, open **Project Settings → API** and copy:

- **Project URL**
- **anon / public (publishable) key**

The supplied project URL and public publishable key are already in the root `auth-config.js`. You do not need to add GitHub variables for the current deployment. If you later want to override them at build time, add `SUPABASE_URL` and `SUPABASE_ANON_KEY` under **Settings → Secrets and variables → Actions → Variables**. The publishable key is public browser configuration; never use a `service_role` key.

For local development, you can also put both in the root `auth-config.js` file:

```js
const authConfig = {
  supabaseUrl: "https://YOUR_PROJECT_REF.supabase.co",
  supabaseAnonKey: "YOUR_PUBLIC_ANON_OR_PUBLISHABLE_KEY"
};
```

These values are public browser configuration. Do not use a `service_role` key here.

## 2. Create the profiles table

Open **SQL Editor → New query**, paste the contents of `supabase/schema.sql`, and run it. The migration creates:

- A profile row when a new Supabase Auth user is created.
- A case-insensitive unique username.
- Row Level Security policies. Usernames are readable; each signed-in user can create or update only their own row.

## 3. Set the site URLs

In **Authentication → URL Configuration**:

- Site URL: `https://ftrevino739-ctrl.github.io/OpenChess/`
- Additional redirect URL: `https://ftrevino739-ctrl.github.io/OpenChess/`
- Local development URL: `http://localhost:8000/`

The application sends users back to the current OpenChess page after authentication.

## 4. Enable sign-in providers

In **Authentication → Sign In / Providers**, enable the providers you plan to use: Google, Apple, Azure (Microsoft), GitHub, and Discord.

For each provider:

1. Create an OAuth application in that provider's developer console.
2. Copy the provider's client ID and client secret into that provider's Supabase settings.
3. Add this Supabase callback URL to the provider's allowed callback/redirect URLs: `https://beuxiqvrfgvbxxefuadr.supabase.co/auth/v1/callback`.
4. Save and enable the provider.

Provider credentials belong in the Supabase dashboard, never in this GitHub repository or browser JavaScript.

## 5. Test

After adding the repository variables, run **Actions → Deploy OpenChess to GitHub Pages → Run workflow** (or push a commit). The workflow generates `auth-config.js` during the build. Then:

1. Open the Pages site in a private browser window.
2. Create an account using email and password.
3. Confirm the email if email confirmation is enabled.
4. Sign in again and check that the account name is shown.
5. Test each OAuth provider after it has been configured.

## Current connection state

The browser client is configured with the supplied project URL and publishable key, and the profile schema is ready. Real OAuth sign-in still depends on enabling each provider and entering its OAuth client ID/secret in Supabase, then registering the Supabase callback URL in that provider's developer console.

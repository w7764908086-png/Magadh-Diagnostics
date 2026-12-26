# Magadh Diagnostics — Development Build 0.1

## What is ready in this build
- Original V3.3 HTML UI copied into `public/index.html`; original is preserved separately in `reference/`.
- Vite project scaffold for website development.
- Capacitor configuration for the planned Android wrapper.
- Supabase JS client configured through local environment variables.
- Auth helper functions: get session, sign in, sign up, sign out, and listen for auth changes.
- `current_app_role()` RPC lookup wired because its existence and definition were supplied and reviewed.
- Existing public table names recorded in `src/data/schema-map.js`.
- Read-only schema audit SQL copied into `docs/`.

## Important: not yet production-ready
No database CRUD is enabled yet. The full table columns, foreign keys, RLS policies, trigger list, and Storage bucket results are still required. This is deliberate: guessing field names or access rules could corrupt data or expose patient information.

The HTML still contains prototype/demo behaviour and a client-side role selector. It must not be used for real patient data until authentication, server-side authorization, consent, audit logging, private report storage, and the workflows are implemented and tested.

## Run locally
1. Install Node.js LTS.
2. Copy `.env.example` to `.env.local`.
3. Add the Supabase Project URL and publishable/anon key. Never use a `service_role` key in the browser or this file.
4. Run `npm install`.
5. Run `npm run dev`.

## Android (after website build is verified)
- `npm run build`
- `npx cap add android` (one-time)
- `npx cap sync android`
- `npx cap open android`

## Next required input
Share all result sets from `docs/00_read_only_schema_audit.sql`: columns, constraints/FKs, RLS status, policies, triggers, public functions, and Storage buckets. Then exact schema mappings and secure CRUD can be implemented without changing existing data structures blindly.
Deployment update

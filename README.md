# Alaa Hassan booking page

Arabic/English static booking page. Booking requests are sent directly to your Supabase project. The public website is permitted to insert requests only; it cannot read them.

## Configure Supabase

1. In Supabase, open **SQL Editor**, run [`supabase/schema.sql`](supabase/schema.sql), and confirm the `booking_requests` table was created.
2. In **Project Settings → API**, copy the Project URL and the anon/publishable key. Put them into `config.js` as `url` and `anonKey`.
3. Never use a `service_role` or secret key in this public repository. Keep the table's row-level security enabled and do not add public `SELECT` policies.
4. Keep booking data in the private Supabase dashboard. To download it, open **Table Editor → booking_requests → Export** and choose CSV.

The anon key is designed to be public; the SQL policy limits it to inserting rows. Anyone can still submit public requests, so add CAPTCHA/rate limiting before promoting the site broadly. Do not collect sensitive health details in the optional notes field. Publish a privacy notice and define how long booking data is retained before accepting real clients.

## Publish with GitHub Pages

1. Commit the configured `config.js` to the `main` branch.
2. In the repository, open **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, select `main` and `/(root)`, then save.
4. GitHub Pages will show the public URL after its first deployment. Open that URL and submit a test request; verify it appears in Supabase before sharing the page.

`config.js` contains public client configuration, not a password. Do not put private keys or customer data in this repository.

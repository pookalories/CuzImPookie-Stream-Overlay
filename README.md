CUZIMPOOKIE STREAM OVERLAY — SETUP

FILES
- index.html: Overlay + independent Admin Control Panel
- supabase-setup.sql: Database table, security policies and Realtime setup

1) Create a NEW Supabase project
Do not use the Pookalories Supabase project. This overlay is independent.
Create a project at https://supabase.com/dashboard.

2) Configure the database
Open SQL Editor in the new project, paste supabase-setup.sql and run it.

3) Create the Admin account
Open Authentication > Providers > Email and make sure Email is enabled.
Open the Admin URL, enter the Supabase Project URL, anon/publishable key,
your email and a strong password. Press "Admin-Konto erstellen".
If email confirmation is enabled, confirm the email first, then log in.

SECURITY:
After creating your admin account, disable public sign-ups in Supabase
Authentication settings. The first authenticated account that creates the
room row becomes its owner. Do not share the Admin password.

4) GitHub Pages
The repository is private. Enable Pages from main / root in Settings > Pages.
GitHub Pages publishes a public website even when the source repository is
private (availability of private-repo Pages depends on the GitHub plan).
The overlay URL is public; admin writes are protected by Supabase Auth + RLS.

5) Use it
Admin URL:
https://pookalories.github.io/CuzImPookie-Stream-Overlay/?admin=1

In the Admin Control Panel:
- Enter Supabase URL and anon/publishable key.
- Create your admin account once, then log in.
- Change a setting. It is saved locally and pushed through Supabase Realtime.
- Copy the OBS URL and paste it into an OBS Browser Source.

The OBS URL contains the Supabase project URL and public anon/publishable key.
Those values are designed to be public. NEVER use a service_role or secret key
in the browser or in OBS.

SCOPE
Visual settings (accent, background, opacity, chat width, blur, radius,
visibility toggles and channel) sync from Admin to OBS.
Twitch chat remains a public read-only IRC connection.
Follower/subscriber/donation test buttons are demo events. Real Twitch EventSub
and donation-provider events require a separate authenticated server integration.


ADMIN PANEL EXTENSIONS
- Design Studio: font, animation style, gradient background and widget positioning sliders.
- Presets: Clean, Neon, Minimal and Gaming.
- Widget visibility controls for chat and latest events remain in Display settings.
- Alert appearance controls are prepared for test events. Real Twitch EventSub alerts
  are not connected yet and require a separate authenticated integration.
- Safety controls: global Panic Screen, hide chat, hide latest events, and blur
  usernames in chat/latest-event labels.

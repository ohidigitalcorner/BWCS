# Brotherhood Warrior Cricket Team — Messenger & Live Score Counter

A WhatsApp-style real-time team chat, match availability hub, squad roster, and ball-by-ball **Live Score Counter** built for **PC** and **Android**.

## Quick Start (PC & Android)

1. Start the server (or double-click `start-brotherhood-warrior.bat`):
   ```bash
   npm start
   ```
2. **On PC**: Open `http://localhost:3000` in Chrome or Edge.
   - Click the **Install App** icon in the address bar (or the `📲` button in the app rail) to install it as a native-feeling Windows Desktop App!
3. **On Android**: Connect your Android phone to the same Wi-Fi, open the `Android/LAN` URL printed in the terminal (e.g. `http://192.168.x.x:3000`) in Chrome, and tap **Add to Home screen / Install app**.

## Demo Login Credentials
- Click any player pill on the sign-in screen for 1-tap sign-in, or log in manually:
  - Username: `arif` (Captain), `rafi`, `tanvir`, `sakib`, `mehedi`, `nabil`
  - Password: `warrior123`
- Or switch to **Join Squad** to register a new player account.

## Included Features
- **WhatsApp-style Chat (PC Split-Pane + Android Bottom Nav)**: Group channels (`Brotherhood Warrior Squad`, `Team Announcements`, `Match Day XI & Strategy`, `Bowling & Net Practice`), 1-on-1 DMs, typing indicators, blue `✓✓` read receipts, replies, emoji reactions, pinned messages, photo sharing, and voice notes.
- **Live Score Count Feature**: Real-time ball-by-ball cricket scorer synced via WebSockets to all connected PC & Android devices — runs (`0-6`), `Wide`, `No Ball`, `Bye`, `Leg Bye`, `Wicket` with dismissal type & next batter, `Undo Ball`, `Swap Strike`, `2nd Innings` target chase mode, Batting/Bowling Scorecard, Over-by-Over history, and 1-tap **Post Live Score to Chat**.
- **Match Availability Polls & RSVP**: Create live polls in chat and RSVP (`In` / `Maybe` / `Out`) on upcoming fixtures.
- **Squad Roster**: Player jersey numbers, cricket roles, batting/bowling styles, live online status, and 1-tap DM.

## Going Live Online (Access From Anywhere on PC & Android)

### Option A: 24/7 Cloud Hosting on Render (Recommended)
1. Push this project to a GitHub repository.
2. In **Render**, click **New + -> Blueprint** and connect your GitHub repo (`render.yaml` is already included!).
3. Set your environment variables in Render:
   - `INVITE_CODE`: e.g. `BW-2026` (only teammates with this code can register!)
   - `HIDE_DEMO_LOGIN`: `true`
   - *(Optional for 4G/5G Video Calls)* `TURN_URL`, `TURN_USERNAME`, `TURN_CREDENTIAL` (e.g. from Metered.ca free TURN plan).
4. Once deployed, Render gives you a permanent `https://...onrender.com` URL:
   - **Android & PC**: Open the HTTPS link, log in as Admin (`admin` / `admin123`), **change the default admin password** in `⚙️ Profile -> Change Password`, and tap **Install App**!
   - **Public Live Scoreboard**: Share `https://your-app.onrender.com/live/<matchId>` (via the `🔗 Public Score Link` button in Score Count) so anyone can watch live scores without logging in.

### Option B: Free Instant HTTPS from Your PC (Cloudflare Tunnel)
If you want to host from your own Windows PC without router port-forwarding:
1. Run `npm start`
2. Run `cloudflared tunnel --url http://localhost:3000`
3. Share the generated `https://...trycloudflare.com` URL with your team.

## Optional: Building a Native Android APK with Capacitor
`capacitor.config.json` is pre-configured (`com.brotherhoodwarrior.cricket`). When Android Studio & JDK are installed:
```bash
npm install @capacitor/core @capacitor/cli @capacitor/android
npx cap add android
npx cap sync
npx cap open android
```

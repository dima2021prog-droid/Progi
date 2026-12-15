# TENGRI VPN — Android

Android VPN client powered by sing-box. Supports VLESS/Reality through the sing-box core and Android's native VPN permission flow.

## Build APK

1. Open **Actions** and run **Build Android APK** (or push a commit).
2. Download the `tengri-vpn-debug-apk` artifact from the completed workflow.
3. Install the APK on Android 7.0 (API 24) or newer.
4. In the app, paste a real `vless://` share link supplied by your VPN server, then tap **Connect**.
5. Android will show its VPN permission dialog the first time.

The repository does not contain real server credentials. Configure your own server link at runtime, or connect a backend subscription in a future release.

## Important security notes

- Never commit `.env`, private keys, bot tokens, server passwords, UUIDs, or subscription URLs containing credentials.
- `.env.example` contains placeholders only. Android apps cannot safely keep server-side secrets in an env file; APK contents can be inspected.
- Keep 3x-ui credentials and management API tokens on your private backend. The mobile app should receive only client subscription links.
- A successful UI build does not prove a server is reachable. A real connection requires a running compatible server and valid credentials.

## Stack

- Flutter / Dart
- sing_box Flutter plugin (sing-box / libbox)
- Android `VpnService` provided by the plugin

## License

Review the licenses of Flutter dependencies and sing-box components before redistribution.

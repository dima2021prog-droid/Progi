# Security policy

- Never commit real `.env` files, API keys, bot tokens, private keys, UUIDs, passwords, or subscription URLs with embedded credentials.
- The mobile app accepts client-side connection links at runtime. Do not embed 3x-ui administrator credentials in the APK.
- Configure server-side secrets only on a trusted backend/VPS.
- If a credential was committed accidentally, revoke/rotate it; deleting the file in a later commit is not sufficient.
- Report security issues privately to the repository owner.

# TENGRI VPN backend (initial scaffold)

This directory contains the first deployable API foundation for the Android client.

## Run locally

```bash
cd backend
python -m venv .venv
# Linux/macOS:
source .venv/bin/activate
# Windows PowerShell:
# .venv\\Scripts\\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

Open `/health`, `/api/v1/plans`, or `/docs`.

## Deploy with Docker

```bash
docker build -t tengri-vpn-api .
docker run --env-file .env -p 8000:8000 tengri-vpn-api
```

## Current scope and important limitations

- Implemented: health endpoint and the four subscription plan records (30/90/180/365 days).
- Not yet implemented: Telegram identity linking, user database, RollyPay payment creation and verified callbacks/polling, 3x-ui provisioning, subscription delivery, expiry handling, admin operations, and integration with the existing Telegram bot.
- The API currently does **not** create payments or VPN accounts. Do not present this scaffold as a production VPN service.
- The original Python bot source from the supplied archive still needs to be imported and adapted into this package, then tested against test instances of RollyPay and 3x-ui.

Keep real credentials and database files on the server. Commit only this template, never a runtime `.env` or SQLite database.

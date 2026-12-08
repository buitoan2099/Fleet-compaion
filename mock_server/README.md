# mock_server

Local Dart [shelf](https://pub.dev/packages/shelf) server that stands in for the Fleet Companion backend during development.

```bash
PORT=8081 dart run bin/server.dart
```

Port 8081 is the app's default (`8080` is often taken by other local tools). Reach it from:

| Client | URL |
| --- | --- |
| Android emulator | `http://10.0.2.2:8081` |
| iOS Simulator | `http://localhost:8081` |
| Physical device (same Wi-Fi) | `http://<your-LAN-IP>:8081` – pass with `--dart-define=API_URL=…` |

## Endpoints

Errors are `{"error": "<code>"}` JSON.

| Endpoint | Purpose |
| --- | --- |
| `GET /health` | Liveness |
| `POST /auth/login` | `{phone, password}` → `{accessToken, refreshToken, expiresIn, user}`; `401 invalid_credentials` |
| `POST /auth/refresh` | Rotates the refresh token. Reusing an old one → `401 refresh_token_reused` and revokes the whole session |
| `POST /auth/logout` | Revokes the session of the given refresh token (`204`) |
| `GET /me` | Requires `Authorization: Bearer <access>`; `401 unauthorized` when missing or expired |

Test accounts: `0901234567` / `123456`, `0912345678` / `123456`, `0913216520` / `123456`. State is in memory only – restarting the server signs everyone out.

| Env var | Default | Meaning |
| --- | --- | --- |
| `PORT` | `8081` | Listen port |
| `ACCESS_TTL_SEC` | `300` | Access token lifetime (set e.g. `30` to exercise refresh) |

Tests call the handler in-process (no port): `dart test`.

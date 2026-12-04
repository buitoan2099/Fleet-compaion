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

## Status

Currently only a skeleton (`GET /`, `GET /echo/<message>`). Planned endpoints:

| Endpoint | Purpose |
| --- | --- |
| `POST /auth/login` | Sign-in, returns a token |
| `POST /trips` (idempotent by trip id), `GET /trips` | Trip sync |
| `WS /telemetry` | Optional live telemetry |
| `POST /uploads`, `HEAD /uploads/{id}`, `PATCH /uploads/{id}`, `POST /uploads/{id}/complete` | Resumable chunked evidence upload (tus-style), SHA-256 verification |
| `POST /devices` | Store FCM tokens |

Planned fault-injection flags (environment variables) to test retry and resume logic: `FAIL_RATE`, `LATENCY_MS`, `DROP_AFTER_BYTES`, `ACK_LOSS`.

## Docker

```bash
docker build . -t fleet-mock-server
docker run -it -p 8081:8081 -e PORT=8081 fleet-mock-server
```

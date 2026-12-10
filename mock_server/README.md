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
| `PUT /trips/<id>` | Bearer. `{startedAt, status, endedAt?, interruptReason?, distanceM?}` → trip. Idempotent (client-generated id); `400 invalid_trip`, `403 forbidden` |
| `PUT /trips/<id>/points` | Bearer. `{points: [{seq, lat, lng, recordedAtMs, …}]}` → `{ackSeq}` (highest seq stored contiguously from 1). Duplicate seqs are ignored; `404 trip_not_found` until the trip is PUT |
| `GET /trips` | Bearer. Trips of the caller with `pointCount`, `ackSeq` |
| `GET /trips/<id>/points` | Bearer. `{ackSeq, count, points}` – check that nothing is missing or duplicated |
| `PUT /incidents/<id>` | Bearer. `{type, occurredAt, tripId?, note?}` → incident. Idempotent; `400 invalid_incident`, `403 forbidden` |
| `POST /uploads` | Bearer. `{incidentId, fileName, size, sha256, mime?}` → `{uploadId, offset, chunkSize, state, …}`. Same user + incident + sha256 returns the existing session with its current offset; `400 invalid_upload`, `413 file_too_large` |
| `HEAD /uploads/<id>` | Bearer. Current offset in `Upload-Offset` / `Upload-Length` headers; `404 upload_not_found` for unknown or another user's upload, `404 upload_expired` for an abandoned one |
| `PATCH /uploads/<id>` | Bearer, header `Upload-Offset`, raw body. Appends at that offset → `204` with the new `Upload-Offset` once the bytes are fsynced; the offset is the length of the stored file. Wrong offset or another PATCH in progress → `409 offset_mismatch` (headers carry the real offset); `400 missing_upload_offset` |
| `POST /uploads/<id>/complete` | Bearer. Checks SHA-256 of the stored file → upload with `state: verified`; incomplete → `409 upload_incomplete`; hash differs → `422 sha256_mismatch` (offset reset to 0) |
| `GET /incidents/<id>/evidence` | Bearer. Verified files of the incident |

Test accounts: `0901234567` / `123456`, `0912345678` / `123456`, `0913216520` / `123456`. State is in memory only – restarting the server signs everyone out.

| Env var | Default | Meaning |
| --- | --- | --- |
| `PORT` | `8081` | Listen port |
| `ACCESS_TTL_SEC` | `300` | Access token lifetime (set e.g. `30` to exercise refresh) |
| `FAIL_RATE` | `0` | Share of `/trips*`, `/uploads*`, `/incidents*` requests answered `500` before being processed |
| `ACK_LOSS` | `0` | Share of successful requests on those paths answered `502` after being processed (lost response) |
| `LATENCY_MS` | `0` | Extra delay for each request on those paths |
| `DROP_AFTER_BYTES` | – | Each `PATCH /uploads/<id>` stores at most this many bytes, then answers `500 injected_drop` (simulates a dropped connection mid-body) |
| `UPLOAD_TTL_SEC` | `86400` | An unverified upload with no request for this long is deleted (session and partial file); the next request gets `404 upload_expired`. Verified files never expire |
| `STORAGE_DIR` | `storage` | Where uploaded files go (`<dir>/uploads/*.part` while uploading, `<dir>/evidence/<incident>/` once verified) |

On start the server deletes partial files left in `<STORAGE_DIR>/uploads/` by a previous run (sessions are in memory, so they belong to nobody).

Tests call the handler in-process (no port): `dart test`.

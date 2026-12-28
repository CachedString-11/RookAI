# Rook API

A Windows-friendly local API gateway for Ollama, with a browser dashboard.

## Run

Run `bin/API/EXE/RookAPI.app.exe` on Windows. Rook opens its dashboard automatically. If port 8787 is occupied, it tries the next available port and prints the actual address. Keep the console open while using the API.

## Build

Requires Go 1.23 or newer.

```sh
go test ./...
go vet ./...
go build -trimpath -o bin/API/EXE/RookAPI.app.exe ./Scripts/Go/cmd/rookapi
```

## API

- `GET /health`
- `POST /v1/keys` — public key creation
- `GET /v1/keys/me` — inspect the bearer key itself
- `DELETE /v1/keys/me` — revoke the bearer key itself
- `POST /v1/chat` — chat completion

There is no global administrator-token login or global key-list endpoint. Each key can manage only itself. Key secrets are returned at creation and stored server-side as SHA-256 hashes.

USD allowances are plan metadata only; local Ollama does not provide billing rates, so dollar spend is not calculated or enforced.

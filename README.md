# realtime-chat

A small chat app built to explore real-time messaging, local-first data and streaming AI UI:

- **WebSocket** with reconnect backoff, ordering and message dedup
- **IndexedDB (Dexie)** offline queue that syncs when the connection returns
- **SSE** token streaming from a mock LLM, with incremental render, cancel and retry
- **Testing**: Vitest + React Testing Library, Playwright E2E, all in CI

> Status: early skeleton. Echo WebSocket server and client shell; features are being added incrementally.

## Layout

| Path      | What                                                       |
| --------- | ---------------------------------------------------------- |
| `web/`    | Vite + React + TypeScript client                           |
| `server/` | Go mock server (`net/http` + `coder/websocket`)            |

## Run locally

Requirements: Node 24, pnpm, Go 1.25+.

```sh
make install
make dev      # Go server on :8080, Vite on :5173 (proxies /ws and /api to the server)
```

## Checks

```sh
make test     # go vet/test + web lint, typecheck, unit tests
```

CI (GitHub Actions) runs lint, typecheck, test and build for both `web/` and `server/` on every push to `main` and every PR.

## License

MIT

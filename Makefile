.PHONY: dev server web install test

install:
	cd web && pnpm install
	cd server && go mod download

# Run Go server (:8080) and Vite dev server (:5173) together; Ctrl-C stops both.
dev:
	@trap 'kill 0' INT TERM EXIT; \
	(cd server && go run .) & \
	(cd web && pnpm dev) & \
	wait

server:
	cd server && go run .

web:
	cd web && pnpm dev

test:
	cd server && go test -race ./...
	cd web && pnpm lint && pnpm typecheck && pnpm test

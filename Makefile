.PHONY: build test pack docs-config
build:
	mkdir -p bin
	go build -trimpath -o bin/template-worker ./cmd/template-worker

test:
	go test ./...

pack:
	bash scripts/pack.sh dist

# Regenerate README ## Configuration from ui/extension.json (idempotent markers).
docs-config:
	python3 scripts/gen-readme-config.py .

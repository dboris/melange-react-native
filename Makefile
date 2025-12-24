.PHONY: build clean dev install watch

DUNE_ROOT := --root=.

# Build the Melange library and test app
build:
	dune build $(DUNE_ROOT) @test

# Watch mode for Melange compilation
watch:
	dune build $(DUNE_ROOT) @test --watch

# Clean build artifacts
clean:
	dune clean $(DUNE_ROOT)

# Install npm dependencies
install:
	npm install

# Start vite dev server (requires build first)
dev: build
	npm run dev

# Build and start dev server in parallel (for development)
start:
	$(MAKE) watch & npm run dev

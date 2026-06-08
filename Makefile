.PHONY: build test lint install clean

build:
	go build -o bin/booking-experts-pp-cli ./cmd/booking-experts-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/booking-experts-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/booking-experts-pp-mcp ./cmd/booking-experts-pp-mcp

install-mcp:
	go install ./cmd/booking-experts-pp-mcp

build-all: build build-mcp

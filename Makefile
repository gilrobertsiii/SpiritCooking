# Build SpiritCooking on Linux x86_64/arm64 (Blood has no prebuilt macOS Intel toolchain).
.PHONY: build test check run docker

BLOOD ?= blood
BIN ?= target/spiritcooking
PORT ?= 8080
DATA ?= ./data

build:
	mkdir -p target
	$(BLOOD) build spiritcooking.main -o $(BIN) --release

check:
	$(BLOOD) check --all-errors .

test:
	$(BLOOD) test .

run: build
	SPIRIT_DATA_DIR=$(DATA) SPIRIT_PORT=$(PORT) $(BIN)

docker:
	docker build -f deploy/umbrel/Dockerfile -t spiritcooking:local .
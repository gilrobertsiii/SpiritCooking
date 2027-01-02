# Build SpiritCooking on Linux amd64 (Blood 0.0.28).
FROM debian:bookworm-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates clang lld \
    && rm -rf /var/lib/apt/lists/*
ENV PATH="/root/.blood/bin:${PATH}"
ARG BLOOD_VERSION=0.0.28
RUN curl -fsSL https://blood-lang.org/install.sh | sh
WORKDIR /src
COPY . .
RUN blood build spiritcooking.main -o /spiritcooking --release

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY --from=build /spiritcooking /usr/local/bin/spiritcooking
ENV SPIRIT_DATA_DIR=/data SPIRIT_PORT=8080
EXPOSE 8080
VOLUME ["/data"]
CMD ["spiritcooking"]
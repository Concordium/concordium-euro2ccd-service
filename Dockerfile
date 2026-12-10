FROM rust:1.85.1-bookworm AS build

WORKDIR /build

COPY . .

RUN cargo build --release --locked

FROM debian:bookworm-slim

# Install CA certificates for https endpoints and tini for signal forwarding.
RUN apt-get update \
    && apt-get install --yes --no-install-recommends ca-certificates tini \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 10001 concordium \
    && useradd --uid 10001 --gid concordium --no-create-home --shell /usr/sbin/nologin concordium \
    && install --directory --owner concordium --group concordium /var/lib/concordium-eur2ccd-service

COPY --from=build /build/target/release/concordium-eur2ccd /usr/local/bin/

USER concordium:concordium

# The service writes update.lockfile to its working directory.
WORKDIR /var/lib/concordium-eur2ccd-service

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/concordium-eur2ccd"]

# syntax=docker/dockerfile:1.7
#
# caddy-porkbun — the official Caddy image with the Porkbun DNS module and
# replace-response compiled in. Mirrors official Caddy versions:
#
#   git tag v2.11.9  →  digitaladapt/caddy-porkbun:2.11.9 + :latest
#
# No secrets belong in this repo or image; the Caddyfile (and DNS API tokens)
# live with the deployment in docker/caddy.

ARG CADDY_VERSION=2.11.9

# Official builder image already has Go + xcaddy and matches the runtime base.
FROM caddy:${CADDY_VERSION}-builder AS builder
ARG CADDY_VERSION
RUN xcaddy build v${CADDY_VERSION} \
      --with github.com/caddyserver/replace-response \
      --with github.com/caddy-dns/porkbun

FROM caddy:${CADDY_VERSION}
COPY --from=builder /usr/bin/caddy /usr/bin/caddy

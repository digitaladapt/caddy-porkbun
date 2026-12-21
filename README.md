# caddy-porkbun

Public CI-built Caddy image: official `caddy` + `replace-response` +
`caddy-dns/porkbun`.

- Image: `digitaladapt/caddy-porkbun:<caddy-version>` + `:latest` (Docker Hub)
- Tags mirror official Caddy releases (`v2.11.9` → `:2.11.9`)
- Shared CI: `private/ci/.gitea/workflows/docker-publish.yaml@v1` (bake backend)

```bash
docker buildx bake --print
docker buildx bake --set CADDY_VERSION=2.11.9 --set PLATFORMS=linux/amd64
```

See [AGENTS.md](AGENTS.md) for the release/update procedure and rules.

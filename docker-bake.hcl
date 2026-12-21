# caddy-porkbun build definition.
#
# The shared CI workflow (private/ci .gitea/workflows/docker-publish.yaml@v1,
# build-backend: bake) sets DOCKERHUB_TARGET, TAG and VERSION in the
# environment. CI sets VERSION=<v-stripped tag> and TAG=latest on release tags.
#
# Local checks:
#   docker buildx bake --print
#   docker buildx bake --set CADDY_VERSION=2.11.9

variable "DOCKERHUB_TARGET" {
  default = "digitaladapt/caddy-porkbun"
}

variable "TAG" {
  default = "latest"
}

variable "VERSION" {
  default = ""
}

variable "CADDY_VERSION" {
  default = ""
}

variable "PLATFORMS" {
  default = "linux/amd64,linux/arm64"
}

group "default" {
  targets = ["caddy-porkbun"]
}

target "caddy-porkbun" {
  context    = "."
  dockerfile = "Dockerfile"
  platforms  = split(",", PLATFORMS)
  tags = concat(
    ["${DOCKERHUB_TARGET}:${TAG}"],
    VERSION != "" ? ["${DOCKERHUB_TARGET}:${VERSION}"] : [],
  )
  args = {
    CADDY_VERSION = CADDY_VERSION != "" ? CADDY_VERSION : (VERSION != "" ? VERSION : "2.11.9")
  }
}

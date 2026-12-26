#!/usr/bin/env bash
# Smoke test for dgcosenza/headscale.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Default ENTRYPOINT (`headscale version`) matching EXPECTED_VERSION,
#      UID/GID 10001, directory ownership, and bundled BSD-3-Clause license notice.
#   2. Minimal config.yaml and local DERP map generated in tmpfs under
#      --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true,
#      running `headscale serve`, verifying live HTTP /health returns 200 OK,
#      HTTP /version matches EXPECTED_VERSION, gRPC CLI user creation works,
#      and Docker HEALTHCHECK (`headscale health`) reports healthy.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/headscale:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-headscale-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify default ENTRYPOINT, rootless UID/GID 10001, directories, and notices"
VER_OUT="$(docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE" version)"
echo "$VER_OUT"
if [ -n "${EXPECTED_VERSION}" ]; then
  grep -qF "v${EXPECTED_VERSION#v}" <<< "$VER_OUT"
else
  grep -qE "v[0-9]+\.[0-9]+\.[0-9]+" <<< "$VER_OUT"
fi

docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/var/lib/headscale"
    test "$(stat -c "%u:%g" /etc/headscale)" = "10001:10001"
    test "$(stat -c "%u:%g" /var/lib/headscale)" = "10001:10001"
    test "$(stat -c "%u:%g" /var/run/headscale)" = "10001:10001"
    test -s /usr/share/doc/headscale-notices/HEADSCALE-LICENSE
    grep -qF "BSD 3-Clause License" /usr/share/doc/headscale-notices/HEADSCALE-LICENSE
  '

echo "== 2. Verify live headscale serve, HTTP /health 200 OK, gRPC CLI, and Docker HEALTHCHECK under --network none --read-only --cap-drop ALL"
docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /etc/headscale:uid=10001,gid=10001,mode=0750,size=1m \
  --tmpfs /var/lib/headscale:uid=10001,gid=10001,mode=0750,size=64m \
  --tmpfs /var/run/headscale:uid=10001,gid=10001,mode=0750,size=16m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  --entrypoint /bin/sh \
  "$IMAGE" -euxc '
    cat > /etc/headscale/derp.yaml <<EOF
regions:
  900:
    regionid: 900
    regioncode: local
    regionname: Local Smoke DERP
    nodes:
      - name: 900a
        regionid: 900
        hostname: derp.example.test
        ipv4: 198.51.100.1
        ipv6: 2001:db8::1
        stunport: 0
        stunonly: false
        derpport: 0
EOF
    cat > /etc/headscale/config.yaml <<EOF
server_url: http://127.0.0.1:8080
listen_addr: 127.0.0.1:8080
metrics_listen_addr: 127.0.0.1:9090
grpc_listen_addr: 127.0.0.1:50443
grpc_allow_insecure: false
noise:
  private_key_path: /var/lib/headscale/noise_private.key
prefixes:
  v4: 100.64.0.0/10
  v6: fd7a:115c:a1e0::/48
  allocation: sequential
derp:
  server:
    enabled: false
  urls: []
  paths:
    - /etc/headscale/derp.yaml
  auto_update_enabled: false
disable_check_updates: true
database:
  type: sqlite
  sqlite:
    path: /var/lib/headscale/db.sqlite
    write_ahead_log: true
unix_socket: /var/run/headscale/headscale.sock
unix_socket_permission: "0770"
dns:
  magic_dns: true
  base_domain: example.test
  override_local_dns: false
  nameservers:
    global: []
log:
  level: info
  format: text
EOF
    exec /usr/local/bin/headscale serve
  ' >/dev/null

for _ in $(seq 1 30); do
  running="$(docker inspect -f '{{.State.Running}}' "$NAME")"
  if [ "$running" != "true" ]; then
    echo "ERROR: headscale container exited unexpectedly" >&2
    docker logs "$NAME" >&2 || true
    exit 1
  fi
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME" >&2 || true; exit 1; }
  sleep 2
done

if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  echo "ERROR: container did not reach healthy state" >&2
  docker inspect -f '{{json .State.Health}}' "$NAME" >&2 || true
  docker logs "$NAME" >&2 || true
  exit 1
fi
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"

docker exec -e EXPECTED_VERSION="$EXPECTED_VERSION" "$NAME" bash -euxc '
  exec 3<>/dev/tcp/127.0.0.1/8080
  printf "GET /health HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n" >&3
  HEALTH_RESP="$(cat <&3)"
  exec 3>&-
  echo "$HEALTH_RESP"
  grep -qF "HTTP/1.1 200 OK" <<< "$HEALTH_RESP"
  grep -qF "\"status\":\"pass\"" <<< "$HEALTH_RESP"

  exec 4<>/dev/tcp/127.0.0.1/8080
  printf "GET /version HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n" >&4
  VER_HTTP="$(cat <&4)"
  exec 4>&-
  echo "$VER_HTTP"
  grep -qF "HTTP/1.1 200 OK" <<< "$VER_HTTP"
  if [ -n "${EXPECTED_VERSION}" ]; then
    grep -qF "v${EXPECTED_VERSION#v}" <<< "$VER_HTTP"
  fi

  headscale health
  headscale users create smoke
  USERS_JSON="$(headscale users list -o json)"
  grep -qF "\"smoke\"" <<< "$USERS_JSON"
'
echo "Smoke test passed."

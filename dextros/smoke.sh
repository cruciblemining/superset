#!/usr/bin/env bash
#
# Licensed to the Apache Software Foundation (ASF) under one or more
# contributor license agreements.  See the NOTICE file distributed with
# this work for additional information regarding copyright ownership.
# The ASF licenses this file to You under the Apache License, Version 2.0
# (the "License"); you may not use this file except in compliance with
# the License.  You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Smoke test for the dextrOS image: dextros/smoke.sh <image>
# Starts the image under an app root with no database behind it.

set -euo pipefail

image="$1"
root="/analytics/superset"
container="$(docker run --detach \
  --env SUPERSET_APP_ROOT="$root" \
  --env SUPERSET_SECRET_KEY="smoke-test-only" \
  --env SCARF_ANALYTICS="false" \
  --publish 127.0.0.1::8088 \
  "$image")"
trap 'docker rm --force --volumes "$container" >/dev/null' EXIT

fail() {
  echo "FAIL: $1" >&2
  docker logs --tail 50 "$container" >&2
  exit 1
}

in_image() { docker exec "$container" "$@"; }

[ "$(in_image id -u)" != "0" ] || fail "the image runs as root"
in_image test -w /app/superset_home || fail "/app/superset_home is not writable"
in_image test -s /app/THIRD_PARTY_NOTICES.md || fail "no third-party notices"
in_image python -c "import sys; assert '/app/pythonpath' in sys.path" \
  || fail "/app/pythonpath is not on the config path"
in_image python -c "import psycopg2, sqlalchemy; sqlalchemy.create_engine('postgresql://h/d')" \
  || fail "no PostgreSQL driver"

base="http://$(docker port "$container" 8088/tcp | head -1)"
for _ in $(seq 60); do
  curl --silent --fail --output /dev/null "$base$root/health" && break
  sleep 2
done
curl --silent --fail "$base$root/health" >/dev/null || fail "no health answer under $root"

# An asset from the build's own manifest, with and without the app root.
asset="$(in_image python -c "
import json
entries = json.load(open('/app/superset/static/assets/manifest.json'))['entrypoints']
print(entries['spa']['js'][0])")"
for path in "$root$asset" "$asset"; do
  curl --silent --fail --output /dev/null "$base$path" || fail "no static asset at $path"
done

echo "OK: $image"

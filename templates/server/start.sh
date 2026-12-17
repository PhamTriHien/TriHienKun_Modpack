#!/usr/bin/env bash
set -euo pipefail
JAR=""
for f in fabric-server-*.jar server.jar; do
  if [ -f "$f" ]; then
    JAR="$f"
    break
  fi
done
if [ -z "$JAR" ]; then
  echo "[ERROR] fabric-server-*.jar or server.jar not found. Install Fabric Server 26.4 (Loader 0.20.1) here first." >&2
  exit 1
fi
MIN_RAM="${SERVER_MIN_RAM:-4G}"
MAX_RAM="${SERVER_MAX_RAM:-8G}"
EXTRA_ARGS="${EXTRA_JVM_ARGS:-}"
exec java -Xms"${MIN_RAM}" -Xmx"${MAX_RAM}" -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=100 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=15 -XX:InitiatingHeapOccupancyPercent=15 -XX:+UseStringDeduplication ${EXTRA_ARGS} -jar "$JAR" nogui

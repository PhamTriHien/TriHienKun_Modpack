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
  echo "[ERROR] fabric-server-*.jar or server.jar not found. Install Fabric Server 26.4.1 (Loader 0.20.1) here first." >&2
  exit 1
fi
MIN_RAM="${SERVER_MIN_RAM:-1024M}"
MAX_RAM="${SERVER_MAX_RAM:-7680M}"
EXTRA_ARGS="${EXTRA_JVM_ARGS:-}"
exec java -Xms"${MIN_RAM}" -Xmx"${MAX_RAM}" -XX:+UseCompactObjectHeaders -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=100 -XX:+UnlockExperimentalVMOptions -XX:G1NewSizePercent=20 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=16M -XX:G1ReservePercent=15 -XX:MinHeapFreeRatio=15 -XX:MaxHeapFreeRatio=35 -XX:SoftRefLRUPolicyMSPerMB=0 -XX:+UseStringDeduplication -XX:G1PeriodicGCInterval=60000 -XX:G1PeriodicGCSystemLoadThreshold=0 -Dterminal.jline=false -Dterminal.ansi=true -Duser.timezone=Asia/Ho_Chi_Minh ${EXTRA_ARGS} -jar "$JAR" nogui

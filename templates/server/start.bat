@echo off
setlocal
set JAR=
for %%f in (fabric-server-*.jar server.jar) do (
  if exist "%%f" (
    set JAR=%%f
    goto :run
  )
)
echo [ERROR] Khong tim thay fabric-server-*.jar hoac server.jar trong thu muc nay.
echo Hay cai Fabric Dedicated Server 26.4 (Fabric Loader 0.20.1) vao thu muc nay roi chay lai start.bat.
pause
exit /b 1
:run
if not defined SERVER_MIN_RAM set SERVER_MIN_RAM=4G
if not defined SERVER_MAX_RAM set SERVER_MAX_RAM=8G
java -Xms%SERVER_MIN_RAM% -Xmx%SERVER_MAX_RAM% -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=100 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=15 -XX:InitiatingHeapOccupancyPercent=15 -XX:+UseStringDeduplication %EXTRA_JVM_ARGS% -jar "%JAR%" nogui
pause

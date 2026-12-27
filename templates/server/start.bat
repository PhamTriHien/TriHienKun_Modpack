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
echo Hay cai Fabric Dedicated Server 26.4.1 (Fabric Loader 0.20.1) vao thu muc nay roi chay lai start.bat.
pause
exit /b 1
:run
if not defined SERVER_MIN_RAM set SERVER_MIN_RAM=1024M
if not defined SERVER_MAX_RAM set SERVER_MAX_RAM=7680M
java -Xms%SERVER_MIN_RAM% -Xmx%SERVER_MAX_RAM% -XX:+UseCompactObjectHeaders -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=100 -XX:+UnlockExperimentalVMOptions -XX:G1NewSizePercent=20 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=16M -XX:G1ReservePercent=15 -XX:MinHeapFreeRatio=15 -XX:MaxHeapFreeRatio=35 -XX:SoftRefLRUPolicyMSPerMB=0 -XX:+UseStringDeduplication -XX:G1PeriodicGCInterval=60000 -XX:G1PeriodicGCSystemLoadThreshold=0 -Dterminal.jline=false -Dterminal.ansi=true -Duser.timezone=Asia/Ho_Chi_Minh %EXTRA_JVM_ARGS% -jar "%JAR%" nogui
pause

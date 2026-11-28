# Run at build time by the pm2_buildinfo target (CMakeLists.txt): writes ${OUT} with the current UTC time.
string(TIMESTAMP PM2_STAMP "%Y-%m-%d %H:%M:%S UTC" UTC)
file(WRITE "${OUT}" "#define PM2_BUILD_STAMP \"${PM2_STAMP}\"\n")

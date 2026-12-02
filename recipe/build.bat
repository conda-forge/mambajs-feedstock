@echo on
setlocal enabledelayedexpansion

:: yarn 4 migrates the upstream yarn 3 lockfile, so it cannot be immutable
call yarn install || exit /b 1
call yarn run build || exit /b 1

call npx esbuild packages/mambajs-cli/dist/index.js ^
  --bundle ^
  --platform=node ^
  --outfile=mambajs.js || exit /b 1

md %PREFIX%\Library\lib\mambajs
copy mambajs.js %PREFIX%\Library\lib\mambajs\mambajs.js || exit /b 1

md %PREFIX%\Library\bin
copy %RECIPE_DIR%\mambajs.cmd %PREFIX%\Library\bin\mambajs.cmd || exit /b 1

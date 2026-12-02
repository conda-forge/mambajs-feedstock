set -euxo pipefail


# yarn 4 migrates the upstream yarn 3 lockfile, so it cannot be immutable
yarn install
yarn run build

npx esbuild packages/mambajs-cli/dist/index.js --bundle --platform=node --outfile=mambajs.js

mkdir -p $PREFIX/lib/mambajs

cp mambajs.js $PREFIX/lib/mambajs/mambajs.js
cp $RECIPE_DIR/mambajs $PREFIX/bin/mambajs

chmod +x $PREFIX/bin/mambajs

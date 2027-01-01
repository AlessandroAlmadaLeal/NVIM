#!/bin/sh
# Chamado pelo ALE. Com --config (projeto sem configuracao propria), roda a
# partir de / porque o ESLint ignora arquivos fora da pasta em que e executado.
dir=$(dirname "$(readlink -f "$0")")
[ "$1" = "--config" ] && cd /
exec "$dir/node_modules/.bin/eslint" "$@"

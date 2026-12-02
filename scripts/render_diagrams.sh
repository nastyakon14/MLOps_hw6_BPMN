#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
config="$root/diagrams/mermaid-config.json"
cli="${MERMAID_CLI:-npx -y @mermaid-js/mermaid-cli@11.12.0}"

render() {
  local src="$1"
  local base
  base="$(basename "$src" .mmd)"
  echo "render $base"
  # shellcheck disable=SC2086
  $cli -c "$config" -p "$root/diagrams/puppeteer-config.json" -i "$src" -o "$root/diagrams/$base.svg" -b white -w 2400
  # shellcheck disable=SC2086
  $cli -c "$config" -p "$root/diagrams/puppeteer-config.json" -i "$src" -o "$root/diagrams/$base.png" -b white -w 2400 -s 1
}

render "$root/diagrams/01-bpmn-obeshchanny-platezh.mmd"
render "$root/diagrams/02-c4-context.mmd"
render "$root/diagrams/03-c4-containers.mmd"
render "$root/diagrams/04-c4-components-block-rascheta.mmd"

echo "ok"

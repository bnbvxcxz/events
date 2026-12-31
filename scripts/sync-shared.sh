#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EVENTS_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
TAIL_DIR="${1:-${EVENTS_DIR}/../tail}"

MODE="--check"
if [[ "${1:-}" == "--apply" || "${1:-}" == "--check" ]]; then
  MODE="$1"
  TAIL_DIR="${2:-${EVENTS_DIR}/../tail}"
fi

if [[ ! -d "${TAIL_DIR}/src/c" ]]; then
  echo "error: tail repo not found at ${TAIL_DIR}" >&2
  exit 1
fi

SHARED_FILES=(
  "src/c/event_log.h"
  "src/c/event_log.c"
  "src/c/plugins.h"
)

DIVERGED_FILES=(
  "src/c/config.h"
  "src/c/config.c"
  "src/c/plugins.c"
)

drift=0
for f in "${SHARED_FILES[@]}"; do
  if ! cmp -s "${EVENTS_DIR}/${f}" "${TAIL_DIR}/${f}"; then
    if [[ "${MODE}" == "--apply" ]]; then
      cp "${EVENTS_DIR}/${f}" "${TAIL_DIR}/${f}"
      echo "synced: ${f}"
    else
      echo "DRIFT: ${f} differs between events and tail"
      drift=1
    fi
  else
    echo "ok: ${f}"
  fi
done

echo "--- intentionally diverged files (summary) ---"
for f in "${DIVERGED_FILES[@]}"; do
  echo "${f}:"
  changed="$(diff -u "${EVENTS_DIR}/${f}" "${TAIL_DIR}/${f}" | grep -cE '^[+-][^+-]' || true)"
  echo "  ${changed} changed lines"
done

exit "${drift}"

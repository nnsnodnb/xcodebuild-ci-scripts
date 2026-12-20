#!/usr/bin/env bash
set -eo pipefail

if [ "${RUNNER_DEBUG}" = "1" ] ; then
  set -x
fi

set -u

SCHEME="$1"
CONFIG="$2"
TARGET="${3:-}"

TARGET_ARGS=()
if [[ -n "${TARGET}" ]]; then
  TARGET_ARGS=(--target "${TARGET}")
fi

MARKETING_VERSION="$(xcrun \
  xcodeproj setting get MARKETING_VERSION \
  --project "App/${SCHEME}/${SCHEME}.xcodeproj" \
  ${TARGET_ARGS[@]+"${TARGET_ARGS[@]}"} \
  --config "${CONFIG}" \
  | sed -nE "s/^ *${CONFIG}: '([^']*)'.*/\1/p"
)"

set +u
if [[ "${CI:-}" == "true" ]]; then
  set -u
  echo "marketing_version=${MARKETING_VERSION}" >> "${GITHUB_OUTPUT}"
else
  set -u
  echo "marketing_version=${MARKETING_VERSION}"
fi

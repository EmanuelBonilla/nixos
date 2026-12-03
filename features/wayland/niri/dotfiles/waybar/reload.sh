#!/usr/bin/env bash
# Always merge before starting (config.jsonc is generated).
exec bash "$(dirname "$0")/launch.sh" "$@"

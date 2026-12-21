#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

JAVAFX_SDK="${JAVAFX_SDK:-${JAVAFX_HOME:-}}"
if [[ -z "$JAVAFX_SDK" ]]; then
  echo "Set JAVAFX_SDK to the JavaFX SDK directory (for example, /path/to/javafx-sdk-21)." >&2
  exit 1
fi

MODULE_PATH="$JAVAFX_SDK/lib"
if [[ ! -d "$MODULE_PATH" ]]; then
  echo "JavaFX library directory not found: $MODULE_PATH" >&2
  exit 1
fi

mkdir -p bin/application
cp src/application/*.fxml bin/application/
cp src/application/*.png bin/application/ 2>/dev/null || true

javac -d bin \
  --module-path "$MODULE_PATH" \
  --add-modules javafx.controls,javafx.fxml \
  src/module-info.java src/application/*.java

java --module-path "$MODULE_PATH:bin" \
  --add-modules javafx.controls,javafx.fxml \
  -m application/application.Main

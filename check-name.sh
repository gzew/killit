#!/bin/bash

echo "🔍 Checking NPM package name availability..."
echo ""

if [ -z "$1" ]; then
  echo "Usage: ./check-name.sh <package-name>"
  echo "Example: ./check-name.sh zap-port"
  exit 1
fi

NAME="$1"

echo "Searching for: $NAME"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

RESULT=$(npm search "$NAME" 2>&1 | grep -i "^$NAME$")

if [ -z "$RESULT" ]; then
  echo "✅ '$NAME' appears to be AVAILABLE!"
  echo ""
  echo "To use this name:"
  echo "1. Update package.json name to: \"$NAME\""
  echo "2. Run: npm publish"
else
  echo "❌ '$NAME' is already taken"
  echo ""
  echo "Found:"
  npm search "$NAME" 2>&1 | head -5
fi

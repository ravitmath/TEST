#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "==> Setting up dev environment..."

# Set useful environment variables
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo 'export PYTHONPATH="."' >> "$CLAUDE_ENV_FILE"
fi

# Install Node.js dependencies if package.json exists
if [ -f "$CLAUDE_PROJECT_DIR/package.json" ]; then
  echo "==> Installing Node.js dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  npm install
fi

# Install Python dependencies if requirements.txt exists
if [ -f "$CLAUDE_PROJECT_DIR/requirements.txt" ]; then
  echo "==> Installing Python dependencies..."
  pip install -r "$CLAUDE_PROJECT_DIR/requirements.txt" --quiet
fi

# Install Python dependencies if pyproject.toml exists
if [ -f "$CLAUDE_PROJECT_DIR/pyproject.toml" ]; then
  echo "==> Installing Python project..."
  pip install -e "$CLAUDE_PROJECT_DIR" --quiet
fi

# Install Ruby dependencies if Gemfile exists
if [ -f "$CLAUDE_PROJECT_DIR/Gemfile" ]; then
  echo "==> Installing Ruby dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  bundle install
fi

echo "==> Dev environment ready!"

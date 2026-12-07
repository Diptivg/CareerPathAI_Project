#!/bin/bash
cd "$(dirname "$0")"
echo "=========================================="
echo "             CAREERPATH AI"
echo "=========================================="

PYTHON=""
for candidate in python3.12 python3.11 python3 python; do
  if command -v "$candidate" >/dev/null 2>&1; then
    PYTHON="$candidate"
    break
  fi
done
if [ -z "$PYTHON" ]; then
  echo "Python 3.11 or newer is required. Install it from https://www.python.org/downloads/"
  read -r -p "Press Enter to close..."
  exit 1
fi

if [ ! -x ".venv/bin/python" ]; then
  echo "[1/4] Creating virtual environment..."
  "$PYTHON" -m venv .venv || exit 1
else
  echo "[1/4] Using existing virtual environment..."
fi

echo "[2/4] Updating pip..."
.venv/bin/python -m pip install --upgrade pip || exit 1
echo "[3/4] Installing project libraries..."
.venv/bin/python -m pip install -r requirements.txt || exit 1

if [ ! -f ".env" ]; then cp .env.example .env; fi

echo "[4/4] Starting CareerPath AI at http://127.0.0.1:5000"
if command -v open >/dev/null 2>&1; then open http://127.0.0.1:5000; fi
if command -v xdg-open >/dev/null 2>&1; then xdg-open http://127.0.0.1:5000 >/dev/null 2>&1; fi
.venv/bin/python run.py

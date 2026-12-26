#!/usr/bin/env bash
set -euo pipefail

DOMAIN="${1:-example.com}"
OUT_DIR="./reports"
mkdir -p "$OUT_DIR"
OUT_FILE="$OUT_DIR/passive-recon-output.txt"

{
    echo "=== Task 2 Passive Recon Report ==="
    echo "Target Domain: $DOMAIN"
    echo "Date: $(date)"
    echo ""
    echo "--- NSLOOKUP ---"
    nslookup "$DOMAIN" || true
} > "$OUT_FILE"

echo "SUCCESS: Saved passive recon output to $OUT_FILE"
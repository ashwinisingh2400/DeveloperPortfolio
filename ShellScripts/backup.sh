#!/usr/bin/env bash
# Author: Ashwini Kumar Singh | Roll No: 2601010094

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [[ ! -d "$1" ]]; then
  echo "Error: folder does not exist: $1"
  exit 1
fi

SOURCE_DIR="$(cd "$1" && pwd)"
SOURCE_NAME="$(basename "$SOURCE_DIR")"
SOURCE_PARENT="$(dirname "$SOURCE_DIR")"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

mkdir -p "$BACKUP_DIR"

if tar -czf "$ARCHIVE" -C "$SOURCE_PARENT" "$SOURCE_NAME"; then
  SIZE="$(du -h "$ARCHIVE" | cut -f1)"
  echo "Backup created successfully: $ARCHIVE"
  echo "Backup size: $SIZE"
  printf '%s | SUCCESS | %s | %s\n' "$TIMESTAMP" "$ARCHIVE" "$SIZE" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: backup failed."
  printf '%s | FAILED | %s\n' "$TIMESTAMP" "$SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
  exit 1
fi

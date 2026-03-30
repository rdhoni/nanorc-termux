#!/data/data/com.termux/files/usr/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
NANO_DIR="${HOME}/.nano"
NANORC_FILE="${HOME}/.nanorc"
INCLUDE_LINE='include "~/.nano/*.nanorc"'
MODE="normal"

usage() {
  cat <<'EOF'
Install nano syntax highlighting files for Termux.

Usage:
  ./install.sh            # normal install (our rules take precedence)
  ./install.sh --lite     # lower precedence than system includes
  ./install.sh --help
EOF
}

case "${1:-}" in
  -l|--lite) MODE="lite" ;;
  -h|--help) usage; exit 0 ;;
  "") : ;;
  *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
 esac

mkdir -p "$NANO_DIR"

# Copy all .nanorc files from this repo into ~/.nano
# Using cp keeps Termux-friendly behavior without requiring extra tools.
cp -f "$SCRIPT_DIR"/*.nanorc "$NANO_DIR/"

# Ensure ~/.nanorc exists
touch "$NANORC_FILE"

# Add include line if missing
if ! grep -Fqx "$INCLUDE_LINE" "$NANORC_FILE"; then
  if [ "$MODE" = "lite" ]; then
    # Insert before system includes if present to keep lower precedence.
    awk -v insert="$INCLUDE_LINE" '
      BEGIN {done=0}
      $0 == insert {print; done=1; next}
      $0 ~ /include "\/(data\/data\/com\.termux\/files\/usr|usr)\/share\/nano\/\*\.nanorc"/ && !done {print insert; done=1}
      {print}
      END {if (!done) print insert}
    ' "$NANORC_FILE" > "${NANORC_FILE}.tmp" && mv "${NANORC_FILE}.tmp" "$NANORC_FILE"
  else
    printf '%s\n' "$INCLUDE_LINE" >> "$NANORC_FILE"
  fi
fi

printf '%s\n' "Installed $(ls -1 "$SCRIPT_DIR"/*.nanorc | wc -l | tr -d ' ') syntax files into $NANO_DIR"

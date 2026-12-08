# shellcheck shell=bash
# Shared helpers for bin/ scripts. Source this file; do not execute it.

WL_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WL_TZ="${WL_TZ:-Asia/Ho_Chi_Minh}"

wl_today() { TZ="$WL_TZ" date +%F; }
wl_now()   { TZ="$WL_TZ" date +%H:%M; }

# Allow letters, digits, '_' and '-' only (blocks path traversal and spaces)
wl_valid_id() {
  [[ "$1" =~ ^[A-Za-z0-9][A-Za-z0-9_-]*$ ]] || { echo "wl: invalid ID '$1'" >&2; return 2; }
}

wl_require_ticket() {
  [[ -f "$WL_ROOT/tickets/$1/README.md" ]] || { echo "wl: unknown ticket '$1'" >&2; return 1; }
}

# wl_set_field <ID> <key> <value>: rewrite one key inside the frontmatter block
wl_set_field() {
  local id="$1" key="$2" val="$3" f tmp
  f="$WL_ROOT/tickets/$id/README.md"
  tmp="$(mktemp)"
  if ! K="$key" V="$val" awk '
    /^---$/ { fm++; print; next }
    fm == 1 && index($0, ENVIRON["K"] ":") == 1 { print ENVIRON["K"] ": " ENVIRON["V"]; found = 1; next }
    { print }
    END { if (!found) exit 3 }
  ' "$f" > "$tmp"; then
    rm -f "$tmp"
    echo "wl: key '$key' not found in $f" >&2
    return 1
  fi
  mv "$tmp" "$f"
}

# wl_has_field <file> <key>: true if "<key>:" exists inside the frontmatter block
wl_has_field() {
  K="$2" awk '
    /^---$/ { if (++fm == 2) exit; next }
    fm == 1 && index($0, ENVIRON["K"] ":") == 1 { found = 1; exit }
    END { exit !found }
  ' "$1"
}

# wl_ensure_field <ID> <key> <default>: insert "<key>: <default>" if missing,
# after "aliases:" or else at the end of the frontmatter block.
wl_ensure_field() {
  local id="$1" key="$2" default="$3" f tmp
  f="$WL_ROOT/tickets/$id/README.md"
  wl_has_field "$f" "$key" && return 0
  tmp="$(mktemp)"
  if ! K="$key" D="$default" awk '
    /^---$/ {
      fm++
      if (fm == 2 && !done) { print ENVIRON["K"] ": " ENVIRON["D"]; done = 1 }
      print; next
    }
    fm == 1 && /^aliases:/ { print; print ENVIRON["K"] ": " ENVIRON["D"]; done = 1; next }
    { print }
    END { exit !done }
  ' "$f" > "$tmp"; then
    rm -f "$tmp"
    echo "wl: no frontmatter block in $f" >&2
    return 1
  fi
  mv "$tmp" "$f"
}

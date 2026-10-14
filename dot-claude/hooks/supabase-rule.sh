#!/bin/sh
input=$(cat)
session=$(printf '%s' "$input" | jq -r '.session_id')
flag="${TMPDIR:-/tmp}/claude-supabase-rule/$session"

case $(printf '%s' "$input" | jq -r '.tool_name') in
Bash)
  printf '%s' "$input" | jq -r '.tool_input.command // ""' | grep -qw supabase || exit 0
  ;;
*)
  case $(printf '%s' "$input" | jq -r '.tool_input.file_path // ""') in
  */supabase/*) ;;
  *) exit 0 ;;
  esac
  ;;
esac

mkdir -p "${flag%/*}"
mkdir "$flag" 2>/dev/null || exit 0

{
  echo "Read the Supabase rules below, then retry."
  echo
  cat "$(dirname "$0")/rules/supabase.md"
} >&2
exit 2

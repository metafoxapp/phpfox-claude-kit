#!/usr/bin/env bash
# Records the chat channel of this project in .yn/chat/config.yaml (meant to be committed).
# Usage: init.sh <channel>     e.g. init.sh chat12345
set -uo pipefail
. "$(dirname "$0")/common.sh"

c="${1:-}"
[ -n "$c" ] || yn_chat_die "usage: init.sh <channel>" 2
echo "$c" | grep -Eq '^(chat)?[0-9]+$' || yn_chat_die "channel '$c' is not a dialog id (expected chat<number> or a user id)" 2
mkdir -p "$YN_CHAT_DIR"
{
  echo "# Chat channel of this project. Not a secret: commit this file."
  echo "# The webhook is personal and stays outside the project."
  echo "channel: $c"
} > "$YN_CHAT_CONFIG"
echo "channel $c written to $YN_CHAT_CONFIG"

#!/bin/bash

# Unread WhatsApp messages, from the whatsapp.nvim store.
# Archived chats and groups are left out.
# Shows nothing when there are no unread messages.

db="$HOME/.local/share/nvim/whatsapp/messages.db"
[ -r "$db" ] || exit 0

count=$(sqlite3 -readonly "$db" "SELECT COALESCE(SUM(unread), 0) FROM chats WHERE archived = 0 AND is_group = 0;" 2>/dev/null)

if [ -n "$count" ] && [ "$count" -gt 0 ]; then
    echo "󰖣 $count"
fi

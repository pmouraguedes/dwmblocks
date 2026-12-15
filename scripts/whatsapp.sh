#!/bin/bash

# Unread WhatsApp messages, from the whatsapp.nvim store.
# Archived and muted chats are left out, so mute a group on the phone to
# stop it counting.
# Shows nothing when there are no unread messages.

store="$HOME/.local/share/nvim/whatsapp"
db="$store/messages.db"
session="$store/session.db"
icon="💬"

count=0
if [ -r "$db" ] && [ -r "$session" ]; then
    # mute settings come from the phone, -1 means muted forever
    count=$(sqlite3 -readonly "$db" "
        ATTACH 'file:$session?mode=ro' AS s;
        SELECT COALESCE(SUM(c.unread), 0)
        FROM chats c
        LEFT JOIN s.whatsmeow_chat_settings cs ON cs.chat_jid = c.jid
        WHERE c.archived = 0
          AND NOT (COALESCE(cs.muted_until, 0) = -1 OR COALESCE(cs.muted_until, 0) > CAST(strftime('%s', 'now') AS INTEGER));
    " 2>/dev/null)
fi

if [ -n "$count" ] && [ "$count" -gt 0 ]; then
    echo "$icon $count"
fi

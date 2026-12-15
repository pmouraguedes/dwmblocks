#!/bin/bash
# Unread mail in the inbox, from the notmuch index kept by mail-sync.
# Shows nothing when there is no unread mail.

icon="📧"

count=$(notmuch count tag:inbox and tag:unread 2>/dev/null)

if [ -n "$count" ] && [ "$count" -gt 0 ]; then
    echo "$icon $count"
fi

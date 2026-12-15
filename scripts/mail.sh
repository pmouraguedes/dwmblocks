#!/bin/bash
# Unread mail in the inbox, from the notmuch index kept by mail-sync.
# Shows nothing when there is no unread mail.

icon="📧"
# unread mail older than this doesn't count (notmuch date, e.g. 7days, 2weeks, 1month)
max_age="7days"

count=$(notmuch count "tag:inbox and tag:unread and date:$max_age.." 2>/dev/null)

if [ -n "$count" ] && [ "$count" -gt 0 ]; then
    echo "$icon $count"
fi

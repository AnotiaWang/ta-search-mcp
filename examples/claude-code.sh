#!/usr/bin/env bash
# Replace YOUR_API_KEY with the key generated at https://so.ataw.top/me/open-search
claude mcp add --transport http ta-search 'https://so.ataw.top/api/open/v1/mcp' \
  --header 'Authorization: Bearer YOUR_API_KEY'

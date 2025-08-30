#!/usr/bin/env bash

. ./check-response.sh

echo "ip changed $RESULT"

CURRENT_IP="$(curl -s checkip.amazonaws.com)"
DATE=$(date +%c)

BODY='{ 
    "name": "'"$DOMAIN_NAME"'",
          "ttl": 3600,
          "type": "A",
          "comment": "'"$DATE"'",
          "content": "'"$CURRENT_IP"'",
          "proxied": true
        }'

echo "$DATE: setting $DOMAIN_NAME A record to $CURRENT_IP"

curl "https://api.cloudflare.com/client/v4/zones/$ZONE_ID/dns_records/$A_DNS_RECORD_ID" \
  -X PUT \
  -H 'Content-Type: application/json' \
  -H "Authorization: Bearer $CLOUDFLARE_API_KEY" \
  -d "$BODY"

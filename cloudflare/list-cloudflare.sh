#!/usr/bin/env bash

source ./domain2.env

curl "https://api.cloudflare.com/client/v4/zones/$ZONE_ID/dns_records" \
  -H "Authorization: Bearer $CLOUDFLARE_API_KEY"

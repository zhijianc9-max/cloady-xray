#!/bin/sh
set -e
if [ -z "$URN_TOKEN" ]; then echo "URN_TOKEN env var not set" >&2; exit 1; fi
sed "s|\${URN_TOKEN}|$URN_TOKEN|g" /usr/local/etc/xray/config.template.json > /usr/local/etc/xray/config.json
exec /usr/local/bin/xray run -c /usr/local/etc/xray/config.json

#!/bin/sh
echo "host: $(scutil --get LocalHostName 2>/dev/null || hostname -s)"

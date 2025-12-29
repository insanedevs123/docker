#!/bin/bash

# Start detached tmate session
tmate -S /tmp/tmate.sock new-session -d

# Wait until tmate is ready
tmate -S /tmp/tmate.sock wait tmate-ready

# Get SSH session URL
SSH_URL=$(tmate -S /tmp/tmate.sock display -p '#{tmate_ssh}')

# Create index.html with plain text
mkdir -p /app/web
echo "$SSH_URL" > /app/web/index.html

echo "TMATE SSH URL:"
echo "$SSH_URL"

# Start simple web server
cd /app/web
python3 -m http.server 6080
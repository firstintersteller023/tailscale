#!/bin/bash
echo "🔒 Stopping SSH completely..."
sudo systemctl stop ssh.service
sudo systemctl stop ssh.socket
echo "✅ SSH stopped. All active SSH users disconnected."
echo "To start SSH again, run: sudo systemctl start ssh.socket"

 #!/bin/bash

echo "Installing audio dependency..."
brew install portaudio

mkdir -p ~/bin
cd ~/git/silence || exit 1
go build -o ~/bin/silence

PLIST=~/Library/LaunchAgents/com.doom.silence.plist

cat > "$PLIST" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.doom.silence</string>
    <key>Program</key>
    <string>/Users/$(whoami)/bin/silence</string>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/dev/null</string>
    <key>StandardErrorPath</key>
    <string>/dev/null</string>
</dict>
</plist>
EOF

launchctl unload "$PLIST" 2>/dev/null
launchctl bootstrap gui/$(id -u) "$PLIST"

echo "✓ silence + portaudio installed."
launchctl list | grep silence

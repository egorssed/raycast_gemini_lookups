# Freeing F5 and F6 on macOS Sequoia (M-series)

## Problem

On M-series Macs running macOS Sequoia, F5 and F6 are hardcoded to **Dictation** and **Do Not Disturb** respectively. These bindings are enforced below the System Settings level and cannot be reassigned through the UI alone.

## Solution

Remap the special consumer key scan codes to standard function key codes using `hidutil`, persisted via a launchd agent.

## Steps

### 1. Apply the remap

Run this in Terminal to immediately free both keys:
```bash
hidutil property --set '{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0xC000000CF,"HIDKeyboardModifierMappingDst":0x70000003E},{"HIDKeyboardModifierMappingSrc":0x10000009B,"HIDKeyboardModifierMappingDst":0x70000003F}]}'
```

Test that F5 no longer triggers Dictation and F6 no longer triggers Do Not Disturb.

### 2. Persist across reboots

Create a launchd agent that applies the remap on every login:
```bash
cat > ~/Library/LaunchAgents/com.user.fkeyfix.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.user.fkeyfix</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/bin/hidutil</string>
    <string>property</string>
    <string>--set</string>
    <string>{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0xC000000CF,"HIDKeyboardModifierMappingDst":0x70000003E},{"HIDKeyboardModifierMappingSrc":0x10000009B,"HIDKeyboardModifierMappingDst":0x70000003F}]}</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
</dict>
</plist>
EOF
```

Load it immediately:
```bash
launchctl load ~/Library/LaunchAgents/com.user.fkeyfix.plist
```

Verify it is loaded:
```bash
launchctl list | grep fkeyfix
```

You should see a line containing `com.user.fkeyfix`. Reboot to confirm it survives.

### 3. Assign the keys

F5 and F6 now emit standard function key codes and can be bound freely in Raycast, iTerm2, or any other app.

**Note for iTerm2 users:** iTerm2 will print a raw escape sequence when F6 is pressed inside a terminal window with no binding set. Suppress this by assigning F6 to an action in iTerm2 → Settings → Keys.

## Reverting

To clear all remaps immediately:
```bash
hidutil property --set '{"UserKeyMapping":[]}'
```

To remove the launchd agent permanently:
```bash
launchctl unload ~/Library/LaunchAgents/com.user.fkeyfix.plist
rm ~/Library/LaunchAgents/com.user.fkeyfix.plist
```

## Scan code reference

| Key | Function      | Src (consumer code) | Dst (standard Fx) |
|-----|---------------|---------------------|--------------------|
| F5  | Dictation     | `0xC000000CF`       | `0x70000003E`      |
| F6  | Do Not Disturb| `0x10000009B`       | `0x70000003F`      |

## Notes

- This approach requires no third-party software and grants no persistent permissions.
- `hidutil` remaps operate at the HID layer — they affect all applications equally.
- F4 (Spotlight) on M4 is intercepted at a different system level and is **not** fixable via `hidutil`. It remains hardcoded.
- Tested on: MacBook Air M4, macOS Sequoia 15.5.
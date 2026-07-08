# Changelog
All notable changes to this project will be documented in this file.

## [1.0.2] - 2026-06-20
🚀 **Performance**
- **CPU Optimization:** Removed the resource-heavy `while true do Citizen.Wait(0)` loop that checked for the ESC key every frame. ESC is now handled natively and efficiently via the JavaScript callback.
- **Timer Optimization:** Replaced `Citizen.CreateThread` with `SetTimeout` for the 10-second auto-hide timer. This prevents background thread blocking and allows the timer to be properly cancelled (`ClearTimeout`) if the ID is shown again before it expires.

 **Code Cleanup & Optimization**
- **Console Spam Reduction:** Removed excessive `print()` and `console.log()` statements from `client/main.lua` and `script.js` that triggered on every command execution or NUI message. Only critical error messages are now logged to keep the console clean.
- **State Management:** Added proper timer state management (`hideTimer`) to reset the auto-hide timer when the command is used multiple times in quick succession.
- **Redundancy Prevention:** Added early returns in the `hidePoliceID()` function to prevent redundant NUI messages and focus resets.

## [1.0.1] - 2026-06-20
✨ **Added**
- Config File: New `config.lua` to centrally manage key settings.
- Debug Mode: Added `Config.Debug` option. When enabled (`true`), the ID is also displayed to the player executing the command (useful for testing).
- Nearest Player Detection: Automatic detection of the closest player within a configurable radius (`Config.MaxDistance`, default: 4 meters).
- Multiplayer Support: Server-side event routing to send the ID to nearby players.
- Debug Logging: Console prints added throughout the client script for easier troubleshooting.
- TODO Section: Added a TODO section to the README for upcoming features.

🔄 **Changed**
- `/pdid` Behavior: The ID is no longer shown to the executing player by default. Instead, it is displayed to the nearest player within range (simulating a real-life badge presentation).
- fxmanifest.lua: Added `config.lua` to `shared_scripts`.
- README.md: Updated with a note about non-functional PD numbers and a new TODO section.

🗑️ **Removed**
- Watermark: Removed `stamp.png` from `fxmanifest.lua` and installation instructions as it is no longer used.
- Redundant Code: Removed duplicate `QBCore.Commands.Add` registration in `server/main.lua` to prevent conflicts with the client-side `RegisterCommand`.

🐛 **Fixed**
- Command Conflict: Resolved issue where server-side and client-side command registrations could conflict, causing `/pdid` to stop working.
- NUI Focus & Timer: Ensured the 10-second auto-hide timer and ESC close function identically when displaying the ID to other players as in local debug mode.
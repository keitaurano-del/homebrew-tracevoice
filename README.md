# Trace Voice Homebrew tap

```sh
brew install --cask keitaurano-del/tracevoice/trace-voice
```

Installs the Developer ID signed and notarized Mac app from https://traceforai.com/ (macOS 14 or later).

Homebrew may ask you to trust this tap first: `brew trust keitaurano-del/tracevoice`.

`brew uninstall --zap --cask trace-voice` removes the app, its settings and local data. Your sign-in in the Keychain and the login item (if you turned on "Open at login") are not removed by Homebrew; turn off "Open at login" in the app first if you used it.

The cask version follows https://traceforai.com/desktop/mac/latest.json automatically.

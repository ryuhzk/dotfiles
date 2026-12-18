-- Personal keybindings can be added here.

-- Send text to mac-mini even while Moonlight captures the keyboard.
o.bind("SUPER + CTRL + SHIFT + V", "Send clipboard to Mac", "/home/ryu/.local/bin/mac-copy", {
  dont_inhibit = true,
  allow_input_capture = true,
})

-- Translate the selected text with the translation plugin and paste the result over it.
o.bind("SUPER + ALT + T", "Translate selection in place",
  "/home/ryu/.config/omarchy/plugins/ryuhzk.translation/translation.py --replace")

-- Push-to-talk that types English: hold F10, speak Chinese, release. F9 (Omarchy's
-- own binding) stays plain Chinese dictation. The `english` profile in
-- ~/.config/voxtype/config.toml translates the transcript with the local model.
o.bind("F10", "Dictate Chinese as English (push-to-talk)", "voxtype record start --profile english")
o.bind("F10", "Stop dictation (push-to-talk)", "voxtype record stop", { release = true })


o.bind("ALT + SPACE", o.dsp.global("hex:dictation"))

-- P-based capture shortcuts (replace the PRINT-key bindings).
hl.unbind("PRINT")
hl.unbind("SUPER + PRINT")
hl.unbind("ALT + PRINT")
hl.unbind("SUPER + CTRL + PRINT")
o.bind("SUPER + P", "Screenshot (quick)", "omarchy-capture-screenshot")
o.bind("SUPER + ALT + P", "Screenshot & annotate", "omasnap --editor=overlay")
o.bind("ALT + P", "Screenrecording", "omarchy-capture-screenrecording --stop-recording || omarchy-menu toggle trigger.capture.screenrecord")
o.bind("CTRL + ALT + P", "Extract text (OCR) from screenshot", "omarchy-capture-text")
o.bind("SHIFT + ALT + P", "Color picker", "pkill hyprpicker || hyprpicker -a")

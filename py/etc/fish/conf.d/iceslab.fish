# Managed by iceslab (py/etc). Ctrl+Backspace deletes the previous word.
# Konsole sends it as \b, which is the same key as Ctrl+H to the shell.
# The Bash version is in /etc/profile.d/iceslab.sh.
status is-interactive; and bind ctrl-h backward-kill-word

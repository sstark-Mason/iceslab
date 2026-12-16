# Managed by iceslab (py/etc). Ctrl+Backspace deletes the previous word.
# Konsole sends it as \b, which is the same key as Ctrl+H to the shell.
# The Fish version is in /etc/fish/conf.d/iceslab.fish.
if [ -n "${BASH_VERSION-}" ]; then
    case $- in *i*) bind '"\C-h": backward-kill-word' ;; esac
fi

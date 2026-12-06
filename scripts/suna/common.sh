# Sourced by the launch scripts. Paths and environment shared by all LPP sessions on suna.
REPO="$HOME/Dropbox/Curr_Projects/LPP"
export PATH="$HOME/.local/bin:$HOME/.nvm/versions/node/v22.22.0/bin:$PATH"
# agy signs in through the desktop keyring only when no SSH variables are set.
unset SSH_CONNECTION SSH_CLIENT SSH_TTY
export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus" XDG_RUNTIME_DIR="/run/user/$(id -u)"

#!/bin/zsh

# Ardia browser (https://ardia.dev) - macOS only, Homebrew cask from its own tap.
# Also makes it the default browser. macOS shows a one-time system confirmation
# dialog when the default http/https handler changes; accept it to finish.
# The app self-updates via Sparkle, so `brew upgrade` leaves it alone.
install_ardia() {
  [[ "$OS_TYPE" == "darwin" ]] || return 0

  if [[ ! -d /Applications/Ardia.app ]]; then
    log "INFO" "Installing Ardia..."
    brew install ardia-browser/tap/ardia || return 1
  fi

  command -v duti >/dev/null 2>&1 || brew install duti || return 1

  # Read the bundle id from the installed app rather than hardcoding it.
  local bundle_id
  bundle_id=$(mdls -name kMDItemCFBundleIdentifier -raw /Applications/Ardia.app 2>/dev/null)
  if [[ -z "$bundle_id" || "$bundle_id" == "(null)" ]]; then
    log "WARN" "Could not read the Ardia bundle id - set it as default browser manually"
    return 1
  fi

  if [[ "$(duti -x html 2>/dev/null | sed -n '3p')" != "$bundle_id" ]]; then
    log "INFO" "Setting Ardia ($bundle_id) as the default browser..."
    duti -s "$bundle_id" http all
    duti -s "$bundle_id" https all
    duti -s "$bundle_id" public.html all
  fi
}

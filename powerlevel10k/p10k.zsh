#!/usr/bin/zsh
# Add this after p10k import either in ~/.zshrc or ~/.p10k.zsh
[[ -r ~/p10k-noctalia.zsh ]] && source ~/p10k-noctalia.zsh

# ─────────────────────────────────────────────────────────────
# Noctalia → Powerlevel10k live reload - you can disable it if 
# you want. Also it doesn't require p10k hot reload enabled.
# ─────────────────────────────────────────────────────────────

if [[ -o interactive ]]; then
  typeset -g P10K_NOCTALIA_PID_DIR="${XDG_RUNTIME_DIR:-/tmp}/p10k-noctalia-zsh-${UID}"
  typeset -g P10K_NOCTALIA_PID_FILE="${P10K_NOCTALIA_PID_DIR}/$$"

  mkdir -p "$P10K_NOCTALIA_PID_DIR"
  print -r -- "${TTY:-unknown}" >| "$P10K_NOCTALIA_PID_FILE"

  _p10k_noctalia_reload() {
    emulate -L zsh
    [[ -r ~/p10k-noctalia.zsh ]] && source ~/p10k-noctalia.zsh

    if (( $+functions[p10k] )); then
      p10k reload >/dev/null 2>&1
    else
      [[ -r ~/.p10k.zsh ]] && source ~/.p10k.zsh
    fi

    zle reset-prompt 2>/dev/null || true
  }

  TRAPUSR1() {
    _p10k_noctalia_reload
  }

  _p10k_noctalia_cleanup() {
    rm -f -- "$P10K_NOCTALIA_PID_FILE"
  }

  zshexit_functions+=(_p10k_noctalia_cleanup)
fi

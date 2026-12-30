# ~/.config/fish/config.fish

# --- 1. CONFIGURACIÓN DEL PATH ---
# En fish, 'fish_add_path' es la forma correcta y segura de agregar directorios.
# Automáticamente verifica si la ruta existe y la añade sin duplicarla.
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.npm-global/bin
fish_add_path $HOME/.opencode/bin
fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/.volta/bin
fish_add_path $HOME/.bun/bin
fish_add_path $HOME/.nix-profile/bin
fish_add_path /nix/var/nix/profiles/default/bin
fish_add_path /usr/local/bin
fish_add_path /usr/local/lib

# Cambio de distribucion de teclado
# setxkbmap is X11-only and silently does nothing under Hyprland/Wayland.
# Indexes follow kb_layout = "us,latam" in hyprland.lua. "all" matters:
# switching only the main keyboard leaves an external one on the old layout.
alias us="hyprctl switchxkblayout all 0"
alias lat="hyprctl switchxkblayout all 1"

# Arch keeps the active JDK behind /usr/lib/jvm/default, which archlinux-java
# repoints. Following the symlink here means a JDK upgrade does not strand
# JAVA_HOME on a version that no longer exists.
if test -d /usr/lib/jvm/default
    set -gx JAVA_HOME /usr/lib/jvm/default
end

alias md="mkdir"
alias mdp="mkdir -p"

# PNPM
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
fish_add_path $PNPM_HOME/bin

# --- 2. VARIABLES DE ENTORNO GLOBALES ---
# 'set -gx' equivale a 'export' en bash/zsh
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx FZF_DEFAULT_COMMAND "fd --hidden --strip-cwd-prefix --exclude .git"
set -gx FZF_DEFAULT_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_ALT_COMMAND "fd --type=d --hidden --strip-cwd-prefix --exclude .git"
set -gx GPG_TTY (tty)
set -gx CARAPACE_BRIDGES 'zsh,fish,bash,inshellisense'
set -g fish_greeting

# --- 3. ALIASES ---
alias cat bat
# `ls` is aliased in conf.d/hyde.fish to `eza -1 --icons=auto`. It used to be
# re-aliased to lsd here -- conf.d loads first, so this line silently won and
# eza never applied. One tool, one alias: eza.
# Para los alias con ejecución de comandos internos, la sintaxis cambia ligeramente 
# usando paréntesis '()' en lugar de '$()'.
alias fzfbat 'fzf --preview="bat --theme=gruvbox-dark --color=always {}"'
alias fzfnvim 'nvim (fzf --preview="bat --theme=gruvbox-dark --color=always {}")'

# --- 4. HOMEBREW ---
if test -f /home/linuxbrew/.linuxbrew/bin/brew
    eval (/home/linuxbrew/.linuxbrew/bin/brew shellenv)
end

# --- 5. INICIALIZACIÓN DE HERRAMIENTAS ---
# Esto reemplaza tu bloque 'if [[ $- == *i* ]]' de zsh
if status is-interactive
    # Autocompletado y utilidades
    carapace _carapace | source
    fzf --fish | source
    zoxide init fish | source
    atuin init fish | source

    # Aquí puedes agregar Starship o Tide como prompt, ya que Powerlevel10k 
    # es exclusivo de Zsh. Por ejemplo:
    # starship init fish | source

    # keychain 3.x: the legacy `--eval --agents ssh` form prints POSIX sh syntax
    # that fish cannot source, so it errored on every shell start. `env --shell fish`
    # emits real fish syntax instead.
    keychain add --quiet id_ed25519
    keychain env --shell fish | source

end

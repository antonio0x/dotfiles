# ~/.config/fish/config.fish

# --- 1. CONFIGURACIÓN DEL PATH ---
# En fish, 'fish_add_path' es la forma correcta y segura de agregar directorios.
# Automáticamente verifica si la ruta existe y la añade sin duplicarla.
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.opencode/bin
fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/.volta/bin
fish_add_path $HOME/.bun/bin
fish_add_path $HOME/.nix-profile/bin
fish_add_path /nix/var/nix/profiles/default/bin
fish_add_path /usr/local/bin
fish_add_path /usr/local/lib

# Configuración de Java 25
# Ajusta la ruta exacta según dónde lo hayas instalado en Debian (/usr/lib/jvm/...)
set -gx JAVA_HOME /usr/lib/jvm/java-25-openjdk-amd64
set -gx PATH $JAVA_HOME/bin $PATH

# Alias de alta velocidad para Quarkus
alias qd="quarkus dev"
alias qc="quarkus create"
alias qb="quarkus build -DskipTests"

# Cambio de distribucion de teclado
alias lat="setxkbmap latam"
alias us="setxkbmap us"

# Añadir Quarkus (vía SDKMAN) al PATH
set -gx PATH $HOME/.sdkman/candidates/quarkus/current/bin $PATH

alias md="mkdir"
alias mdp="mkdir -p"

# PNPM
set -gx PNPM_HOME "/home/antonio/.local/share/pnpm"
fish_add_path $PNPM_HOME/bin

# --- 2. VARIABLES DE ENTORNO GLOBALES ---
# 'set -gx' equivale a 'export' en bash/zsh
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx PROJECT_PATHS /home/alanbuscaglia/work
set -gx FZF_DEFAULT_COMMAND "fd --hidden --strip-cwd-prefix --exclude .git"
set -gx FZF_DEFAULT_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_ALT_COMMAND "fd --type=d --hidden --strip-cwd-prefix --exlude .git"
set -gx GPG_TTY (tty)
set -gx CARAPACE_BRIDGES 'zsh,fish,bash,inshellisense'
set -g fish_greeting

# --- 3. ALIASES ---
alias cat bat
alias ls lsd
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

    keychain --eval --agents ssh id_ed25519 | source

end
starship init fish | source

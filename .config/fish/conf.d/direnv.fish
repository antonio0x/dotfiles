# Load and unload per-directory environments (.envrc) on cd.
if status is-interactive; and type -q direnv
    direnv hook fish | source
end

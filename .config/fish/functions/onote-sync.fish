function onote-sync --description "Sync the Obsidian vault with its GitHub remote"
    set -l vault "$HOME/Obsidian Vault"

    if not test -d "$vault/.git"
        echo "onote-sync: $vault is not a git repository" >&2
        return 1
    end

    pushd "$vault" >/dev/null

    if not git pull --rebase --autostash origin main
        echo "onote-sync: pull failed, resolve conflicts manually" >&2
        popd >/dev/null
        return 1
    end

    if test -z "$(git status --porcelain)"
        echo "onote-sync: already up to date, nothing to commit"
        popd >/dev/null
        return 0
    end

    git add -A
    git commit -m "Auto-sync: $(date '+%Y-%m-%d %H:%M:%S')"
    git push origin main
    set -l push_status $status

    popd >/dev/null
    return $push_status
end

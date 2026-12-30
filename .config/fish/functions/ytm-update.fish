function ytm-update --description "Update yt-dlp from the cloned git repository"
    git -C ~/.local/src/yt-dlp pull --ff-only
    and pipx reinstall yt-dlp
    and yt-dlp --version
end

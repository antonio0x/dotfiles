function ytm --description "Download audio as mp3 with metadata into the current directory"
    yt-dlp --config-locations ~/.config/yt-dlp/music.conf $argv
end

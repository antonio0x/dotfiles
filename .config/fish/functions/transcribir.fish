function transcribir --description 'Transcribe audio to text with Whisper (small model, Spanish)'
    if test (count $argv) -eq 0
        echo "Usage: transcribir <file> [more files...] [extra whisper flags]"
        return 1
    end

    set -l out_dir ~/Transcripciones
    mkdir -p $out_dir

    # Whisper names outputs after the audio file, so write to a temp dir
    # first and then move each file into out_dir with a timestamp prefix.
    set -l tmp_dir (mktemp -d)

    # Defaults go first so flags passed in $argv override them
    whisper \
        --model small \
        --language Spanish \
        --fp16 False \
        --output_format txt \
        --output_dir $tmp_dir \
        $argv
    set -l whisper_status $status

    set -l stamp (date +%Y-%m-%d_%H%M%S)
    for file in $tmp_dir/*
        set -l target $out_dir/$stamp"_"(path basename $file)
        mv $file $target
        echo "Saved to $target"
    end
    rmdir $tmp_dir

    return $whisper_status
end

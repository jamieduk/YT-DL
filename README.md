YT Downloader

<img width="839" height="536" alt="Screenshot From 2026-12-06 17-49-58" src="https://github.com/user-attachments/assets/90097271-88c1-4de3-a860-f1e545b7a917" />

https://github.com/jamieduk/YT-DL

This example may need editing to suit your needs and paths!

chmod +x yt-dl.py

"/home/$USER/Documents/Scripts/PYTHON/yt-dl/venv/bin/pip" install -U "yt-dlp[default]"

curl -fsSL https://deno.land/install.sh | sh



Get cookies.txt LOCALLY brave plugin / addon / extension


https://chromewebstore.google.com/detail/get-cookiestxt-locally/cclelndahbckbenkjhflpdbgdldlbecc?hl=en



then pass it to yt-dl function


# inside the bash rc function

COOKIE_FILE="/home/jay/Documents/Scripts/PYTHON/yt-dl/www.youtube.com_cookies.txt"

--cookies "$COOKIE_FILE"

# The full function


function yt(){
START_DIR=$(pwd)

YT_DIR="/home/jay/Documents/Scripts/PYTHON/yt-dl"
VENV_YT="$YT_DIR/venv/bin/yt-dlp"
DOWNLOAD_DIR="$HOME/Downloads"
COOKIE_FILE="/home/jay/Documents/Scripts/PYTHON/yt-dl/www.youtube.com_cookies.txt"

cd "$YT_DIR" || return 1

if [ -z "$1" ]; then
    echo "Usage: yt <URL> or -f file.txt"
    cd "$START_DIR" || return 1
    return 1
fi

echo "[*] Downloading (MP4 preferred, max 720p)..."

COMMON_OPTS="--output $DOWNLOAD_DIR/%(title).200B.%(ext)s \
--merge-output-format mp4 \
--recode-video mp4 \
--cookies "$COOKIE_FILE" \
--no-playlist"

FORMAT="bv*[height<=720][ext=mp4]+ba[ext=m4a]/b[ext=mp4]/bv*[height<=720]+ba/b"

if [[ "$1" == "-f" ]]; then
    if [ -z "$2" ]; then
        echo "Usage: yt -f file.txt"
        cd "$START_DIR" || return 1
        return 1
    fi

    "$VENV_YT" $COMMON_OPTS -f "$FORMAT" -a "$2"
else
    "$VENV_YT" $COMMON_OPTS -f "$FORMAT" "$1"
fi

echo "[+] Done. Files in: $DOWNLOAD_DIR"

cd "$START_DIR" || return 1
}


Then test with 

yt https://www.youtube.com/watch?v=bqwvfse7Z3A&pp=wgIGCgQQAhgB


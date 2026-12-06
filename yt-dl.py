
#!/usr/bin/env python3
# (c) J~Net 2026

import os
import sys
import subprocess
from pathlib import Path

# Configuration
YT_DIR=Path("/home/jay/Documents/Scripts/PYTHON/yt-dl")
YT_DLP=YT_DIR/"venv/bin/yt-dlp"
DOWNLOAD_DIR=Path.home()/"Downloads"

FORMAT="bv*[height<=720][ext=mp4]+ba[ext=m4a]/b[ext=mp4]/bv*[height<=720]+ba/b"

def main():
    if len(sys.argv)<2:
        print("Usage: python3 yt-dl.py <URL> or -f file.txt")
        return 1

    if not YT_DLP.exists():
        print(f"[!] yt-dlp not found: {YT_DLP}")
        return 1

    DOWNLOAD_DIR.mkdir(parents=True,exist_ok=True)

    args=[
        str(YT_DLP),
        "--output",str(DOWNLOAD_DIR/"%(title).200B.%(ext)s"),
        "--merge-output-format","mp4",
        "--recode-video","mp4",
        "--no-playlist",
        "-f",FORMAT
    ]

    if sys.argv[1]=="-f":
        if len(sys.argv)<3:
            print("Usage: python3 yt-dl.py -f file.txt")
            return 1

        file_path=Path(sys.argv[2]).expanduser()

        if not file_path.is_file():
            print(f"[!] File not found: {file_path}")
            return 1

        args.extend(["-a",str(file_path)])
    else:
        args.append(sys.argv[1])

    print("[*] Downloading (MP4 preferred, max 720p)...")

    try:
        result=subprocess.run(args,cwd=YT_DIR)
        if result.returncode==0:
            print(f"[+] Done. Files in: {DOWNLOAD_DIR}")
        return result.returncode

    except KeyboardInterrupt:
        print("\n[!] Download cancelled.")
        return 130
    except Exception as e:
        print(f"[!] Error: {e}")
        return 1

if __name__=="__main__":
    sys.exit(main())


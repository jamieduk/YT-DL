
#!/bin/bash
# (c) J~Net 2026

set -e

# Configuration
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="$SCRIPT_DIR/venv"
PYTHON_FILE="$SCRIPT_DIR/yt-dl.py"

# Install system dependencies
echo "[*] Installing system dependencies..."
sudo apt-get update
sudo apt-get install -y python3 python3-venv python3-pip ffmpeg

# Check Python
if ! command -v python3 >/dev/null 2>&1; then
    echo "[!] Python3 installation failed."
    exit 1
fi

# Create virtual environment
if [ ! -x "$VENV_DIR/bin/python" ]; then
    echo "[*] Creating Python virtual environment..."
    python3 -m venv "$VENV_DIR"
else
    echo "[*] Existing virtual environment found."
fi

# Update pip
echo "[*] Updating pip..."
"$VENV_DIR/bin/python" -m pip install --upgrade pip

# Install yt-dlp
echo "[*] Installing yt-dlp..."
"$VENV_DIR/bin/python" -m pip install --upgrade yt-dlp

# Check downloader
if [ ! -f "$PYTHON_FILE" ]; then
    echo "[!] Missing Python downloader: $PYTHON_FILE"
    exit 1
fi

chmod +x "$PYTHON_FILE"

# Verify installations
echo
echo "[*] Checking installations..."

python3 --version
"$VENV_DIR/bin/python" --version
"$VENV_DIR/bin/yt-dlp" --version
ffmpeg -version | head -n 1

# Verify Python script
if "$VENV_DIR/bin/python" "$PYTHON_FILE" 2>&1 | grep -q "Usage:"; then
    echo "[+] Python downloader verified."
else
    echo "[!] Python downloader verification failed."
    exit 1
fi

echo
echo "[+] Setup completed successfully!"
echo "[+] Downloader: $PYTHON_FILE"
echo "[+] Virtual environment: $VENV_DIR"
echo "[+] Downloads: $HOME/Downloads"


#!/data/data/com.termux/files/usr/bin/bash
# === Piper TTS Standalone Installer for Termux (Shiner content friendly) ===
# This installs Piper binary, downloads a neutral US English voice model,
# and sets up a simple 'piper' command to generate audio.

set -e
echo "🟢 Starting Piper TTS install for Termux..."

# 1. Install essential Termux packages
echo "📦 Installing dependencies..."
pkg update -y
pkg install -y wget ffmpeg termux-api

# 2. Create Piper folder
mkdir -p ~/piper
cd ~/piper

# 3. Download Piper standalone binary (ARM64)
echo "📥 Downloading Piper binary..."
wget -q --show-progress https://github.com/rhasspy/piper/releases/latest/download/piper_linux_aarch64.tar.gz
tar -xvzf piper_linux_aarch64.tar.gz
chmod +x piper

# 4. Download default voice model (neutral US English, medium speed)
echo "🎙 Downloading default US English voice model..."
mkdir -p ~/piper_models
cd ~/piper_models
wget -q --show-progress \
  https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_US/lessac/medium/en_US-lessac-medium.onnx
wget -q --show-progress \
  https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_US/lessac/medium/en_US-lessac-medium.onnx.json

# 5. Create a simple alias for easy Piper usage
echo "🔗 Setting up 'piper' command..."
echo "alias piper='~/piper/piper'" >> ~/.bashrc
source ~/.bashrc

# 6. Test installation
echo "🧪 Testing Piper TTS..."
echo "Hello from Shiner content. Piper is working perfectly!" | \
~/piper/piper --model ~/piper_models/en_US-lessac-medium.onnx --output_file ~/hello_shiner.wav

echo ""
echo "✅ INSTALL COMPLETE!"
echo "Test audio saved at: ~/hello_shiner.wav"
echo "Play it with:"
echo "  termux-media-player play ~/hello_shiner.wav"
echo ""
echo "Use 'piper --help' to explore more options."

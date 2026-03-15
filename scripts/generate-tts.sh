#!/bin/bash
# Generate TTS audio using Gemini 2.5 Pro Preview TTS
# Usage: bash scripts/generate-tts.sh "<text>" <voice> <output-path>
#
# Example:
#   bash scripts/generate-tts.sh "Bismillah hir Rahman nir Raheem" Orus public/audio/narration.wav
#
# Voices: Orus, Kore, Puck, Charon, Fenrir, Leda, Aoede, Zephyr
# Requires: GEMINI_API_KEY environment variable, python3, ffmpeg

set -euo pipefail

TEXT="$1"
VOICE="${2:-Orus}"
OUTPUT="${3:-voiceover.wav}"
MODEL="${4:-gemini-2.5-pro-preview-tts}"

if [ -z "${GEMINI_API_KEY:-}" ]; then
  echo "Error: GEMINI_API_KEY environment variable is not set"
  exit 1
fi

echo "Generating TTS with $MODEL, voice: $VOICE..."

# Generate raw PCM audio
curl -s "https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent?key=$GEMINI_API_KEY" \
  -H 'Content-Type: application/json' \
  -d "{
    \"contents\": [{\"parts\": [{\"text\": \"$TEXT\"}]}],
    \"generationConfig\": {
      \"response_modalities\": [\"AUDIO\"],
      \"speech_config\": {
        \"voiceConfig\": {
          \"prebuiltVoiceConfig\": { \"voiceName\": \"$VOICE\" }
        }
      }
    }
  }" | python3 -c "
import json, sys, base64
r = json.load(sys.stdin)
audio = r['candidates'][0]['content']['parts'][0]['inlineData']['data']
sys.stdout.buffer.write(base64.b64decode(audio))
" > "${OUTPUT}.raw.pcm"

# Convert PCM to WAV (Gemini outputs s16le, 24kHz, mono)
ffmpeg -y -f s16le -ar 24000 -ac 1 -i "${OUTPUT}.raw.pcm" "$OUTPUT" 2>/dev/null
rm -f "${OUTPUT}.raw.pcm"

# Report duration
DURATION=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$OUTPUT")
echo "Generated: $OUTPUT (${DURATION}s)"

# Voice assistant on homelab

Homelab (the Dell laptop) is also the voice device: its built-in microphone listens for
the wake word and its speakers play the answer. This is done by
[Linux Voice Assistant](https://github.com/OHF-Voice/linux-voice-assistant) (LVA), which
makes a Linux machine a voice satellite for Home Assistant.

## How it works

```
microphone -> LVA (wake word) -> Home Assistant, "ttt" pipeline
  -> Whisper (speech to text, Polish)
  -> "ask <question>" -> Claude agent -> scripts -> PC1 / macbook
  -> Piper (text to speech) -> LVA -> speakers
```

1. LVA listens all the time and detects the wake word locally.
2. After the wake word it streams the audio to Home Assistant.
3. Whisper changes the speech to text. Sentences starting with `ask` go to the agent, see
   [agent-communcation-with-ha.md](agent-communcation-with-ha.md).
4. Piper reads the answer and LVA plays it on homelab.

## Tools
- Linux Voice Assistant - microphone, wake word and playing the answers
- PipeWire (with its PulseAudio server) - access to the microphone and speakers
- ESPHome protocol - connection between LVA and Home Assistant, port 6053
- Whisper and Piper - speech to text and text to speech, see [home-assistant.md](home-assistant.md)

## Setup
- LVA runs in its own compose stack from `~/lva`. A copy of the compose file is in
  `docker/lva/docker-compose.yml`
- Settings are in `~/lva/.env`, which is not in git
- The container uses the host network and the PipeWire socket from `/run/user/1000`
- Lingering is enabled for my user, so PipeWire runs without logging in

```bash
cd ~/lva && docker compose up -d
docker logs lva-linux-voice-assistant-1
```

## To finish
- [ ] Add LVA in Home Assistant: ESPHome integration, host `<homelab IP>`, port `6053`,
      then choose the "ttt" assistant for this device
- [ ] Wake word: `hey_dell` is set, but there is no model for it, so LVA falls back to
      `okay_nabu`. Either add a custom model or set one of the built-in wake words

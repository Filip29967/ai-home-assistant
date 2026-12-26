# Voice assistant on homelab

> Turned off for now: the wake word and speech recognition were too unreliable with the built-in
> microphone. The phone buttons are used instead, see the [README](../README.md).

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

## Connection and wake word
- LVA is added in Home Assistant through the ESPHome integration, host `<homelab IP>`, port `6053`
- The wake word is "Hey Jarvis", one of the built-in models, chosen in the device settings in HA.
  `hey_dell` from `~/lva/.env` has no model, so it is not used

## To finish
- [ ] Set the "ttt" assistant for the LVA device (or as the preferred one). The default
      "Home Assistant" assistant has no speech to text or text to speech

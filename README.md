# AI home assistant

Home assistant controlling my PCs through ssh, with buttons on my phone or by asking the Claude agent.

The main "command center" is an old Dell laptop (homelab) which is turned on all the time.
It runs Home Assistant and the Claude agent, and connects to my other devices: PC1 (Arch Linux)
and a macbook.

```
phone buttons -> Home Assistant -> ssh -> scripts -> PC1 / macbook
"ask ..."     -> Home Assistant -> ssh -> Claude agent -> scripts -> PC1 / macbook
```

The voice part (Linux Voice Assistant, Whisper, Piper) is turned off for now, because the wake word
and speech recognition were too unreliable with the laptop's microphone.

## Tools
- [Home Assistant](https://www.home-assistant.io/) - connects the voice part with the agent
- [Linux Voice Assistant](https://github.com/OHF-Voice/linux-voice-assistant) - turns homelab into the microphone and speaker
- Whisper (speech to text) and Piper (text to speech), both through Wyoming
- [Claude Code](https://code.claude.com/docs) - the agent, runs the scripts
- Docker Compose - runs Home Assistant, Whisper, Piper and Linux Voice Assistant
- Bash, ssh and Wake-on-LAN - controlling the devices

## What works now
- Phone buttons in the Home Assistant app ("Tripple T" panel): wake up, sleep and shut down PC1,
  sleep the macbook, "Good night" (both to sleep), docker on PC1 and status. They run the scripts
  directly, without the Claude agent
- Asking the Claude agent from the terminal (`ttt "text"`) or from Home Assistant (`ask ...`)
- Waking up PC1 (Wake-on-LAN)
- Putting PC1 and macbook to sleep
- Sending files to PC1 and macbook
- Starting, stopping and restarting docker on PC1
- Checking free disk space, load and ssh access

## Planned
- [ ] Bring back hands-free voice on homelab, with a better microphone
- [ ] Local model on PC1, so not everything has to go through Claude
- [ ] Small model on homelab for easy things like waking up devices
- [ ] More options: more services, actions and devices

## Structure
- `scripts/` - scripts used by the agent
- `docker/` - Home Assistant, Piper, Whisper and Linux Voice Assistant (`docker/lva/`)
- `docker/ha-buttons/` - phone buttons: Home Assistant config, dashboard and `install.sh`
- `docs/` - notes on how everything is set up
- `CLAUDE.md` - instructions and rules for the agent

## Phone buttons
```bash
sudo ~/ai-assistant/docker/ha-buttons/install.sh
```
The installer adds the panel to Home Assistant, creates a separate ssh key that can only run
`scripts/ha-button.sh`, restarts Home Assistant and stops the voice containers. The phone needs the
Home Assistant app and access to port 8123 on homelab (allowed in ufw).

## Docs
How Home Assistant talks to the agent: [docs/agent-communcation-with-ha.md](docs/agent-communcation-with-ha.md)

How the voice part works: [docs/voice-assistant.md](docs/voice-assistant.md)

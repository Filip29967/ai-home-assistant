# AI home assistant

Voice assistant controlling my PCs through ssh.

The main "command center" is an old Dell laptop (homelab) which is turned on all the time.
It runs Home Assistant and the Claude agent, and connects to my other devices: PC1 (Arch Linux)
and a macbook.

```
Home Assistant -> ssh -> Claude agent -> scripts -> PC1 / macbook
```

## What works now
- Voice control in Home Assistant: speech to text with Whisper, spoken answers with Piper
- Asking the Claude agent from the terminal (`ttt "text"`) or from Home Assistant (`ask ...`)
- Waking up PC1 (Wake-on-LAN)
- Putting PC1 and macbook to sleep
- Sending files to PC1 and macbook
- Starting, stopping and restarting docker on PC1
- Checking free disk space, load and ssh access

## Planned
- [ ] Local model on PC1, so not everything has to go through Claude
- [ ] Small model on homelab for easy things like waking up devices
- [ ] More options: more services, actions and devices

## Structure
- `scripts/` - scripts used by the agent
- `docker/` - Home Assistant, Piper and Whisper
- `docs/` - notes on how everything is set up
- `CLAUDE.md` - instructions and rules for the agent

How Home Assistant talks to the agent: [docs/agent-communcation-with-ha.md](docs/agent-communcation-with-ha.md)

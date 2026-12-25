# 1. Accessing computers from Dell laptop (homelab)
## Steps
- Setting static IP on all my devices in router settings
- Generated ssh ed25519 key on homelab
- copying public key to devices
```bash
ssh-copy-id -i ~/.ssh/key.pub <user>k@<IP>
```
- Added devices to config file in .ssh dir
- Tested access from homelab to other devices


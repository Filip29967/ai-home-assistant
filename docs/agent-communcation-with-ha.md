# Communication between Home Assistant and the agent

Home Assistant (container on homelab) connects through ssh to homelab itself and
asks the Claude agent. The answer comes back the same way.

```
"ask <question>" in HA Assist (typed, or spoken and transcribed by Whisper)
  -> automation "Ask ttt"
  -> shell_command.ttt (ssh dino@127.0.0.1)
  -> ttt-ha -> ttt -> claude -> scripts/*.sh -> PC1 / macbook
  <- answer is shown in Assist (Piper reads it in the "ttt" pipeline)
```

## Steps
1. The automation catches sentences starting with `ask` and passes the rest as `text`.
2. `shell_command.ttt` removes quotes from the text and sends it through ssh, using
   a separate key from `/config/.ssh`.
3. In `authorized_keys` this key is limited to localhost and can only run `ttt-ha`,
   so HA has no normal shell on homelab.
4. `ttt-ha` takes the question from `SSH_ORIGINAL_COMMAND` and gives it to `ttt`.
5. `ttt` runs `claude -p` (haiku) in this repo, so the agent follows `CLAUDE.md` and
   uses the scripts. The conversation is remembered for 30 minutes in `~/.ttt-session`.

HA config is in `docker/dane/homeassistant`, which is not in git.

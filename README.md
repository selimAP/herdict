# Herdict

**Local voice dictation for Herdr.**

> **Unofficial.** This is a patch that turns Herdr into a small fork. It is not an
> official Herdr plugin and is not affiliated with or endorsed by the Herdr
> project. Please report problems here, not to Herdr.

Speak into the active Herdr pane. Speech is recognised locally with Parakeet TDT
v3 (German, English and more, also mixed), and the text is pasted without being
submitted.

- A microphone button in the active pane, or `F9`, with waveform and timer
- Audio is processed on your own machine and not written to disk
- Works with `herdr --remote`: only your local client is patched
- Optional GPU acceleration through Vulkan
- Manual updates that build and test before switching, with rollback

The project is called Herdict. Its command is `herdr-voice`.

## Why a patch and not a plugin

Herdr 0.9.5 plugins run on the server. With `herdr --remote` that is not the
machine with your microphone, and plugins cannot draw this control. So the
client is patched.

## Status

| | |
|---|---|
| Herdr | 0.9.5 (pinned commit) |
| Linux x86_64, Arch | installed and in use on one machine |
| Linux aarch64 | build and tests run in a container |
| Remote servers | tested over SSH with 0.9.5 and preview 2026-12-05 |
| Other distributions | untested; install the dependencies yourself |
| macOS, Windows | not supported by the installer |

## Quick start

You need the **fingerprint** from the release notes of the version you install.

```sh
git clone https://github.com/selimAP/herdict.git
cd herdict
FP=<fingerprint from the release notes>
echo "$FP  SHA256SUMS" | sha256sum -c && sha256sum -c SHA256SUMS && bash herdr-voice install "$FP"
```

Requirements, updates, rollback and removal: [docs/INSTALL.md](docs/INSTALL.md).

## Use

| Action | How |
|---|---|
| Start | `F9`, the mic icon, or `prefix+m` |
| Stop and insert | `F9`, the stop icon, or `prefix+m` |
| Cancel | the close icon, or `Esc` |

Text goes into the pane where you started, only while it is still focused.
Otherwise the bar holds it for 10 minutes: click **insert**, **copy** or
**discard**, or press `F9` and then `i`, `c` or `d`. Insert uses the pane focused
at that moment.

While recording, the bar is drawn over menus too. If it cannot be drawn for two
seconds, recording stops.

### Settings

- Shortcut: `voice_dictation` under `[keys]` in `~/.config/herdr/config.toml`
- Recurring mistakes: `~/.config/herdr/voice-replacements.txt`, one `heard = wanted` per line
- Icons: `HERDR_VOICE_ICONS=nerd` or `plain`
- Another recorder: `HERDR_VOICE_RECORD`, a command writing 16 kHz mono s16le to stdout

## Limits

- `herdr update` is disabled so it cannot overwrite the patched build.
- Clicking the bar needs `ui.mouse_capture` (on by default).
- One-off `herdr agent attach` views have no button.
- `herdr --version` shows the upstream version number; `herdr-voice status` shows
  which patched build is active.

## Changing the patch

```sh
. ./pins
git clone https://github.com/herdrdev/herdr.git herdr-fork
git -C herdr-fork checkout "$HERDR_COMMIT"
git -C herdr-fork apply ../herdr-voice.patch
# edit, then test as described in Herdr's contributing guide
./release.sh
```

Publish the printed fingerprint in the release notes, not in the repository.

## Security, license

See [SECURITY.md](SECURITY.md). Apache-2.0, see [LICENSE](LICENSE),
[NOTICE](NOTICE) and [THIRD_PARTY.md](THIRD_PARTY.md). The model is licensed
separately.

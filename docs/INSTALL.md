# Herdict: install, update, roll back, uninstall

## Requirements

- Linux on x86_64 or aarch64, with PulseAudio or PipeWire (`pipewire-pulse`), or ALSA
- About 12 GB free for the first build; the speech model is 640 MB
- On Arch the installer offers to install, with `sudo pacman`: `base-devel git cmake
  curl xz libpulse ttf-nerd-fonts-symbols-mono`, and with a GPU also `shaderc
  vulkan-headers vulkan-icd-loader spirv-headers`
- For GPU use, the Vulkan driver for your card
- On other distributions install the equivalents yourself (untested)

Rust, Zig and the test runner are kept private under `~/.cache/herdr-voice-build`.
Your system toolchains are not changed.

## Install

```sh
git clone https://github.com/selimAP/herdict.git
cd herdict
FP=dd9fed143424de2ee41d83356f64778526e49b4582cb3e9c18bdb0f0d8f396b1
echo "$FP  SHA256SUMS" | sha256sum -c && sha256sum -c SHA256SUMS && bash herdr-voice install "$FP"
```

The fingerprint comes from the same repository as the files, so it detects damage
and mismatches, not tampering by someone who controls the repository (see
[SECURITY.md](../SECURITY.md)). To decide for yourself what you trust, read
`herdr-voice`, `pins` and `herdr-voice.patch` first. To install exactly a version
you reviewed earlier, run `git checkout <commit>` before the commands above and
use the fingerprint you noted then.

The installer builds Herdr, runs its tests, builds the speech engine, downloads
and verifies the model, and only then links `~/.local/bin/herdr` to the new build.
Put `~/.local/bin` first in your `PATH`. A `herdr` already at that path is kept
for rollback; one installed elsewhere is left alone.

Detach (`prefix+q`) and start `herdr` again to use the new build. Running servers
and sessions are not stopped.

## Update

A new **Herdr** release:

```sh
herdr-voice check      # is there one?
herdr-voice update     # build, test, switch
```

You are asked to confirm the new release's commit. If the patch does not fit, or
the build or tests fail, the active version stays.

A new version of **Herdict**:

```sh
git pull
git log -p ORIG_HEAD.. -- herdr-voice pins herdr-voice.patch   # what changed
```

Then run the last two lines of [Install](#install) again, with the fingerprint now
shown there.

Optional daily notification (systemd and `notify-send`); it never installs:

```sh
herdr-voice notify on      # or: off
```

If you use `herdr --remote`, `herdr-voice remote user@host` also reports that
machine's Herdr version during updates.

## Roll back

```sh
herdr-voice status               # what is active
herdr-voice list                 # stored builds
herdr-voice rollback             # the previous build
herdr-voice rollback ID          # a particular one
herdr-voice rollback --original  # the Herdr from before Herdict
```

Configuration and session files are backed up to
`~/.local/state/herdr-voice/backups` before each switch. They are not restored
automatically.

## Uninstall

```sh
herdr-voice uninstall
```

Removes the patched builds, the engine, the model, the build cache and the
notification timer, and restores a previous `~/.local/bin/herdr` if there was one.
Your Herdr configuration and the backups stay. To remove those records too:

```sh
rm -rf ~/.local/state/herdr-voice
rm ~/.config/herdr/voice-replacements.txt
```

The system packages stay installed.

## Trouble

- **Build or tests fail:** nothing is switched. See `~/.cache/herdr-voice-build/tests.log`.
- **No microphone button:** check `herdr-voice status` and that `command -v herdr`
  prints `~/.local/bin/herdr`, then restart the client.
- **No sound:** check that `parecord` or `arecord` records from your default source.
- **Empty boxes instead of icons:** `export HERDR_VOICE_ICONS=plain`.

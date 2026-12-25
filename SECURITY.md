# Herdict security

## Reporting a problem

Use **Security → Report a vulnerability** on this repository (GitHub private
reporting). Please do not open a public issue for it. Problems in Herdr itself go
to the Herdr project.

Only the latest release of Herdict is supported.

## Audio and text

- Audio goes from a system recorder through a pipe to a local `parakeet-cli`
  process. Herdict does not write it to disk or send it over the network.
- The recognised text is pasted into a pane. With `herdr --remote` that text, like
  typed input, goes to the remote server.
- Text waiting for your decision stays in memory for at most 10 minutes and
  reaches the clipboard only if you choose **copy**.
- `HERDR_VOICE_RECORD` and `HERDR_VOICE_DIR` choose which programs run. Anyone who
  can set your environment can already run programs as you.

## What is verified

- `SHA256SUMS` covers the installer, the patch and `pins`; its checksum is the
  release fingerprint.
- `pins` fixes the Herdr and whisper.cpp commits and the checksums of the model,
  Zig, rustup and cargo-nextest.
- Rust is verified by rustup, crates by `Cargo.lock`.

## What is not

- The fingerprint is published by the same account as the code. It detects altered
  or damaged files, not a compromised maintainer account.
- A Herdr release newer than the pinned one is trusted on first use: you confirm
  its commit, and the tag may not move afterwards.
- Building runs code from Herdr, whisper.cpp and their dependencies with your user
  rights. The clean environment used for tests is not a security sandbox.
- System packages come from your distribution and are installed with `sudo`.
- Advisories affecting crates in Herdr's `Cargo.lock` apply to the built binary.

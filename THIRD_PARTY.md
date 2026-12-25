# Herdict: third-party software and models

This repository contains source changes and scripts only. It ships no binaries,
model weights or fonts; the installer downloads them from their publishers.

| Component | License | How it is used |
|---|---|---|
| [Herdr](https://github.com/herdrdev/herdr) | Apache-2.0 | patched and built on your machine; the patch quotes its source |
| [whisper.cpp / ggml](https://github.com/ggml-org/whisper.cpp) | MIT | downloaded and built (`parakeet-cli`) |
| [Parakeet TDT 0.6b v3](https://huggingface.co/nvidia/parakeet-tdt-0.6b-v3) | CC BY 4.0 (NVIDIA's model card) | downloaded |
| [GGUF conversion](https://huggingface.co/ggml-org/parakeet-GGUF) | labelled MIT by its publisher | the file that is downloaded |
| Nerd Fonts symbols (Material Design icons) | see the font package | optional system package; only code points are referenced |
| Rust, rustup, cargo-nextest | MIT or Apache-2.0 | private build tools |
| Zig | MIT | private build tool |

## Model attribution

Parakeet TDT 0.6b v3 by NVIDIA, licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), converted to GGUF and
quantized to 8 bits by ggml-org. The conversion's repository is labelled MIT.
The original weights' CC BY 4.0 terms, including attribution, should be assumed
to apply. NVIDIA's other catalogue pages have named other terms for this model;
check them for your use.

## If you distribute a built binary

A binary contains Herdr, its vendored libraries (libghostty-vt, portable-pty)
and many Rust crates. You would have to include their license notices and state
that Herdr was modified. Herdict does not distribute binaries.

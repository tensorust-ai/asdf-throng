# asdf-throng

[asdf](https://asdf-vm.com) plugin for [throng](https://github.com/Mattbusel/throng), a Rust swarm of AI coding agents that hands back only changes that passed your real build and tests.

```sh
asdf plugin add throng https://github.com/tensorust-ai/asdf-throng.git
asdf install throng latest
asdf set throng latest
throng check        # verified build + tests of the current repo
```

Installs the release binary for Linux (x86_64, aarch64, static musl) and macOS (Apple silicon), checked against the release SHA-256. Also works with mise: `mise use asdf:tensorust-ai/asdf-throng@latest`, or directly `mise use "github:Mattbusel/throng[matching=musl]@0.5.0"`.

License: MIT

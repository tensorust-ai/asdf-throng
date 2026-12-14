#!/usr/bin/env bash
fail() {
	echo "asdf-throng: $*" >&2
	exit 1
}

asset_name() {
	local os arch
	os="$(uname -s)"
	arch="$(uname -m)"
	case "${os}/${arch}" in
	Linux/x86_64 | Linux/amd64) echo "throng-x86_64-unknown-linux-musl.tar.gz" ;;
	Linux/aarch64 | Linux/arm64) echo "throng-aarch64-unknown-linux-musl.tar.gz" ;;
	Darwin/arm64 | Darwin/aarch64) echo "throng-aarch64-apple-darwin.tar.gz" ;;
	*) fail "no prebuilt throng for ${os}/${arch}; use 'cargo install throng'" ;;
	esac
}

sha256_of() {
	if command -v sha256sum >/dev/null 2>&1; then
		sha256sum "$1" | awk '{print $1}'
	else
		shasum -a 256 "$1" | awk '{print $1}'
	fi
}

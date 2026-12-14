# Dedi v0.1.2

[Website](https://dedi.run) · [Documentation](https://dedi.run/docs/) · [AI agents](https://dedi.run/agents/) · [Release metadata](release.json)

Run a multiplayer server locally, verify that it speaks your game's protocol and share it through a configured Dedi relay. The CLI and two-player terminal demo are free to install and use. Linux x86-64 is the first supported download.

[Download v0.1.2](https://github.com/Telep-IO/dedi-releases/releases/tag/v0.1.2) · [Inspect installer](install.sh) · [Public key](dedi-release.pub)

## Install

Use a fresh directory with curl, sha256sum, tar and OpenSSL 3. No sudo or account required.

```sh
curl -fsSLO https://github.com/Telep-IO/dedi-releases/releases/download/v0.1.2/install.sh &&
echo '023c194e54d6cf2d99c7d8ede98968e1c16419621e6204f66273c4a6273fed24  install.sh' | sha256sum -c - &&
sh install.sh
```

The installer verifies the archive digest and Ed25519 signature. It creates a link at ~/.local/bin/dedi and keeps the files under ~/.local/share/dedi/v0.1.2. It stops if either path exists.

```sh
export PATH="$HOME/.local/bin:$PATH"
dedi --version
cd "$HOME/.local/share/dedi/v0.1.2"
dedi check
dedi dev up
```

## Sign in for hosting

Run `dedi login` to check your saved session. On a new computer the default server is https://app.dedi.run. If prompted, sign in there, open Account, select Copy CLI token and paste it into the hidden terminal prompt. Use `dedi login --force` to switch accounts. GitHub and Google sessions last up to seven days. Signing out in the browser revokes the corresponding token.

## Play tag

Run the following in each of two other terminals.

```sh
cd "$HOME/.local/share/dedi/v0.1.2"
./tag-game client 127.0.0.1:7777
```

Enter d twice as player one. Type look as player two and check for it=P2. Quit with quit and stop the server with Ctrl-C.

## Verify manually

Download the archive, signature, SHA256SUMS and dedi-release.pub from the release. The SHA-256 of the public key file is `c3a36c395d86118345386801afe3dc3fc16c63cc35cc5883107a00f05daaa33a`. Compare the public key against a trusted copy before verifying.

```sh
sha256sum -c SHA256SUMS &&
openssl pkeyutl -verify -pubin -inkey dedi-release.pub -rawin -in dedi-v0.1.2-linux-x86_64.tar.gz -sigfile dedi-v0.1.2-linux-x86_64.tar.gz.sig
```

## Limits

Local play works offline. Sharing requires a configured control plane and relay. Managed browser hosting requires a Dedi account and prepaid credits. See [pricing](https://dedi.run/pricing/). The CLI waits for the game link during a paid launch. If interrupted, check My games before retrying. Review build commands before running any project.

To uninstall, stop the demo and remove the link and version directory after backing up any changes. The archive includes third-party notices. This repository contains distribution files only.

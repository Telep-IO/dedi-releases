#!/bin/sh
# Dedi v0.1.2 for Linux x86-64. No root privileges or PATH edits.
set -eu
[ "$(uname -s)/$(uname -m)" = Linux/x86_64 ] || { echo "Requires Linux x86-64." >&2; exit 1; }
for cmd in curl openssl sha256sum tar install mktemp; do
  command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }
done
bin="$HOME/.local/bin"
data="$HOME/.local/share/dedi/v0.1.2"
if [ -e "$bin/dedi" ] || [ -L "$bin/dedi" ] || [ -e "$data" ] || [ -L "$data" ]; then
  echo "Existing installation found. Move $bin/dedi and $data aside before installing." >&2
  exit 1
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
trap 'exit 1' INT HUP TERM
base=https://github.com/Telep-IO/dedi-releases/releases/download/v0.1.2
archive=dedi-v0.1.2-linux-x86_64.tar.gz
cat > "$tmp/key.pub" <<'KEY'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAMyBtT4SBUR+IvYzKz2Gukes6beB5U2gcM0RakB8Mwxk=
-----END PUBLIC KEY-----
KEY
for name in "$archive" "$archive.sig"; do
  curl --proto '=https' --proto-redir '=https' -fsSL "$base/$name" -o "$tmp/$name"
done
(
  cd "$tmp"
  echo "47f4b6414761201df24186031801156c0bf45aada456c093d4ce363756d0579c  $archive" | sha256sum -c -
  openssl pkeyutl -verify -pubin -inkey key.pub -rawin -in "$archive" -sigfile "$archive.sig"
  tar xzf "$archive"
  test "$(./dedi-demo/dedi --version)" = "dedi 0.1.2"
)
mkdir -p "$bin" "$(dirname "$data")"
mkdir "$data"
cp -R "$tmp/dedi-demo/." "$data/"
ln -s "$data/dedi" "$bin/dedi"
"$bin/dedi" --version
echo "Installed in $bin. Add it to PATH if needed."
echo "Try the local game with cd \"$data\" && ./dedi dev up"

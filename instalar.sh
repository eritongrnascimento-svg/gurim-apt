#!/bin/sh
# Adiciona o repositório APT do Gurim OS. Uso: curl -fsSL https://eritongrnascimento-svg.github.io/gurim-apt/instalar.sh | sudo bash
set -eu
URL=https://eritongrnascimento-svg.github.io/gurim-apt
CHAVE=/usr/share/keyrings/gurim-archive-keyring.gpg
[ "$(id -u)" -eq 0 ] || { echo "Rode com sudo."; exit 1; }
echo "Baixando a chave do repositório..."
curl -fsSL "$URL/gurim-archive-keyring.gpg" -o "$CHAVE.novo"
mv "$CHAVE.novo" "$CHAVE"
chmod 644 "$CHAVE"
cat > /etc/apt/sources.list.d/gurim.sources <<EOF
Types: deb
URIs: $URL
Suites: stable
Components: main
Signed-By: $CHAVE
EOF
apt-get update < /dev/null
echo "Repositório do Gurim OS adicionado."

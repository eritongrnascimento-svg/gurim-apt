#!/usr/bin/env bash
# Gera o pacote gurim-archive-keyring: dono de /usr/share/keyrings/gurim-archive-keyring.gpg.
# Por que um pacote: a chave do repositório tem validade. Sem um pacote dono do chaveiro, cada PC fica com
# a cópia que veio na ISO e, quando a chave vence, o "apt update" para de funcionar. Com o pacote, renovar
# a validade (ou trocar de chave, com a antiga e a nova juntas) chega a todos pela atualização normal,
# assinada pela chave que eles já têm. Mesmo modelo do debian-archive-keyring e do ubuntu-keyring.
#
# Uso: chaveiro/empacotar.sh            → dist/gurim-archive-keyring_<AAAA.MM.DD>_all.deb
# Depois: ./publicar.sh dist/gurim-archive-keyring_*_all.deb
set -euo pipefail
umask 022
cd "$(dirname "$(readlink -f "$0")")/.."
VERSAO=${VERSAO:-$(date +%Y.%m.%d)}
D=$(mktemp -d)
chmod 755 "$D"
trap 'rm -rf "$D"' EXIT
install -D -m 644 gurim-archive-keyring.gpg "$D/usr/share/keyrings/gurim-archive-keyring.gpg"
install -d "$D/DEBIAN" "$D/usr/share/doc/gurim-archive-keyring"
impressoes=$(gpg --batch --with-colons --show-keys gurim-archive-keyring.gpg | awk -F: '/^fpr:/{print $10}')
validade=$(gpg --batch --with-colons --show-keys gurim-archive-keyring.gpg | awk -F: '/^pub:/{print ($7 ? strftime("%Y-%m-%d", $7) : "sem validade")}')
printf 'Chaves do repositório APT do Gurim OS\nImpressão digital: %s\nValidade: %s\n' "$impressoes" "$validade" \
    > "$D/usr/share/doc/gurim-archive-keyring/LEIAME"
cat > "$D/DEBIAN/control" <<CTRL
Package: gurim-archive-keyring
Version: $VERSAO
Architecture: all
Section: misc
Priority: important
Maintainer: Gurim OS <gurim@gurimos.cloud>
Homepage: https://github.com/eritongrnascimento-svg/gurim-apt
Description: chaves que assinam o repositório APT do Gurim OS
 Mantém o chaveiro do repositório do Gurim atualizado (validade renovada
 e troca de chave com transição), para o apt seguir conferindo as assinaturas.
CTRL
printf 'Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/\nFiles: *\nCopyright: 2026 Gurim OS\nLicense: GPL-3.0+\n On Debian systems, see /usr/share/common-licenses/GPL-3.\n' \
    > "$D/usr/share/doc/gurim-archive-keyring/copyright"
mkdir -p dist
dpkg-deb --root-owner-group --build "$D" "dist/gurim-archive-keyring_${VERSAO}_all.deb" >/dev/null
echo "dist/gurim-archive-keyring_${VERSAO}_all.deb (chave: $impressoes, validade: $validade)"

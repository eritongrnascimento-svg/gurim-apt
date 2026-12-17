#!/bin/sh
# Adiciona o repositório APT do Gurim OS e, no Gurim OS, instala/atualiza os apps do Gurim.
# Uso: curl -fsSL https://eritongrnascimento-svg.github.io/gurim-apt/instalar.sh | sudo bash
#      (com "-s -- --so-repositorio" no fim, só adiciona o repositório)
# Não remove nenhum pacote. Pode rodar mais de uma vez.
set -eu
URL=https://eritongrnascimento-svg.github.io/gurim-apt
CHAVE=/usr/share/keyrings/gurim-archive-keyring.gpg
# Impressão digital da chave que assina o repositório. Também publicada no site (gurimos.cloud/downloads)
# e no README; se a chave mudar, este valor muda num commit visível, e o download de outra chave é recusado.
IMPRESSAO=4147E7C98786FFD15C739FF416323907E730908B
APPS="gurim-update gurim-store lume-store gurim-player gurim-calculadora gurim-pdf gurim-monitor gurim-archive gurim-smart"
[ "$(id -u)" -eq 0 ] || { echo "Rode com sudo."; exit 1; }

echo "Baixando a chave do repositório..."
curl -fsSL "$URL/gurim-archive-keyring.gpg" -o "$CHAVE.novo"
# confere a impressão digital antes de confiar na chave (gpg num diretório temporário, sem tocar no do root)
tmp=$(mktemp -d)
achada=$(gpg --homedir "$tmp" --batch --with-colons --show-keys "$CHAVE.novo" 2>/dev/null | awk -F: '/^fpr:/{print $10; exit}')
rm -rf "$tmp"
if [ "$achada" != "$IMPRESSAO" ]; then
    rm -f "$CHAVE.novo"
    echo "ERRO: a chave baixada ($achada) não é a do Gurim OS ($IMPRESSAO). Nada foi alterado." >&2
    exit 1
fi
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

[ "${1:-}" = "--so-repositorio" ] && exit 0
. /etc/os-release
[ "${ID:-}" = gurim ] || { echo "Fora do Gurim OS: instale os apps que quiser com sudo apt install <pacote>."; exit 0; }

# Apps do Gurim: só os que já estão publicados no repositório (os outros chegam depois, pelo Gurim Update)
lista=""
for p in $APPS; do
    if apt-cache policy "$p" < /dev/null | grep -q 'gurim-apt'; then lista="$lista $p"; fi
done
if [ -n "$lista" ]; then
    echo "Instalando/atualizando os apps do Gurim:$lista"
    # --no-remove: se algo pedir para remover pacote, para em vez de remover
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-remove $lista < /dev/null
fi
echo "Pronto. Daqui em diante os apps do Gurim se atualizam pelo Gurim Update."

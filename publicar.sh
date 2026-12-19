#!/usr/bin/env bash
# Gurim OS — publica pacotes no repositório APT (GitHub Pages).
#
# Uso:
#   ./publicar.sh [pacote.deb ...]   copia os .deb para pool/ e refaz os índices assinados
#   ./publicar.sh fonte.dsc          copia o pacote-fonte (.dsc e os arquivos que ele cita) para pool/:
#                                    obrigatório para pacotes GPL modificados (ex.: o KWin do Gurim)
#   ./publicar.sh                    só refaz os índices (ex.: depois de apagar um pacote do pool)
#
# A chave privada fica no chaveiro do GPG (~/.gnupg), nunca neste repositório.
# A impressão digital da chave usada está em CHAVE (criada por ./criar-chave.sh).
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
SUITE=stable
COMP=main
ARCH=amd64
VALID_UNTIL_DAYS=${GURIM_APT_VALID_UNTIL_DAYS:-14}
[[ $VALID_UNTIL_DAYS =~ ^([1-9]|[12][0-9]|30)$ ]] || { echo "GURIM_APT_VALID_UNTIL_DAYS deve ser de 1 a 30 dias."; exit 2; }
CHAVE=$(tr -d ' \n' < CHAVE)
# Usa o pinentry do agente do usuário (normalmente uma janela gráfica); permita loopback
# apenas quando o mantenedor pedir explicitamente via GPG_PINENTRY_MODE=loopback.
GPG_PINENTRY_MODE=${GPG_PINENTRY_MODE:-ask}

# 1. Copia os pacotes novos para pool/main/<letra>/<nome>/
for deb in "$@"; do
    if [[ $deb == *.dsc ]]; then
        nome=$(awk '/^Source:/{print $2; exit}' "$deb")
        case $nome in lib*) letra=${nome:0:4} ;; *) letra=${nome:0:1} ;; esac
        destino=pool/$COMP/$letra/$nome
        mkdir -p "$destino"
        cp -v "$deb" "$destino/"
        # os arquivos citados no .dsc (orig.tar e debian.tar), da mesma pasta
        awk '/^Files:/{f=1; next} /^[^ ]/{f=0} f && NF==3 {print $3}' "$deb" | while read -r arq; do
            cp -v "$(dirname "$deb")/$arq" "$destino/"
        done
        continue
    fi
    nome=$(dpkg-deb -f "$deb" Package)
    case $nome in lib*) letra=${nome:0:4} ;; *) letra=${nome:0:1} ;; esac
    destino=pool/$COMP/$letra/$nome
    mkdir -p "$destino"
    cp -v "$deb" "$destino/"
done

# 2. Índices: um Packages com amd64 + all (apt busca binary-amd64)
D=dists/$SUITE/$COMP/binary-$ARCH
mkdir -p "$D"
apt-ftparchive --arch "$ARCH" packages pool > "$D/Packages"
gzip -9nkf "$D/Packages"
xz -9kf "$D/Packages"
[[ -s $D/Packages ]] || { echo "Nenhum pacote em pool/"; exit 1; }

# Fontes (deb-src): índice dos .dsc do pool, para quem precisa do código dos pacotes modificados
S=dists/$SUITE/$COMP/source
mkdir -p "$S"
apt-ftparchive sources pool > "$S/Sources"
gzip -9nkf "$S/Sources"
xz -9kf "$S/Sources"

apt-ftparchive \
    -o APT::FTPArchive::Release::Origin="Gurim OS" \
    -o APT::FTPArchive::Release::Label="Gurim OS" \
    -o APT::FTPArchive::Release::Suite="$SUITE" \
    -o APT::FTPArchive::Release::Codename="$SUITE" \
    -o APT::FTPArchive::Release::Architectures="$ARCH" \
    -o APT::FTPArchive::Release::Components="$COMP" \
    -o APT::FTPArchive::Release::Description="Apps do Gurim OS" \
    -o APT::FTPArchive::Release::Valid-Until="$(date -u -R -d "+${VALID_UNTIL_DAYS} days")" \
    release "dists/$SUITE" > "dists/$SUITE/Release.tmp"
mv "dists/$SUITE/Release.tmp" "dists/$SUITE/Release"

# 3. Assinatura (o GPG pede a senha da chave)
rm -f "dists/$SUITE/InRelease" "dists/$SUITE/Release.gpg"
gpg --pinentry-mode "$GPG_PINENTRY_MODE" --default-key "$CHAVE" --digest-algo SHA512 --clearsign -o "dists/$SUITE/InRelease" "dists/$SUITE/Release"
gpg --pinentry-mode "$GPG_PINENTRY_MODE" --default-key "$CHAVE" --digest-algo SHA512 -abs -o "dists/$SUITE/Release.gpg" "dists/$SUITE/Release"

# 4. Chave pública (o que os usuários baixam)
gpg --export "$CHAVE" > gurim-archive-keyring.gpg
gpg --armor --export "$CHAVE" > gurim-archive-keyring.asc

# 5. Conferência antes do push: assinatura, arquivos citados e um "apt update" de verdade
./conferir.sh
echo
echo "Pronto. Agora: git add -A && git commit -m 'Pacotes atualizados' && git push"

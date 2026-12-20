#!/usr/bin/env bash
# Confere o repositório antes do push: se algo aqui falhar, o "apt update" dos usuários falharia também.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
SUITE=stable
R=dists/$SUITE
falhas=0
ok()  { echo "  ok    $*"; }
ruim() { echo "  FALHA $*"; falhas=$((falhas + 1)); }

echo "Conferindo o repositório:"
gpgv --keyring ./gurim-archive-keyring.gpg "$R/InRelease" 2>/dev/null && ok "InRelease assinado" || ruim "assinatura do InRelease"
gpgv --keyring ./gurim-archive-keyring.gpg "$R/Release.gpg" "$R/Release" 2>/dev/null && ok "Release.gpg" || ruim "Release.gpg"

# A assinatura autentica o campo; a validade curta limita replay/freeze de índices antigos.
mapfile -t valid_until_fields < <(awk -F': ' '$1 == "Valid-Until" {print $2}' "$R/Release")
if (( ${#valid_until_fields[@]} != 1 )); then
    ruim "Release deve conter exatamente um Valid-Until"
else
    expira=$(date -u -d "${valid_until_fields[0]}" +%s 2>/dev/null || printf '0')
    agora=$(date -u +%s)
    if (( expira <= agora )); then
        ruim "Valid-Until ausente, inválido ou expirado"
    elif (( expira > agora + 30 * 86400 )); then
        ruim "Valid-Until excede o limite de 30 dias"
    else
        ok "Valid-Until válido (${valid_until_fields[0]})"
    fi
fi

# Todo arquivo citado no Packages existe e tem o SHA-256 certo
while read -r arq sha; do
    if [[ ! -f $arq ]]; then ruim "falta $arq"
    elif [[ $(sha256sum "$arq" | cut -d' ' -f1) != "$sha" ]]; then ruim "SHA-256 diferente: $arq"
    else ok "$arq"; fi
done < <(awk '/^Filename:/{f=$2} /^SHA256:/{print f, $2}' "$R/main/binary-amd64/Packages")

# Simula um "apt update" de um usuário, com a chave pública e o repositório local
TEST_TMP=${GURIM_APT_CHECK_TMPDIR:-$PWD/testes}
mkdir -p "$TEST_TMP"
T=$(mktemp -d "$TEST_TMP/.teste-apt.XXXX"); trap 'rm -rf "$T"' EXIT
mkdir -p "$T"/{etc/sources.list.d,etc/preferences.d,etc/trusted.gpg.d,state/lists/partial,cache/archives/partial}
cp gurim-archive-keyring.gpg "$T/etc/trusted.gpg.d/gurim.gpg"
URI=${PWD// /%20}
FPR=$(tr -d ' \n' < CHAVE)
cat > "$T/etc/sources.list.d/gurim.sources" <<EOF
Types: deb
URIs: file://$URI
Suites: $SUITE
Components: main
Signed-By: $FPR
EOF
: > "$T/etc/sources.list"
if apt-get update -q \
    -o Dir::Etc="$T/etc" -o Dir::State="$T/state" -o Dir::Cache="$T/cache" \
    -o Dir::Etc::TrustedParts="$T/etc/trusted.gpg.d" \
    -o Dir::State::status=/var/lib/dpkg/status -o Debug::NoLocking=1 \
    -o APT::Sandbox::User="$(id -un)" > "$T/log" 2>&1 && ! grep -qE "^(W|E):" "$T/log"; then
    ok "apt update"
    apt-cache -o Dir::Etc="$T/etc" -o Dir::Etc::TrustedParts="$T/etc/trusted.gpg.d" \
        -o Dir::State="$T/state" -o Dir::Cache="$T/cache" \
        -o Dir::State::status=/var/lib/dpkg/status dumpavail 2>/dev/null |
        awk '/^Package:/{p=$2} /^Version:/{print "        " p " " $2}'
else
    ruim "apt update:"; sed 's/^/        /' "$T/log"
fi

if (( falhas )); then echo "$falhas falha(s): NÃO publique."; exit 1; fi
echo "Tudo certo."

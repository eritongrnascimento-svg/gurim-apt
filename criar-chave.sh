#!/usr/bin/env bash
# Cria a chave GPG que assina o repositório (uma vez só). O GPG pede uma senha: guarde-a bem.
# A chave privada fica em ~/.gnupg. Faça backup dela (pendrive ou gerenciador de senhas), nunca no GitHub:
#   gpg --export-secret-keys --armor <impressão digital> > gurim-apt-PRIVADA.asc
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
if [[ -s CHAVE ]]; then echo "Já existe uma chave: $(cat CHAVE)"; exit 1; fi
NOME="Gurim OS - repositório APT"
EMAIL="271584996+eritongrnascimento-svg@users.noreply.github.com"
gpg --pinentry-mode loopback --quick-generate-key "$NOME <$EMAIL>" ed25519 sign never
FPR=$(gpg --list-keys --with-colons "$NOME <$EMAIL>" | awk -F: '/^fpr:/{print $10; exit}')
echo "$FPR" > CHAVE
sed -i "s/CHAVE_AQUI/$FPR/" README.md
echo
echo "Chave criada: $FPR"
echo "Certificado de revogação: ~/.gnupg/openpgp-revocs.d/$FPR.rev (guarde junto com o backup)"

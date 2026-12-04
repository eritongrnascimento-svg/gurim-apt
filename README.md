# Repositório APT do Gurim OS

Apps do [Gurim OS](https://github.com/eritongrnascimento-svg/gurim-os) pelo APT: instalam e atualizam junto com o
resto do sistema. Este repositório é servido pelo GitHub Pages em
<https://eritongrnascimento-svg.github.io/gurim-apt>.

Feito para o Gurim OS 0.3.1-alfa e para o Ubuntu 26.04 e derivados (amd64).

## Adicionar ao sistema (depois de instalar o Gurim OS)

```bash
sudo curl -fsSLo /usr/share/keyrings/gurim-archive-keyring.gpg https://eritongrnascimento-svg.github.io/gurim-apt/gurim-archive-keyring.gpg
```

```bash
printf 'Types: deb\nURIs: https://eritongrnascimento-svg.github.io/gurim-apt\nSuites: stable\nComponents: main\nSigned-By: /usr/share/keyrings/gurim-archive-keyring.gpg\n' | sudo tee /etc/apt/sources.list.d/gurim.sources
```

```bash
sudo apt update
```

Depois disso, as atualizações dos apps do Gurim chegam pelo Gurim Update, junto com as do sistema.

Ou, com um comando só, que faz os três passos acima:

```bash
curl -fsSL https://eritongrnascimento-svg.github.io/gurim-apt/instalar.sh | sudo bash
```

### Remover

```bash
sudo rm /etc/apt/sources.list.d/gurim.sources /usr/share/keyrings/gurim-archive-keyring.gpg && sudo apt update
```

## Pacotes

| Pacote | App |
|---|---|
| `lume-store` | Gurim Store, a loja de apps |
| `nexus-boot` | Nexus Boot, gerenciador de inicialização UEFI |
| `aliandeb` | AlianDeb, converte pacotes `.rpm` para `.deb` |
| `gurim-update` | Gurim Update, atualizações com o risco de cada uma |

Os outros apps do Gurim (Player, Jogos, Segurança, Teclado…) entram aqui assim que forem empacotados.

## Impressão digital da chave

A chave que assina o repositório é `48F4DBC6A6059A17748BEF66921080A64D4B49C9`. Confira com:

```bash
gpg --show-keys /usr/share/keyrings/gurim-archive-keyring.gpg
```

## Para quem mantém

- `./criar-chave.sh`: cria a chave de assinatura, uma vez só. A chave privada fica em `~/.gnupg` e o backup dela
  vai para fora do GitHub.
- `./publicar.sh pacote.deb ...`: copia os pacotes para `pool/`, refaz e assina os índices, e roda o `./conferir.sh`.
- `./conferir.sh`: confere as assinaturas, os SHA-256 e simula um `apt update`. Se falhar, não publique.

## Licença

Os scripts deste repositório estão sob a GPL-3.0. Cada pacote mantém a licença do próprio app.

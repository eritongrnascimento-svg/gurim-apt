# Repositório APT do Gurim OS

Apps do [Gurim OS](https://github.com/eritongrnascimento-svg/gurim-os) pelo APT: instalam e atualizam junto com o
resto do sistema. Este repositório é servido pelo GitHub Pages em
<https://eritongrnascimento-svg.github.io/gurim-apt>.

Feito para o Gurim OS (0.5.x) e para o Ubuntu 26.04 e derivados (amd64).

## Adicionar ao sistema (depois de instalar o Gurim OS)

```bash
sudo curl -fsSLo /usr/share/keyrings/gurim-archive-keyring.gpg https://eritongrnascimento-svg.github.io/gurim-apt/gurim-archive-keyring.gpg
```

Confira a impressão digital antes de seguir. Tem que aparecer `4147E7C98786FFD15C739FF416323907E730908B`; se for outra, apague o arquivo e não continue:

```bash
gpg --show-keys /usr/share/keyrings/gurim-archive-keyring.gpg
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

## Código-fonte dos pacotes modificados (GPL)

O Gurim distribui versões modificadas de programas GPL. O código correspondente fica aqui:

- **KWin** (`kwin-wayland`, `kwin-common`, `kwin-data`, `libkwin6`, versão `4:6.6.7-0ubuntu0.1gurim3`): pacote-fonte
  em `pool/main/k/kwin/` (`.dsc`, `.orig.tar.xz` e `.debian.tar.xz` com os patches do Gurim em `debian/patches/gurim-*`).
  Pelo APT: acrescente `deb-src` em `Types:` do `gurim.sources` e rode `apt source kwin`.
- **Better Blur DX** (`kwin-better-blur-dx-gurim`): código de origem e patch em `fontes/kwin-better-blur-dx-gurim/`.

O código do **Gurim Update** fica em [gurim-update](https://github.com/eritongrnascimento-svg/gurim-update).

Achou uma falha? Veja [SECURITY.md](SECURITY.md).

## Pacotes

| Pacote | App |
|---|---|
| `gurim-store` | Gurim Store, catálogo de apps (APT, Flatpak e pacotes locais). [Código-fonte e histórico](https://github.com/eritongrnascimento-svg/gurim-store). |
| `gurim-update` | Gurim Update: atualizações com o risco de cada uma, fontes, drivers e kernels |
| `gurim-recovery` | Gurim Recovery para PCs amd64 com UEFI, com kernel e ambiente próprios |
| `gurim-player` | Gurim Player, música e vídeo |
| `gurim-effects` | Gurim Effects, tratamento do microfone e equalização da saída |
| `gurim-calculadora` | Gurim Calculadora |
| `gurim-fotos` | Gurim Fotos, visualizador e editor de imagens |
| `gurim-discos` | Gurim Discos, discos e partições |
| `gurim-pendrive` | Gurim Pendrive, grava imagens e formata pendrives |
| `ilha` | Gurim Shell (Ilha), grade de aplicativos e busca |
| `gurim-leitor` | Gurim Leitor, livros (EPUB, FB2, TXT, CBZ) e a Bíblia |
| `gurim-leitor-biblia` | Bíblia Livre para o Gurim Leitor (CC BY 3.0 BR) |
| `gurim-pdf` | Gurim PDF, leitor e editor de PDF |
| `gurim-monitor` | Gurim Monitor, monitor do sistema e otimizador de memória |
| `gurim-archive` | Gurim Archive, compactador (zip, 7z, rar, tar…) |
| `gurim-smart` | Gurim Smart, troca de arquivos com o app do celular e o celular como webcam |
| `gurim-compartilhar` | Gurim Compartilhar, pastas na rede da casa com Windows, Mac, Linux e celular. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-compartilhar). |
| `gurim-camera` | Gurim Câmera, foto, vídeo, leitor de códigos e câmera virtual (OBS, Zoom, Teams, navegador) |
| `gurim-captura` | Gurim Captura, foto e vídeo da tela com marcação ao vivo, leitura de texto e tradução |
| `gurim-notepad` | Gurim NotePad, editor de texto e código em abas, com 20 linguagens |
| `gurim-notes` | Gurim Notes, notas adesivas na área de trabalho, com prazo |
| `gurim-bloco` | Pacote de transição: o Bloco de Notas virou Gurim NotePad e Gurim Notes |
| `gurim-agenda` | Gurim Agenda, calendário e alarmes, com Google Agenda só para leitura |
| `gurim-certificados` | Gurim Certificados, certificados digitais no navegador |
| `gurim-comum` | Aparência, layouts e Informações do sistema, usados pelos outros apps |
| `gurim-converter` | Gurim Converter, converte vídeos para editar no DaVinci Resolve no Linux |
| `gurim-davinci` | Gurim DaVinci, instala o DaVinci Resolve a partir do pacote oficial baixado por você |
| `gurim-emojis` | Gurim Emojis, seletor de emojis |
| `gurim-files` | Gurim Files, gerenciador de arquivos com cópia conferida no disco (beta, opcional). [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-files). |
| `gurim-terminal` | Gurim Terminal, terminal com abas, divisões e conferência do que é colado (beta, opcional). [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-terminal). |
| `gurim-action` | Gurim Action, barra inteligente que abre com Alt + Espaço: programas, arquivos e controles do sistema (beta, opcional). [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-action). |
| `gurim-safe` | Gurim Safe (alfa), cofre de senhas em KDBX 4, só neste computador. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-desktop/tree/main/gurim-safe) |
| `gurim-familia` | Gurim Família (alfa), controle dos pais: tempo de uso, internet e aplicativos por conta de criança. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-familia). |
| `gurim-leitor-tela` | Gurim Leitor de Tela, lê em voz alta o que está na tela, sem internet (opcional). [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-acessibilidade). |
| `gurim-voz` | Gurim Voz, fala em português para o leitor de tela e para os programas que falam pelo sistema. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-acessibilidade/tree/main/voz). |
| `gurim-voz-faber` | Voz Faber para o Gurim Voz (CC0) |
| `gurim-desktop-manager` | Desktop Manager (alfa), instala, liga e desliga o Gurim Desktop e o Plasma. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-desktop/tree/main/gurim-desktop-manager) |
| `gurim-desktop` | Gurim Desktop Environment (beta), área de trabalho opcional do Gurim OS, ao lado do Plasma. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-desktop) |
| `gurim-login` | Gurim Login (beta), tela de entrada do Gurim OS. Instalar não troca a tela: `sudo gurim-login ativar`. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-desktop) |
| `gurim-pin` | Gurim PIN (beta), entrar e desbloquear a tela com PIN. Só liga quando você cria um. [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-desktop) |
| `gurim-gpu` | Gurim GPU, monitor e ajustes da placa de vídeo |
| `gurim-icones` | Gurim Ícones, temas de ícones claro e escuro |
| `gurim-wallpapers` | Papéis de parede do Gurim OS em 4K, com modo dinâmico (imagens CC BY-SA 4.0). [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-wallpapers). |
| `gurim-jogos` | Gurim Jogos, modo jogo, Proton e discos |
| `gurim-teclado` | Gurim Teclado, luz e ajustes do teclado |
| `gurim-teclado-virtual` | Gurim Teclado Virtual, teclado na tela para toque e acessibilidade, com sugestão de palavras no próprio computador (opcional). [Código-fonte](https://github.com/eritongrnascimento-svg/gurim-acessibilidade/tree/main/teclado). |
| `nexus-boot` | Nexus Boot, gerenciador de inicialização UEFI |
| `lintrucks-vtc` | LinTrucks VTC |
| `pdv-pro` | PDV PRO |

Os outros apps do Gurim (Segurança…) entram aqui assim que forem empacotados.

## Impressão digital da chave

A chave que assina o repositório é `4147E7C98786FFD15C739FF416323907E730908B`. Confira com:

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

### Gurim Recovery

O APT instala as cinco partes da imagem como dependências de `gurim-recovery`. O pacote principal monta a imagem e confere o SHA-256 antes de usá-la. Reserve pelo menos 2 GB livres para o download, os arquivos instalados e a montagem.

Para publicar uma nova versão, use uma pasta vazia para os pacotes gerados.

```bash
saida=$(mktemp -d)
./preparar-recovery.sh /caminho/para/gurim-recovery_VERSAO_amd64.deb "$saida"
./publicar.sh "$saida"/*.deb
```

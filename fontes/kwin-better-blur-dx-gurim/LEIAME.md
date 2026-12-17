# Fonte do kwin-better-blur-dx-gurim (GPL-3.0)

O pacote `kwin-better-blur-dx-gurim` do repositório APT é o efeito
[Better Blur DX](https://github.com/xarblu/kwin-effects-better-blur-dx) (GPL-3.0) com uma
modificação do Gurim OS. Aqui está o código correspondente, como a GPL pede:

- `kwin-effects-better-blur-dx-2.6.0.orig.tar.xz`: o código de origem (base 2.6.0) usado no build;
- `gurim-sem-rastro-gelatinosas.patch`: a modificação do Gurim (`src/window.cpp`): sem rastro de
  desfoque com as janelas gelatinosas.

Para compilar:

```bash
tar -xJf kwin-effects-better-blur-dx-2.6.0.orig.tar.xz
cd kwin-effects-better-blur-dx-2.6.0 && patch -p1 < ../gurim-sem-rastro-gelatinosas.patch
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr && cmake --build build
```

Compilado contra o KWin 4:6.6.7-0ubuntu0.1gurim3, cujo fonte (.dsc) está em `pool/main/k/kwin/`
e no índice `deb-src` deste repositório.

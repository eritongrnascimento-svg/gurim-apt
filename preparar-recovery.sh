#!/bin/bash
# Gera um pacote principal e cinco dependências para manter cada .deb abaixo de 100 MiB.
set -euo pipefail
umask 022
deb=$(realpath "${1:?informe o pacote completo do Recovery}")
dest=$(realpath -m "${2:?informe a pasta de saída}")
mkdir -p "$dest"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
dpkg-deb -R "$deb" app
[[ $(dpkg-deb -f "$deb" Package) == gurim-recovery && $(dpkg-deb -f "$deb" Architecture) == amd64 ]]
v=$(dpkg-deb -f "$deb" Version)-1
base=app/usr/lib/gurim/recovery
(cd "$base" && sha256sum -c SHA256SUMS)
split -n 5 -d -a 1 "$base/recovery.squashfs" parte
cmp <(cat parte{0,1,2,3,4}) "$base/recovery.squashfs"
rm "$base/recovery.squashfs"
build() {
    local out="$dest/${2}_${v}_amd64.deb"
    dpkg-deb --root-owner-group -Zzstd -z3 --build "$1" "$out"
    (( $(stat -c %s "$out") < 100*1024*1024 ))
}
deps=''
for i in 0 1 2 3 4; do
    pkg=gurim-recovery-imagem-$i
    deps+=", $pkg (= $v)"
    mkdir -p "$pkg/DEBIAN" "$pkg/usr/lib/gurim/recovery/partes"
    mv "parte$i" "$pkg/usr/lib/gurim/recovery/partes/$i"
    cat > "$pkg/DEBIAN/control" <<CTL
Package: $pkg
Version: $v
Architecture: amd64
Section: admin
Priority: optional
Maintainer: Gurim OS <https://gurimos.cloud>
Installed-Size: $(du -sk "$pkg/usr" | cut -f1)
Description: Gurim Recovery - parte $((i+1)) de 5 da imagem de recuperação
 O Gurim Recovery monta e verifica a imagem durante a instalação.
CTL
    build "$pkg" "$pkg"
done
sed -i "s/^Version:.*/Version: $v/; /^Depends:/s/$/$deps/" app/DEBIAN/control
cat > montar <<'PI'
set -e
(
    cd /usr/lib/gurim/recovery
    if [ ! -f recovery.squashfs ] || ! sha256sum -c SHA256SUMS >/dev/null 2>&1; then
        arquivo=$(mktemp .recovery.XXXXXXXX)
        trap 'rm -f "$arquivo"' EXIT
        cat partes/0 partes/1 partes/2 partes/3 partes/4 > "$arquivo"
        hash=$(awk '$2=="recovery.squashfs"{print $1}' SHA256SUMS)
        printf '%s  %s\n' "$hash" "$arquivo" | sha256sum -c -
        chmod 644 "$arquivo"
        mv -f "$arquivo" recovery.squashfs
    fi
    sha256sum -c SHA256SUMS
)
PI
sed -i '1r montar' app/DEBIAN/postinst
cat > app/DEBIAN/postrm <<'PI'
#!/bin/sh
set -e
case "$1" in
    remove|purge) rm -f /usr/lib/gurim/recovery/recovery.squashfs ;;
esac
PI
chmod 755 app/DEBIAN/postrm
build app gurim-recovery

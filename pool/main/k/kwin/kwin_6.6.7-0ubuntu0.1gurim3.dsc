Format: 3.0 (quilt)
Source: kwin
Binary: kwin-common, kwin-data, kwin-dev, kwin-wayland, libkwin6
Architecture: any all
Version: 4:6.6.7-0ubuntu0.1gurim3
Maintainer: Kubuntu Developers <kubuntu-devel@lists.ubuntu.com>
Uploaders: Aurélien COUDERC <coucouf@debian.org>, Patrick Franz <deltaone@debian.org>
Homepage: https://projects.kde.org/projects/kde/workspace/kwin
Standards-Version: 4.7.0
Vcs-Browser: https://code.launchpad.net/~kubuntu-packagers/kubuntu-packaging/+git/kwin
Vcs-Git: https://git.launchpad.net/~kubuntu-packagers/kubuntu-packaging/+git/kwin
Build-Depends: breeze-dev (>= 4:6.6.5~), cmake (>= 3.16~), debhelper-compat (= 13), dh-sequence-kf6, dh-sequence-python3, extra-cmake-modules (>= 6.22.0~), gettext, hwdata, knighttime-dev (>= 6.6.5~), kscreenlocker-dev (>= 6.6.5~), kwayland-dev (>= 4:6.6.4~), libcanberra-dev, libcap-dev [linux-any], libcap2-bin [linux-any], libdisplay-info-dev, libdrm-dev (>= 2.4.116~), libegl-dev (>= 1.2~), libeis-dev, libepoxy-dev (>= 1.3), libfontconfig-dev, libfreetype-dev, libgbm-dev, libice-dev, libinput-dev (>= 1.26~), libkdecorations3-dev (>= 4:6.6.4~), libkf6auth-dev (>= 6.22.0~), libkf6colorscheme-dev (>= 6.22.0~), libkf6config-dev (>= 6.22.0~), libkf6configwidgets-dev (>= 6.22.0~), libkf6coreaddons-dev (>= 6.22.0~), libkf6crash-dev (>= 6.22.0~), libkf6dbusaddons-dev (>= 6.22.0~), libkf6declarative-dev (>= 6.22.0~), libkf6doctools-dev (>= 6.22.0~), libkf6globalaccel-dev (>= 6.22.0~), libkf6guiaddons-dev (>= 6.22.0~), libkf6i18n-dev (>= 6.22.0~), libkf6idletime-dev (>= 6.22.0~), libkf6itemviews-dev (>= 6.22.0~), libkf6kcmutils-dev (>= 6.22.0~), libkf6newstuff-dev (>= 6.22.0~), libkf6notifications-dev (>= 6.22.0~), libkf6package-dev (>= 6.22.0~), libkf6runner-dev (>= 6.22.0~), libkf6service-dev (>= 6.22.0~), libkf6svg-dev (>= 6.22.0~), libkf6widgetsaddons-dev (>= 6.22.0~), libkf6windowsystem-dev (>= 6.22.0~), libkf6xmlgui-dev (>= 6.22.0~), libkglobalacceld-dev (>= 6.6.5~), libkirigami-dev (>= 6.22.0~), liblcms2-dev, libpipewire-0.3-dev (>= 0.3.29), libplasma-dev (>= 6.6.7~), libplasmaactivities-dev (>= 6.6.4~), libqaccessibilityclient-qt6-dev, libsm-dev, libsystemd-dev, libudev-dev [linux-any], libwayland-dev (>= 1.22~), libx11-xcb-dev, libxcb-composite0-dev (>= 1.10~), libxcb-cursor-dev, libxcb-damage0-dev (>= 1.10~), libxcb-dri3-dev (>= 1.10~), libxcb-glx0-dev (>= 1.10~), libxcb-icccm4-dev, libxcb-image0-dev, libxcb-keysyms1-dev, libxcb-present-dev (>= 1.10~), libxcb-randr0-dev (>= 1.10~), libxcb-render0-dev (>= 1.10~), libxcb-res0-dev, libxcb-shape0-dev (>= 1.10~), libxcb-shm0-dev (>= 1.10~), libxcb-sync-dev (>= 1.10~), libxcb-util-dev, libxcb-xfixes0-dev (>= 1.10~), libxcb-xinerama0-dev (>= 1.10~), libxcb-xinput-dev (>= 1.10~), libxcb-xkb-dev (>= 1.10~), libxcb-xtest0-dev, libxcb1-dev (>= 1.10~), libxcursor-dev, libxcvt-dev (>= 0.1.1~), libxkbcommon-dev (>= 0.7.0~), libxkbcommon-x11-dev, pkgconf, plasma-wayland-protocols (>= 1.19.0~), python3:any, qt6-5compat-dev (>= 6.10.0~), qt6-base-dev (>= 6.10.0~), qt6-base-dev-tools (>= 6.10.0~), qt6-base-private-dev (>= 6.10.0+dfsg~), qt6-declarative-dev (>= 6.10.0~), qt6-declarative-private-dev (>= 6.10.0~), qt6-sensors-dev (>= 6.10.0~), qt6-svg-dev (>= 6.10.0~), qt6-tools-dev (>= 6.10.0~), qt6-wayland-dev (>= 6.10.0~), wayland-protocols (>= 1.44~), xwayland (>= 2:22.1.7-1~)
Package-List:
 kwin-common deb kde optional arch=any
 kwin-data deb kde optional arch=all
 kwin-dev deb libdevel optional arch=any
 kwin-wayland deb kde optional arch=any
 libkwin6 deb libs optional arch=any
Checksums-Sha1:
 1f2a414cb28458f80cbd2c399a023d6c60beabaa 8889584 kwin_6.6.7.orig.tar.xz
 94ce101808066663e29dc920a6c9f5f37de2a926 39556 kwin_6.6.7-0ubuntu0.1gurim3.debian.tar.xz
Checksums-Sha256:
 7a395f043d299cd0c6fe985f9dbdcd02eadb2f3d4281aed3acf1c1c5297c355f 8889584 kwin_6.6.7.orig.tar.xz
 3970693bdcdf1b1660cab1b9a34c28dff80c3ff734041985f26e409bb44b7706 39556 kwin_6.6.7-0ubuntu0.1gurim3.debian.tar.xz
Files:
 cb15cc859d99d908091e4efb1afe9c16 8889584 kwin_6.6.7.orig.tar.xz
 e6bdab3050dc950a25e8bae6c5880235 39556 kwin_6.6.7-0ubuntu0.1gurim3.debian.tar.xz
Original-Maintainer: Debian Qt/KDE Maintainers <debian-qt-kde@lists.debian.org>

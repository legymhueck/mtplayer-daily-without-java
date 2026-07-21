# Contributor: zzzardoz <zzzardoz at mail dot de>
# Maintainer: opencode <noreply@opencode.ai>

pkgname=mtplayer-daily-without-java
_realname=MTPlayer
_majorver=21
_middlever=6
_minorver=2026.07.17
pkgver=${_majorver}.${_middlever}.d${_minorver//./}
pkgrel=1
pkgdesc="Offers access to the Mediathek of several public tv stations from DE/AT/CH (daily build without bundled Java)"
arch=('any')
url="https://www.p2tools.de/mtplayer/"
license=('GPL3')
conflicts=('mtplayer' 'mtplayer-daily')
provides=('mtplayer')
depends=('ffmpeg' 'java-environment>=17')
makedepends=()
optdepends=('vlc: play videos directly from MTPlayer')
source=("https://www.p2tools.de/download/mtplayer/daily/${_realname}-${_majorver}-${_middlever}__${_minorver}.zip"
        "mtplayer.desktop"
        "mtplayer.sh")
sha256sums=('a3c417ff9d3982d2568cc1bc1cd2700da98effeff2a2fe31ad0f38c14e92dd61'
            '43e53a319d220e373f245c1e24cc584fa61abad2b36603b348c614e202e8fc12'
            '3d79c56e1a8adaf81e208ac6f11e221e63c44f0bce550259ff817fb8cd1ea80a')

package() {
  install -d "$pkgdir"/opt
  cp -r "$srcdir"/${_realname} "$pkgdir"/opt
  install -Dm755 "$srcdir"/mtplayer.sh "$pkgdir"/usr/bin/mtplayer
  install -Dm644 "$srcdir"/mtplayer.desktop \
    "$pkgdir"/usr/share/applications/mtplayer.desktop
  find "$pkgdir" -name "*.exe" -exec rm {} \;
  install -Dm644 "$pkgdir"/opt/${_realname}/${_realname}.png \
    "$pkgdir"/usr/share/pixmaps/${_realname}.png
  rm -f "$pkgdir"/opt/${_realname}/${_realname}.png
}

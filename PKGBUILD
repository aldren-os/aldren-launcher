pkgname=aldren-launcher
pkgver=0.1.0
pkgrel=1
pkgdesc="Aldren desktop launcher"
arch=('any')
url="https://github.com/aldren/aldren-launcher"
license=('MIT')

depends=('quickshell')

source=()
sha256sums=()

package() {
    install -dm755 "$pkgdir/usr/share/aldren-launcher"

    # Application components
    cp -r "$startdir/components" \
        "$pkgdir/usr/share/aldren-launcher/"

    # Documentation
    install -Dm644 "$startdir/README.md" \
        "$pkgdir/usr/share/doc/aldren-launcher/README.md"
}

pkgname=virtualbow
pkgver=0.10.0
pkgrel=1
pkgdesc='Software tool for designing and simulating bows'
arch=('x86_64')
url='https://github.com/bow-simulation/virtualbow'
license=('custom:PolyForm-Noncommercial-1.0.0')

depends=(
    'qt6-base'
)
makedepends=(
    'cargo'
    'cmake'
    'boost'
    'eigen'
    'nlohmann-json'
    'catch2'
)

source=(
    "https://github.com/bow-simulation/virtualbow/archive/refs/tags/v0.10.0.tar.gz"
)

sha256sums=('SKIP')

build() {
    cd "$srcdir/virtualbow-0.10.0"

    # Build the Rust solver and FFI library first.
    cargo build --release --manifest-path=solver/Cargo.toml

    # Configure the GUI.
    cmake -B build \
        -S gui \
        -DCMAKE_BUILD_TYPE=Release

    # Build only the application and CLI. Not building tests because of Catch2 version mismatch
    cmake --build build --target virtualbow-gui virtualbow-cli
}

package() {
    cd "$srcdir/virtualbow-0.10.0"

    # GUI
    install -Dm755 \
        build/application/virtualbow-gui \
        "$pkgdir/usr/bin/virtualbow-gui"

    # CLI
    install -Dm755 \
        build/application/virtualbow-cli \
        "$pkgdir/usr/bin/virtualbow-cli"

    # Desktop entry
    install -Dm644 \
        gui/platforms/linux/virtualbow-gui.desktop \
        "$pkgdir/usr/share/applications/virtualbow-gui.desktop"

    # Application icon
    install -Dm644 \
        gui/resources/icons/logo.svg \
        "$pkgdir/usr/share/icons/hicolor/scalable/apps/virtualbow.svg"

    # User manual
    cp -r \
        gui/resources/docs/user-manual \
        "$pkgdir/usr/share/virtualbow/"
    
    # License
    install -Dm644 \
        LICENSE.md \
        "$pkgdir/usr/share/licenses/$pkgname/LICENSE.md"
}

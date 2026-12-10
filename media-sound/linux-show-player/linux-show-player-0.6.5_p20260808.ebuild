# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
PYTHON_COMPAT=( python3_{12..14} )

inherit desktop distutils-r1 xdg

# Snapshot of the upstream "pyqt6" branch (draft PR #331): Qt 5 and PyQt5 are
# no longer in ::gentoo, and no released version uses PyQt6 yet.
COMMIT="c70ce870802470e02be7cd8fbaf05cb78c3c20c9"

DESCRIPTION="Cue player for stage productions"
HOMEPAGE="https://www.linux-show-player.org/ https://github.com/FrancescoCeruti/linux-show-player"
SRC_URI="https://github.com/FrancescoCeruti/${PN}/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/falcon-4.0.1[${PYTHON_USEDEP}]
	dev-python/humanize[${PYTHON_USEDEP}]
	dev-python/jack-client[${PYTHON_USEDEP}]
	dev-python/mido[${PYTHON_USEDEP}]
	>=dev-python/numpy-1.26.4[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/platformdirs[${PYTHON_USEDEP}]
	dev-python/pyalsa[${PYTHON_USEDEP}]
	dev-python/pygobject:3[${PYTHON_USEDEP}]
	dev-python/pyqt6[gui,svg,widgets,${PYTHON_USEDEP}]
	dev-python/python-osc[${PYTHON_USEDEP}]
	dev-python/python-rtmidi[${PYTHON_USEDEP}]
	dev-python/qdigitalmeter[${PYTHON_USEDEP}]
	dev-python/qtpy[pyqt6,${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/sortedcontainers[${PYTHON_USEDEP}]
	media-libs/gstreamer:1.0[introspection]
	media-libs/gst-plugins-base:1.0[alsa,introspection]
	media-libs/gst-plugins-good:1.0
	media-libs/gst-plugins-bad:1.0
	media-plugins/gst-plugins-jack:1.0
	media-plugins/gst-plugins-soundtouch:1.0
"

src_prepare() {
	default
	# Upstream pins pyalsa to a git revision; Portage provides it as a
	# regular package, so drop the git source from the dependency list.
	sed -i -e '/^pyalsa = /d' pyproject.toml || die
}

python_install_all() {
	distutils-r1_python_install_all

	domenu dist/linuxshowplayer.desktop
	newicon -s 512 dist/linuxshowplayer.png linuxshowplayer.png
	insinto /usr/share/metainfo
	doins dist/linuxshowplayer.metainfo.xml
	insinto /usr/share/mime/packages
	doins dist/linuxshowplayer.xml
	newicon -s 512 -c mimetypes dist/application-x-linuxshowplayer.png application-x-linuxshowplayer.png
}

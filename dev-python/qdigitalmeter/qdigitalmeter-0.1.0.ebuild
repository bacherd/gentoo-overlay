# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Simple digital peak meter widget for PyQt5, PyQt6, PySide2 and PySide6"
HOMEPAGE="https://github.com/FrancescoCeruti/QDigitalMeter https://pypi.org/project/qdigitalmeter/"

LICENSE="LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/qtpy-2.4[gui,widgets,${PYTHON_USEDEP}]
"

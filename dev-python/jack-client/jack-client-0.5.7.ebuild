# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# Based on ::gentoo dev-python/jack-client-0.5.5, bumped for Python 3.14.

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_PN="JACK-Client"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="JACK Audio Connection Kit client for Python"
HOMEPAGE="
	https://pypi.org/project/JACK-Client/
	https://github.com/spatialaudio/jackclient-python
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Tests need a running JACK server and a working ALSA output device.
RESTRICT="test"

BDEPEND="dev-python/cffi[${PYTHON_USEDEP}]"
RDEPEND="${BDEPEND}
	dev-python/numpy[${PYTHON_USEDEP}]
	virtual/jack
"

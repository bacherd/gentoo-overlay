# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Minimalist ASGI/WSGI framework for building REST APIs"
HOMEPAGE="https://falconframework.org/ https://github.com/falconry/falcon https://pypi.org/project/falcon/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

# Upstream's test suite needs many optional web frameworks; not packaged here.
RESTRICT="test"

python_compile() {
	# Build the pure-Python variant; the optional Cython module only
	# provides a small speed-up and would pull in Cython plus a C build.
	local -x FALCON_DISABLE_CYTHON=1
	distutils-r1_python_compile
}

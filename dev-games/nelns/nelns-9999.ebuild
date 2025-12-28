# Copyright 1999-2010 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

# Note: This ebuild uses the version of NeL from the Ryzom repo
# luabind is available from the gamerlay overlay

EAPI=3

inherit eutils cmake-utils mercurial

DESCRIPTION="Game server base services for NeL - a cross-platform toolkit for MMOs, providing the base for both client and server, including a 3d engine, network engine and sound engine."
HOMEPAGE="http://dev.ryzom.com/projects/nel"
LICENSE="GPL-2"
SLOT="0"

KEYWORDS="~amd64"
IUSE=""
DEPEND="
	media-libs/libpng
	net-misc/curl[ssl]
	media-libs/openal
	net-analyzer/rrdtool
	dev-db/mysql
	media-libs/jpeg
	dev-libs/libxml2
	media-libs/freealut
	dev-cpp/luabind
	media-libs/libvorbis
	media-libs/libogg
	media-libs/freetype:2
	x11-base/xorg-server
	x11-libs/libXxf86vm
	media-libs/mesa
"
RDEPEND="${DEPEND}"

# http://ryzom.hg.sourceforge.net:8000/hgroot/ryzom/ryzom
EHG_PROJECT="ryzom"
EHG_REPO_URI="http://ryzom.hg.sourceforge.net:8000/hgroot/ryzom/ryzom"

S="${WORKDIR}/ryzom/code/nelns"

append-ldflags $(no-as-needed)

src_prepare () {
	epatch "${FILESDIR}/nelns-destdir.patch"
}

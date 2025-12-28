# Copyright 1999-2007 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

inherit eutils games

MY_PV=${PV/_/-}
MY_P=defcon-v${MY_PV}

DESCRIPTION="Global thermonuclear war simulation with multiplayer support"
HOMEPAGE="http://www.introversion.co.uk/defcon/"
SRC_URI="http://download.introversion.co.uk/defcon/linux/${MY_P}.tar.gz"

LICENSE="Introversion"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="dynamic"
RESTRICT="strip"

RDEPEND=">=sys-libs/glibc-2.3
	x86? (
		dynamic? (
			media-libs/libogg
			media-libs/libsdl
			media-libs/libvorbis )
		x11-libs/libX11
		x11-libs/libXau
		x11-libs/libXext
		x11-libs/libXdmcp )
	amd64? ( >=app-emulation/emul-linux-x86-sdl-2.3-r1 )"
DEPEND=""

S=${WORKDIR}/${MY_P}

src_install() {
	local dir=${GAMES_PREFIX_OPT}/${PN}

	insinto "${dir}"
	dodoc doc/linux.txt manual.pdf || die "dodoc failed"

	exeinto "${dir}"/lib
	doexe lib/defcon.bin.x86 || die
	if ! use dynamic ; then
		doexe lib/lib* || die
	fi

	insinto "${dir}"/lib
	doins lib/{main.dat,sounds.dat} || die

	games_make_wrapper ${PN} "${dir}"/lib/defcon.bin.x86 "${dir}" "${dir}"/lib
	make_desktop_entry ${PN} "Defcon"

	prepgamesdirs
}

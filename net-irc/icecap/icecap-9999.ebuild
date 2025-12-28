# Copyright 1999-2007 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

inherit eutils mercurial

DESCRIPTION="A client-server model IRC client. Includes the server and optionally client (irssi2)."
HOMEPAGE="http://icecap.irssi2.org/"
EHG_REPO_URI="http://hg.dovecot.org/icecap/"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~x86 ~amd64"
IUSE="client ipv6 ssl"
RESTRICT="strip"

DEPEND="=sys-devel/automake-1.9*
	>=sys-devel/autoconf-2.59
	sys-devel/libtool:1.5
	dev-util/pkgconfig
	sys-devel/gettext
	ssl? ( dev-libs/openssl )"
RDEPEND="${DEPEND}"

S="${WORKDIR}/${PN}"

src_compile() {
	./autogen.sh || die "./autogen.sh failed"
	econf $(use_with client) $(use_with ipv6) $(use_with ssl) || die "econf failed"
	emake || die "emake failed"
}

src_install() {
	emake DESTDIR="${D}" install || die "make install failed"
	dodoc AUTHORS ChangeLog NEWS README doc/irssi2-intro.txt doc/protocol.txt
	rm -Rf ${D}/usr/share/doc/irssi2/
}

pkg_postinst() {
	elog "For information on setting up icecap, please see the wiki: http://icecap.irssi2.org"
}

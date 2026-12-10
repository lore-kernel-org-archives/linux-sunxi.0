Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925648;
	b=imvZqnXh+84tg2jprVc4sobcUoUXvEs13lmyLXxgoJcJ1/rjGWs1UORFOgURgSBc5oAM
	 G7IlbApIatg7Lbbojv/SUs7TSlwiDr7enWRlYTot+eBt1oTJgjj6+1+SeHSa4m59SXR9W
	 HlIdmb35Dw6K6X8GbGgSvWnFikLyV1rrYjicSrWxuXCvTD843tGHJOLc4LfosXhSPDIvL
	 ECZUaguXFiVEPzfQUdg+ZsV3CVA5TFCzmkPD5XnY+gi6MSaZoq6mrhUCshDL9fBklEJGO
	 KCVpaSJ2a/phfXDdzAYJF1BTRGBe+TKmZd5epzJIEtXNZQ2kWyUdMGUZcv4aqvZBAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925648;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=juNdSw4IHlzjQlIaHfsdlD26fnbOtzy+FfBTtt85sBo=;
	b=TQt9ossXBtvtMD4vBMDDKG/m5howJPxyovy5jCXJPuIRon2RAKxcmQOe62NSFAKPbLT4
	 OHQzEN0X8FEGYh9rcq3N2TJ3rDM44VDKyqaHQSpXTPtdpElx8GiHl7/psUxOTOkaSDtq+
	 PHr4V2e77mRXHScEFfiNWHF4/TxNyQm5hLYMENHR2zYR6uYsXhkcWLUqXitAOg/YwYPHN
	 G32wbhFsI7rtpqQvTPehbIZS9Sou4in7Hpq8yV6brfuRHTbINBgxpF0O+asQ/nvHhiN0y
	 NzC+RlfVskJtRvalfNF+hX/1/d6lgIGw5j64sr062C/zelwpCWNyJWEeadT7U8s/KNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je9FYE54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F71606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je9FYE54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBAF11F00A07;
	Thu, 10 Dec 2026 18:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925648;
	bh=juNdSw4IHlzjQlIaHfsdlD26fnbOtzy+FfBTtt85sBo=;
	h=Date:From:To:Cc:Subject;
	b=Je9FYE542+DJm+pZpPhA+HXG6ylR/KOy1QdcK9DUdFyB4LBIsEcaUHYEPgbjZjeJA
	 QadaxfZSnUt5mXEWkOwrUZWQpjr0dauw+Ach4u8kzGaRryOkxwOyIx3oP3oOcRxmX+
	 UYML2iTzZr4D08DdjlLuw+yz52L8UFeiXREBL/3HMQjpjE4EOReh1fUuEb9i74SBnm
	 uSMhwhDAyRhX7TjurE5togY46N8jS4Ec4RaByVlkTM3dyQlpyE5IQw6w2ZDC7WgXC0
	 INrP0/3M92JWU96HjnZgDW6klsldf6l0lCpQAlIgtp8sNPpVRCel1iGv8+7hlUz8xG
	 4mBOpIgp8zEAA==
Date: Fri, 11 Dec 2026 02:00:43 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: soc@kernel.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/2] Allwinner driver changes for 7.5
Message-ID: <axroy3xDDCfHJRFT@home.wens.tw>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FzqgyoTFqPX7s1WG"
Content-Disposition: inline


--FzqgyoTFqPX7s1WG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-drivers-for-7.5

for you to fetch changes up to 0579c829dab1bcc328a2b31cc4d39a4205d10c9b:

  soc: sunxi: sram: Release node references when claims fail (2026-12-08 01:53:19 +0800)

----------------------------------------------------------------
Allwinner driver changes for 7.5

One non-urgent fix to the SRAM driver to release OF node references
in some error paths.

----------------------------------------------------------------
Zhu Jun (1):
      soc: sunxi: sram: Release node references when claims fail

 drivers/soc/sunxi/sunxi_sram.c | 2 ++
 1 file changed, 2 insertions(+)

--FzqgyoTFqPX7s1WG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE2nN1m/hhnkhOWjtHOJpUIZwPJDAFAmsa6MsACgkQOJpUIZwP
JDDQ2xAAkhiVphkCNRkq2FcxhY0yknbti1zFiQ9RIRXJEERKW+21S+a1nx6gU3Nu
P2Aqw9A2ASolJRBBf6/1ruFI24SF0UuOUjDkPwklSlj/W2QIrw8GL/9qqCwKRoek
RJavosKs7ixiTiC1/prOv5OaBQ7AsZjq5OTsIGtKdo2RKFK9EuxDlNdIpP4YDnKP
RRrOy3Rw3GY/i2f0cxe+k7V/ZJ9qaemW7sR04lF2GwUZha5OpQuN04flI7TNknQn
uuATvN4ax7tRI/u1Sy1s4D4/wenuUCRCy71gjEi6MWmjEeKg4lb0xxrTWG7TM0He
+VJgkO7BXbwUVVQ5BpCYMu2JYv6lHmIeuAhHgPl03pX+W1gTiwjHQnDlWLwDycXy
EsK2zEN4axSlWeoFZbs34yx9BFpA6XpZ/A1gXNYpOBEbtHmRWrhTC0ka2wdzrWfr
UXBNfffbGWV3RoZ+YA6qq7G1oDwX58kzhPfVrC18J7288sPcvVpeLdsFcxR0GZNN
0disZEOn0UdbI3DS9JVXc0FcxojOTo3hq7b1227Nn/qr4/bspPL0cfndvxfkyvy7
8p5FnEIIV62JafThqt3OVstje+ThTr4XqK3gAjxYVWnnuNzaqkOLYp6vSowyeALo
BJRax62DE9NtakuwrqHJaugLz1m0NQp91WGLlsmaPmx5lvqATEk=
=KrFd
-----END PGP SIGNATURE-----

--FzqgyoTFqPX7s1WG--

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116935;
	b=GO8TLfS/aw1UFfdijds9dstbV1uekbeixUXnt5iSKrhqxXIZKiVbAs6t4HEr7lbXLEDz
	 +ypLogEJ4t3m7Fni5CDNdnAxX/OTu2R9lQddPepFRVxfs/9BbhBWyCuutN+0H8lYUfL5s
	 BE1AqhkNDFJlMUzX53y10po+jIUum5kJn62b3IW9ZQFKmd9OOZHNChKzPOdThxJqjHYSx
	 l6KUOsT0lcCZO8Kzz0/LqkwynyuURY69SXH39hVkOujFCp+Fdr4XiJ0VTnNA2Pb4HVolZ
	 sNZrtQXh/VDkPqT09Nl9JrrWJiWvWW8NGisaBxQ17jwtuU7DnssPOjoxn+754c+j7Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116935;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=OF5dxA76xeqp31opcRVjt8i7bzix1icEPLcH8s2/4f0=;
	b=0kVOf+0e6Nxt1eVn3+GfUh9vP75YxGsSF0X6cxAixBBxJb+i1upWBNn+Tx6B7QbZpr86
	 XYWp9T/TCj2U4SvuNrAByx2l8ywN1+H3KDv3qq6APyw6Xg6pvTte/vgUEwT7vSR8a/X/L
	 9ePEv2e1BzXzzgS3K1eotOm1r71EIMueAsj+5GPKN3KgiL5acLtiKXZQtQnsWFgcbkf71
	 WFjrgVYNe+xo4ng6PkuVkrhqqBVc+dJf3Wb5UL4ElzQU1oSw/beX6BtujT+JPJaeMf94Q
	 EAjBx+f32roZYyI13QThT0W6+L1mYtikgPD4YZXNBpPzazPHX+sEH5vfK7X/oQyyLbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QW4ppowV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF56606A320;
	Tue,  1 Dec 2026 09:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF56606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QW4ppowV
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D7B1E201BD1;
	Tue, 01 Dec 2026 10:22:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796116931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OF5dxA76xeqp31opcRVjt8i7bzix1icEPLcH8s2/4f0=;
	b=QW4ppowVFmTN624oYutKVdm7Qooq46Ykr4+zPFbuPo3/FzTq0gjhMwWyITU03/FpyN3HzI
	PReJkn4ZzeUYXALjniMU6csGS3mwY1UgSvY1inDp2xxWQevf0CSRA3cBP5DQTC5emG0Q2r
	HfqM2MMOBvoxMQPAoutvP8l63122F8WZrw2v7a/kxH419HEhV/4/7busLQCMuPWlv+CzEl
	Y0+BTEuhOrKi3Mcv1krswEOvzm3hKEsc7dmc9Zw0DYpPjsS0JifgHXX39Lhila+v24xDZO
	fnmZJf7rS/KM4WCtLTC+Dq2Owla46ltDWcvXHfbmwusKLn4KjqnrMHtKshofZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796116931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OF5dxA76xeqp31opcRVjt8i7bzix1icEPLcH8s2/4f0=;
	b=Dv5iq+FkM5jdfHWLKBFyP9cslesorRa5erm5h68ODoTdOBXnBj31g2hE0HYPiA35FsqM9j
	Pnpu2vrefwQ8QJgULo1OeYw/ctbRDcuswVXsmDC3WFSQpOp2xtByuDswZM3RkxMYR3dUKK
	eLREFh6N/BuQdt1bOwt/ZpdAvF4uRqDozhxOAyPiXwqByrbW9pUY1xK+4+UfkOJKK1AqJx
	VHuBEFCPGaZ/GdoVzLk8xGl+oF/m3Zf10l0qxGx4ws3HyBuKEsMbf3+LK3Km0/KEsK+5cN
	ZYF1GzqpcDJy6JNjivVbWeN792bjLJfp04HYPpSSBH+VbxoL4kuTMB3DUnU26Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796116931; a=rsa-sha256;
	cv=none;
	b=g2Ts68AustpCC6KUDv+gWPIwebsiUEzPpK7B/nYT+iLoxIt/zuhcX0qQjZsXrVSbLEI60Q
	uMI4e/xRkCcxvgW4YF8drqneauI73iRJ6y+C2ULSkBE+W1PU41WyIb+GaU6Ia8YMNjMs7r
	MV9LK+F4JzVA4JWrzk7DEaykfMNCuY9FUu2TCtBELPhLRINWk79wbNyZVkH6/kj1dDmDll
	zIstXuf/5p0pozJZ2+UZqh8WmBAxERkI/gLDfKRkKTfjD5mhS6hCIns0crD5y8xB14uvj1
	uWzXZLzgtGnQkOLOnARXCLpHcX6+xOkIFRB5AaQvvYCJKEEd52ZeZGJZC9FX1g==
Message-ID: <48a518516b379fccb771fb25fdd3a3d71ff8278d.camel@pengutronix.de>
Subject: Re: [PATCH v2 2/9] phy: allwinner: Add Allwinner A733 Cadence Combo
 PHY driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Alastair D'Silva <alastair@d-silva.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lorenzo Pieralisi	 <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod
 Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,  Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Lee Jones
 <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, 	linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, 	linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:22:11 +0100
In-Reply-To: <20261130052450.177136-3-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
	 <20261130052450.177136-3-alastair@d-silva.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mo, 2026-11-30 at 16:24 +1100, Alastair D'Silva wrote:
> Add a generic PHY driver for the Allwinner A733 (sun60i) Cadence Combo
> PHY in PCIe Gen3 mode.
>=20
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  MAINTAINERS                                 |   8 +
>  drivers/phy/allwinner/Kconfig               |  13 +
>  drivers/phy/allwinner/Makefile              |   1 +
>  drivers/phy/allwinner/phy-sun60i-combophy.c | 372 ++++++++++++++++++++
>  4 files changed, 394 insertions(+)
>  create mode 100644 drivers/phy/allwinner/phy-sun60i-combophy.c
>=20
[...]
> diff --git a/drivers/phy/allwinner/Kconfig b/drivers/phy/allwinner/Kconfi=
g
> index fb584518b2d0..911d40d1e558 100644
> --- a/drivers/phy/allwinner/Kconfig
> +++ b/drivers/phy/allwinner/Kconfig
> @@ -57,3 +57,16 @@ config PHY_SUN50I_USB3
>  	  part of Allwinner H6 SoC.
> =20
>  	  This driver controls each individual USB 2+3 host PHY combo.
> +
> +config PHY_SUN60I_COMBOPHY
> +	tristate "Allwinner A733 (sun60i) Cadence Combo PHY driver"
> +	depends on ARCH_SUNXI || COMPILE_TEST
> +	depends on HAS_IOMEM && OF
> +	depends on RESET_CONTROLLER

Please drop, this is not a reset controller driver.
The consumer API has stubs.

regards
Philipp

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486078;
	b=H8FCACNgej3OZ/uxHUUjW4f/c0Cc6Xow/lZ+Q3bDLB72Q0gT45K4MdrmMV0hj8W61OeB
	 O26pHzpFYVLVBlDwtXSqPu8W89EVt5+BrMSVEWkFDfWDewJb9Cb868JRBEh2J+7kebyqd
	 O3RomG+7sIYHxKxF5XnyZD9/+2NnhcA+dPce0l0a9Xa+sgTQsJyr/NGzQZcuOtKjfMfZp
	 3yrJiVR9r7Xt3Cw6sH4UqH+eVq3Ex9CDrWmG5XkbZyPdCjVaffvvaRYxdnpsMnfqZJHBL
	 Kbo38pTLfkgPNK4tkriTBWwmUf+eETc1Bxic4sahVse7/gz/AZ8gZ3OPfAufuMq5nRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Yeq07S2N27EuRND/xB5FiQCqAmpEdSJBBChVqC4K6wU=;
	b=tM+xtB6KkcNdGWJRvy3eag8N2/KQWv+/oeAG5a9Q8aInK6OcNXyadkWjdpYT24CzIihF
	 3uC/OEv2TdouNYxbG01Fy9WcFZ4hwV5SoOfJFSG8TtUA5JkOuvkGi1hU4JCQ4d6gFNcdL
	 s7z7AfPk1vmuw4Q8srLA8PjnxOh/H/IOs4vCPh0HQmmGF0LTM5T0cceWu7R1V97wRe+nt
	 Uj5s9tUADoueNm/noimzAk3NWbtR7A+9peNxd23UUEP+PUGseK8ofEcI2iFqsJB0qYair
	 z0+orWJrZLCXYL11TRYTdUO/RIUABbclgjDlJbPvy881yYvQJsB+SgVCKwvKK6wqN5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1BJSUQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AF7606A339;
	Sat,  5 Dec 2026 15:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1BJSUQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547C71F00A07;
	Sat,  5 Dec 2026 15:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796486078;
	bh=Yeq07S2N27EuRND/xB5FiQCqAmpEdSJBBChVqC4K6wU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1BJSUQNY14gQdKv42xzT02jH7yZzxK/gg6DYPnuLJGpDAc14Mf/zf44924kLp2IV
	 Tl54zxfi+jvqETwEr8u14+oXQVfSNAddhdpUi2vN4mLmmFjwWfDs3NT1+PVM59LqP3
	 yY7t0lVYkl8f3Qk2J0w/8Ce8ZAvhv6H0DA31YtqYZZ5DxuDfPeQz+dC+g2nXA5zm81
	 ww+VVzIAlM9LS1fR9YTVanzrVgTXqYhUUhdIRBNSfXaVlNxc22qP6BYR1PSQnfOMLR
	 GxchbvSufBL5SuoBtckGamwoMiAxhyfYTedILHaqm6aXRA3ycilhW/HSm7mC5JQ5Zv
	 NnECo7heF/sPg==
Message-ID: <sashiko-outbox-251719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm: dts: sunxi: Add AiLian MR-DHV3 board with
 SPI NAND
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zunyi Hu" <roberhu001@163.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205154002.13537-3-roberhu001@163.com>
References: <20261205154002.13537-1-roberhu001@163.com>
 <20261205154002.13537-3-roberhu001@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 15:54:37 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm: dts: allwinner: V3s USB OTG mode enabled without ehci
  and ohci nodes
- [Low] arm: dts: allwinner: deprecated sunxi-common-regulators.dtsi
  included on V3s
- [Low] arm: dts: allwinner: redundant mmc1 disabled override and
  unsorted nodes
- [Low] arm: dts: allwinner: incomplete changelog, sunxi prefix, and
  filename
--

commit f5582d7a5b78dd112590a50d081683154e543e92
Author: Zunyi Hu <roberhu001@163.com>

> arm: dts: sunxi: Add AiLian MR-DHV3 board with SPI NAND
>
> The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
> China. PCB silkscreen reads "MR-DHV3_V1.0".
>
> Hardware details from the board:
> - SoC (U1): Allwinner V3s (R4054BB 2741), 24 MHz (Y1), 32.768 kHz (X1)
> - SPI NAND (U6): Winbond 25N01GVZEIG (W25N01GV, 1 Gbit) on SPI0
> - Console (J12): RX0 / TX0 / GND (UART0)
>
> Enable UART0, MMC0, EMAC, USB OTG, and describe fixed MTD partitions
> for boot0, U-Boot, kernel and rootfs.
>
> Signed-off-by: Zunyi Hu <roberhu001@163.com>

[Severity: Low]
The commit message omits the green heartbeat GPIO LED (led-run on PG3) that
this patch enables.

Also, the subject uses the deprecated "arm: dts: sunxi:" prefix rather than
"ARM: dts: allwinner:", and the DTS filename sun8i-v3s-mr-dhv3.dts omits
the vendor prefix (sun8i-v3s-ailian-mr-dhv3.dts), unlike the other V3s
boards in arch/arm/boot/dts/allwinner/Makefile.

> diff --git a/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts b/arch/arm=
/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
> new file mode 100644
> index 0000000000000..94922f8f8308c
> --- /dev/null
> +++ b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
> @@ -0,0 +1,110 @@

[ ... ]

> +/dts-v1/;
> +#include "sun8i-v3s.dtsi"
> +#include "sunxi-common-regulators.dtsi"

[Severity: Low]
Should this board define a local regulator-3v3 node instead of including
sunxi-common-regulators.dtsi?

That include is only used for reg_vcc3v3 on mmc0, yet it instantiates
unused always-enabled regulators (vcc3v0, vcc5v0) with deprecated
non-generic names and pulls in disabled nodes referencing UART0 pins and
nonexistent Port H pins on V3s (compare sun8i-v3s-netcube-kumquat.dts).

[ ... ]

> +&mmc1 {
> +	status =3D "disabled";
> +};

[Severity: Low]
Is this &mmc1 override needed?  sun8i-v3s.dtsi already leaves mmc1 disabled
by default, so re-disabling it here has no effect; if the intent is to note
a pin conflict with led-run on PG3, a comment on led-run would be clearer.

Also, the top-level phandle overrides (&uart0, &mmc0, &spi0, &emac,
&usb_otg, &usbphy) are not ordered alphabetically as in the other V3s board
files.

[ ... ]

> +&usb_otg {
> +	dr_mode =3D "otg";
> +	status =3D "okay";
> +};
> +
> +&usbphy {
> +	usb0_id_det-gpios =3D <&pio 5 6 GPIO_ACTIVE_HIGH>; /* PF6 */
> +	status =3D "okay";
> +};

[Severity: Medium]
Can USB OTG host mode work here without enabling ehci and ohci?

On V3s, sun8i_v3s_cfg sets phy0_dual_route =3D true in
drivers/phy/allwinner/phy-sun4i-usb.c.  When PF6 goes low for host mode,
sun4i_usb_phy0_reroute() clears OTGCTL_ROUTE_MUSB and routes PHY0 away from
MUSB to the EHCI and OHCI controllers.

Both ehci and ohci default to disabled in sun8i-v3s.dtsi and are never
enabled here, so neither probes and host mode cannot function.  Either
enable ehci and ohci (with any VBUS supply if present) or set dr_mode to
"peripheral" if host mode is not wired on this board.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205154002.1353=
7-1-roberhu001@163.com?part=3D2

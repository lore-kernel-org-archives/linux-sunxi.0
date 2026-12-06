Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526145;
	b=Zd8WVT9IRXmG2mreFxpJyQilcp2CpQe1p4Ra2Mbw3p0kaDlamGmtnhdtuCn6zOSLcZPB
	 pNqLFrso0NiG9V9wabYrcfi5HoxFGlgrQRjZRUR8TDFzxyjiOIANKDaKX0y/TCZz/w0xo
	 SAv4Ox6LZY1/H6XZ/h9F9iBWBMIkxLzmcOj+I8JpLoaKLsou/pA0qfmWejEGhZprSOrZT
	 o89bBBbxdVEY0cfqljx+xohmMtbtjcjVfcGn59ua9eO6kDZTk3CxkSzqzlb7L6jHdhX1o
	 8huwZASs9rovWWbG+mhViWVjD8cDMAeW0iQAM8HX2k02liw1bx35lKmLdSdIIRSsfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yxjfcpTuQ4+RP/yKAPGnfLgwR267jJjAqjxsPncixyg=;
	b=wT+9g7PCodJOAF7rIjXmp46t9GNnoJPxcx9vDgIsw030NhdRf5yf5F2IFA+CWeopXgMn
	 AMD+zwJUvQyCDgg08byP9tVpnmL3S+p+GG7nr1+3Wg+ZZ3fA6nZn9ArrGPHVyYlY5kHPY
	 tbLU+LkRWIA2aM22ZMbbn1toYw8H7ONzToJKML6/l2x2Ts8YrVVvICe3UMNJ1i79nVDaW
	 FVaEIjYi0L8hLroYs2ud8rW0qds0+J8gmFcwlDF11TN0br85jyj4IhKqChg+sgEmef39/
	 rjLnHTk70SYBfKpvuvpS1iRbc4mwVzmsN6DbO5BDNKnRTpqFzjPlC6be5M7wEiJXeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0YKuokX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BEF606A31F;
	Sun,  6 Dec 2026 03:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0YKuokX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EC61F0093B;
	Sun,  6 Dec 2026 03:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526145;
	bh=yxjfcpTuQ4+RP/yKAPGnfLgwR267jJjAqjxsPncixyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g0YKuokXkIkpTZz9DrdGUUT5gO86imnLmhDrrBtvj1l27adv2ADxnMwVm8Rd7Bvr4
	 lZ2kFTFAu2C9w5AeugMPpk2jPxW6j+Jc765LOMytvqNduNWbC14+dWqlppnUvnZ3JJ
	 d2f1cnRKLIRgszrEI3yxGHpDn9yYVWHSi63D1IVpqVCZ7Cgd/zuZwgzmw/eX74wiv8
	 z9vBcE/zdnyiwklTaWFm2Y4aENwePr0279uOwS/nlBiuJ9VVBlKpw/9InAz1utaX5J
	 9yA3qda+fPy+e4uqzRu5dVPVPZWUhta/yWhMXUsBZnbuhoAy6PPXaPmQaOEiGl29Yy
	 lid0CFRVqZt4A==
Message-ID: <sashiko-outbox-252100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm: dts: sunxi: Add AiLian MR-DHV3 board with
 SPI NAND
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zunyi Hu" <roberhu001@163.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206024927.8895-1-roberhu001@163.com>
References: <20261206024158.31959-1-roberhu001@163.com>
 <20261206024927.8895-1-roberhu001@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:02:24 +0000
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
- [Low] ARM: dts: allwinner: hardcoded fixed-partitions in spi0 flash
  node
- [Low] ARM: dts: allwinner: unsorted phandle overrides placing emac
  before ehci
- [Low] ARM: dts: allwinner: incomplete changelog, sunxi prefix, and
  filename
- [Low] dts: sunxi: missing pio bank vcc-p*-supply properties on MR-DHV3
--

commit c72f501f202897e5229d40cc82044368901878bc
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
> - USB audio (U11): C-Media CM108B hardwired to USB-DP/DN (mic + line-out)
>
> Enable UART0, MMC0, EMAC, USB host (ehci/ohci), and describe fixed MTD
> partitions for boot0, U-Boot, kernel and rootfs.
>
> Signed-off-by: Zunyi Hu <roberhu001@163.com>

[Severity: Low]
The commit message omits the green heartbeat GPIO LED (led-run on PG3)
that the DTS enables.

Current commits under arch/arm/boot/dts/allwinner/ also use the
"ARM: dts: allwinner:" subject prefix rather than "arm: dts: sunxi:".

In addition, sun8i-v3s-mr-dhv3.dts and its Makefile entry omit the
"ailian" vendor prefix used by sibling V3s boards (such as
sun8i-v3s-anbernic-rg-nano.dtb).  Fixing the filename before merge avoids
breaking bootloader or userspace references later.

> diff --git a/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts b/arch/arm=
/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
> new file mode 100644
> index 0000000000000..0b8c57f8cf94e
> --- /dev/null
> +++ b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
> @@ -0,0 +1,124 @@

[ ... ]

> +	reg_vcc3v3: regulator-3v3 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vcc3v3";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +	};
> +};

[Severity: Low]
Should this DTS also add a &pio node wiring vcc-pb-supply, vcc-pc-supply,
vcc-pf-supply, and vcc-pg-supply to &reg_vcc3v3?

uart0, spi0, mmc0, and led-run request pins on banks PB, PC, PF, and PG,
and sunxi_pmx_request() calls non-optional regulator_get() for each
vcc-p<bank>.  Without those supplies, _regulator_get_common() falls back
to the dummy regulator and logs four warnings on every boot.

> +
> +&emac {
> +	status =3D "okay";
> +};
> +
> +&ehci {
> +	status =3D "okay";
> +};

[Severity: Low]
&emac is listed before &ehci, while the rest of the top-level phandle
overrides are sorted alphabetically.  Should &ehci move ahead of &emac?

[ ... ]

> +&spi0 {
> +	status =3D "okay";
> +
> +	flash@0 {
> +		compatible =3D "spi-nand";
> +		reg =3D <0>;
> +		spi-max-frequency =3D <48000000>;
> +
> +		partitions {
> +			compatible =3D "fixed-partitions";
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +
> +			partition@0 {
> +				label =3D "boot0";
> +				reg =3D <0x0 0x200000>;
> +			};
> +
> +			partition@200000 {
> +				label =3D "uboot";
> +				reg =3D <0x200000 0x200000>;
> +			};
> +
> +			partition@400000 {
> +				label =3D "kernel";
> +				reg =3D <0x400000 0x800000>;
> +			};
> +
> +			partition@c00000 {
> +				label =3D "rootfs";
> +				reg =3D <0xc00000 0x7400000>;
> +			};
> +		};
> +	};
> +};

[Severity: Low]
Should this fixed-partitions layout be dropped from the board DTS?

Hardcoding an 8 MiB kernel partition constrains larger multiplatform
kernels or custom UBI/FIT layouts, and leaving boot0 writable risks
overwriting early boot firmware.

Unless an immutable factory bootloader requires these exact offsets
(which should be noted in the commit message, with firmware partitions
marked read-only), the layout can be supplied by the bootloader via
mtdparts or FDT fixup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206024158.3195=
9-1-roberhu001@163.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935553;
	b=gVQv4YUZo4MTL+nswJK4AVKpiFJOKr9dKXlFW1tqibsr5zKfkuqVtGonaWZy2ViXdNDW
	 utzTeEJ/QZcDNXRnMh5Z7FY9x5Uwabx2wuauSMpFcdb9inMBYE/8KY50mJ1WA1CWYIEel
	 I/CNdzWAdbb/yQZE0h/DyN3A156pIZDctpJBjATvEE2iot/oWzbLReMI3TR1oZy6F8GMN
	 BLZOvVNGD+2QM7n4LLzMXXpnad+wVUCBOazYtNcVwQIefBURj2gJQAXbN1RN6awNbqbqL
	 ef0zfIiUaZ16a5BKYp+Z61GA9rvMs749393IHXwVxL2DYpPb5LTJgkMO/KQFKqY3ktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935553;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=999kFLxXoq972yc7eiCZSMC9ee1GOH8gz0zbx7Pfk5E=;
	b=KIbDBb/5+nfU7mc2HVFthz4DwtCqXgSBZ6Y/g94gRp+cWE2sQ2tO1+kVVQQ3KZZPilHY
	 6AzjTfW0B64CbcQPiZFYy53Ag+Ni/OZJKfvs222Rd4etQYrvU3Xs7i+U5QDA7DirS3Lmt
	 BAjV7EP8O11/VEbPGIsMd++ZhPSXLB6bU/uVuaUuU6yvSgQXcbMgNKAYyzmk9MTN7CfDz
	 p4B0ue0AKJKgNgKSbfMti/pHl8dMmK3omPs2tO/Adb6jnmS2CYv4tEaU9mBoD4I1ICtxB
	 7dC76BfsmqR3jJeQGTx6inD1NDN6N+O3k40/q/qyFASWBlDk/PiOGxCaam3WzY9X7EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9FE606A68F
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 20:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9FE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id 912093700F71
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 20:45:49 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 58B3BB8AE24; Thu, 10 Dec 2026 20:45:48 +0000 (UTC)
X-Spam-Level: 
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id 5F68AB8ADFA;
	Thu, 10 Dec 2026 20:45:47 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:45:45 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Zunyi Hu <roberhu001@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm: dts: sunxi: Add AiLian MR-DHV3 board with
 SPI NAND
Message-ID: <axsPeRfTbwSKxIpp@shepard>
References: <20261205154002.13537-1-roberhu001@163.com>
 <20261205154002.13537-3-roberhu001@163.com>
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
	protocol="application/pgp-signature"; boundary="rzvy3K1mLSNo1Atn"
Content-Disposition: inline
In-Reply-To: <20261205154002.13537-3-roberhu001@163.com>

--rzvy3K1mLSNo1Atn
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat 05 Dec 26, 23:40, Zunyi Hu wrote:
> The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
> China. PCB silkscreen reads "MR-DHV3_V1.0".
>=20
> Hardware details from the board:
> - SoC (U1): Allwinner V3s (R4054BB 2741), 24 MHz (Y1), 32.768 kHz (X1)
> - SPI NAND (U6): Winbond 25N01GVZEIG (W25N01GV, 1 Gbit) on SPI0
> - Console (J12): RX0 / TX0 / GND (UART0)
>=20
> Enable UART0, MMC0, EMAC, USB OTG, and describe fixed MTD partitions
> for boot0, U-Boot, kernel and rootfs.

This looks reasonable, but you need to order the nodes alphabetically.

> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  arch/arm/boot/dts/allwinner/Makefile          |   1 +
>  .../boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts  | 110 ++++++++++++++++++
>  2 files changed, 111 insertions(+)
>  create mode 100644 arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
>=20
> diff --git a/arch/arm/boot/dts/allwinner/Makefile b/arch/arm/boot/dts/all=
winner/Makefile
> index 75b2b6a2f7a6..35582b0d8277 100644
> --- a/arch/arm/boot/dts/allwinner/Makefile
> +++ b/arch/arm/boot/dts/allwinner/Makefile
> @@ -273,6 +273,7 @@ dtb-$(CONFIG_MACH_SUN8I) +=3D \
>  	sun8i-v3s-anbernic-rg-nano.dtb \
>  	sun8i-v3s-licheepi-zero.dtb \
>  	sun8i-v3s-licheepi-zero-dock.dtb \
> +	sun8i-v3s-mr-dhv3.dtb \
>  	sun8i-v3s-netcube-kumquat.dtb \
>  	sun8i-v40-bananapi-m2-berry.dtb
>  sun8i-h2-plus-orangepi-zero-interface-board-dtbs +=3D \
> diff --git a/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts b/arch/arm=
/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
> new file mode 100644
> index 000000000000..94922f8f8308
> --- /dev/null
> +++ b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
> @@ -0,0 +1,110 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (C) 2026 Zunyi Hu <roberhu001@163.com>
> + *
> + * Device Tree for MR-DHV3 V1.0 (Allwinner V3s network phone).
> + * Onboard SPI NAND is Winbond W25N01G on SPI0 (PC0-PC3).
> + */
> +
> +/dts-v1/;
> +#include "sun8i-v3s.dtsi"
> +#include "sunxi-common-regulators.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/ {
> +	model =3D "AiLian MR-DHV3 V1.0";

You should drop the pcb revision from the model name.

> +	compatible =3D "ailian,mr-dhv3", "allwinner,sun8i-v3s";
> +
> +	aliases {
> +		serial0 =3D &uart0;
> +		ethernet0 =3D &emac;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};
> +
> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led-run {
> +			gpios =3D <&pio 6 3 GPIO_ACTIVE_HIGH>; /* PG3 */
> +			linux,default-trigger =3D "heartbeat";
> +			color =3D <LED_COLOR_ID_GREEN>;
> +			function =3D LED_FUNCTION_HEARTBEAT;
> +		};
> +	};
> +};
> +
> +&uart0 {
> +	pinctrl-0 =3D <&uart0_pb_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +};
> +
> +&mmc0 {
> +	broken-cd;
> +	bus-width =3D <4>;
> +	vmmc-supply =3D <&reg_vcc3v3>;
> +	status =3D "okay";
> +};
> +
> +&mmc1 {
> +	status =3D "disabled";
> +};
> +
> +/*
> + * W25N01G 1 Gbit SPI NAND on SPI0 (PC0-PC3). Standard 4-wire SPI only;
> + * the V3s SPI0 pinmux does not expose IO2/IO3 for quad mode.
> + */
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
> +
> +&emac {
> +	status =3D "okay";

There is a apparently a tendency that ethernet LEDs are wired active-low
on V3s designs using the internal EPHY. Can you check if this is your
case or not?

The associated property is: allwinner,leds-active-low;

Thanks!

All the best,

Paul

> +};
> +
> +&usb_otg {
> +	dr_mode =3D "otg";
> +	status =3D "okay";
> +};
> +
> +&usbphy {
> +	usb0_id_det-gpios =3D <&pio 5 6 GPIO_ACTIVE_HIGH>; /* PF6 */
> +	status =3D "okay";
> +};
> --=20
> 2.17.1
>=20
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--rzvy3K1mLSNo1Atn
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbD3kACgkQhP3B6o/u
lQzVDg/9FC9i/Ci0c7ztBVD13glKTdXgqLgLx4qkQR1li8FPwfW99ZAY8X0ssixX
VwOFzYOx5NEN1W62f6n791KPJ8bzsz4f9xhjYd1gxwh1CgDHEf1SCuO/odGFa8NO
ZABCL6E8LlTFPB1I8wfJ3Ky/azpBYcw/X15XTEbk1T7z7Mk3T5eW47IypG8wtoQ1
3307fVzOC31Ff0SFfEsAh496ZwHWJDSh68mBztAXqy9ncoZqKKHaBjPtYRluyOl/
EMo1Q/pEVpNaaUQ/UZTJfqDPXVUoX8Hdoz5iVTSMGG9xEDxa1UMrXh5rAp2wnzUg
0X76XwSxkDh4YMPfhoLxVlTGcLSCXuW9qeeMDcW3dMO6Y/WWSSDL3jf4bdxbwr0t
8iW2jdKH3tk+zLsJPq0eres8uJgR7BQu4xZhxIGgrzjwPuN5gF6xl9QG9CLK8A3U
L2kkfGhP145wIF6iB1y+DZx02Z6oNjSOUj422625XyI9SAbcrMuUB6g5Mk/P0WI0
+bcUyGMuaamd3hJQXYj1YpTJ30J6MWDGgV25I5KPiFD0sSxAo3/AkqK8OUbTE6k2
3/MwYiOgExS81oI7fAqRzlyiTXkjpgf2OImDZHKZ8a1bVUC0cYFv11ENclHHoujp
FKzqsPwFeQ7weMR52597Ya/tFPHc0gJg5hcGcc0Rx921Um0b2Jo=
=rogE
-----END PGP SIGNATURE-----

--rzvy3K1mLSNo1Atn--

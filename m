Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538757;
	b=zFxJmFGDmiaAGjEVuBlE+IYUoc6XAmcC0DFHiM8CvTxKzrXSWGunZc/6BbZskdc21Dib
	 AWillhAEm1QZ+w0SIAruzaw7V5SEsSD9yU+RT/yApOWR+KBX3/UwrebElQQEhSwMdg4XR
	 6gYDU0XJnVJ4/Ex75PkSrz8WMfiYYX2yzez8pqM1OGLraqgLXIaBsrUBxK+vYUc1jUP80
	 /qlVt2cA1TZPS1QA19wS/LagovwVd4HPutZ3QLIQps2IUfpuHjRxVZCc4IT63Jpovz0XA
	 oDfEuj2SWET7zYHt4+CqO3n3UQMuh6kF3ucgrOEmJTed0W5BFuoI79NflqWf6STDUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s5rcmj9buJ5hBD3oxiBGDh+Yd/XxSGTlfEWGFELrhI0=;
	b=nRdzPloy39W9TNyWc2KnGZ4i3AhRf+8MVjZl2fxR24sguogi1KR6vJhNPxm4wkUwRULd
	 8Yyj3Gh9GYZFPCGiGpGyetzXd2zbYAflJSgnTBMzClaEsOCHPeYpABABlxPmIcXDXwTuP
	 9BXKObkDmfxYNULzQSobaVAO/9vVnm1MlLfBXftbxeKDnPUzs9GnaCL1dpQi8CKkTmHEx
	 qMp+vkyWKS3K1QA/SDul51dioKdE6v3nW0u0g8XRcv+6T2zaNuyrwJ/6zd2grHOUpUoS/
	 o+ZBGJnRRceJIYOvRK3OfJayk6QOH8ntG3yXT1PKdOZpSFZ1949VQK0YOuSq9a9muqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuBO8kz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0693606A33C;
	Thu, 17 Dec 2026 20:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuBO8kz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03D971F000D9;
	Thu, 17 Dec 2026 20:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538757;
	bh=s5rcmj9buJ5hBD3oxiBGDh+Yd/XxSGTlfEWGFELrhI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UuBO8kz+7/sexoSqCa/tmEzA7+Va4SnZkqckxB7e7UCG0+Qnx1nhZTmKp0074+lJ/
	 lTirrbjP6xOrwYqz8JqvAhtf+pQwCVToFFfRllKDfbm7KzgOcRDoRtwJrsIzE/aHH1
	 VOjzs0KxOnqab5iU4wQQa8d8iz/tE1vMR5aSq4IGCvYejrAH3qAIZp1eFJgp7nHQ8E
	 0UuS196f941GMgePoBRkDohlBMzN1vZSnVfvJWv3tmuuhJ+ThRX+ePmjW4R0uvGLP3
	 tJqeiE1owyzPlkgx4R1Row7cp0qNk6nm74cpfkLLZbXtt+H0TjsW+wLeHE50KdAgnk
	 h7Dljf9l3um1Q==
Message-ID: <sashiko-outbox-276156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:19:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: allwinner: deprecated #address-cells/#size-cells in
  flash@0
--

commit 9bbc657612d5309e4e2f3c94047ddfa6122f4817
Author: Jerome Brunet <jbrunet@baylibre.com>

arm64: dts: allwinner: cubie a7a: add SPI-NOR support

This commit enables spi0 and describes the connected SPI-NOR flash on the
Radxa Cubie A7A board.

> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> index d3f2709d6de23..4584146f313ed 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> @@ -372,6 +372,21 @@ &rtc {
>  	clock-names =3D "bus", "hosc", "ahb", "ext-osc32k";
>  };
> =20
> +&spi0 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&spi0_pins>, <&spi0_cs0_pins>;
> +	status =3D "okay";
> +
> +	flash@0 {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		compatible =3D "jedec,spi-nor";
> +		reg =3D <0>;
> +		spi-max-frequency =3D <40000000>;
> +		vcc-supply =3D <&reg_cldo5>;
> +	};

[Severity: Low]
Can #address-cells and #size-cells be dropped from flash@0?

Documentation/devicetree/bindings/mtd/mtd.yaml (referenced by
jedec,spi-nor.yaml) marks both properties as deprecated on MTD flash
nodes, and flash@0 defines no child nodes anyway.  Keeping them triggers
warnings under dtc/dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-a733-dma-s=
pi-v1-0-6c4db198b44e@baylibre.com?part=3D3

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928039;
	b=M4O6vb2zwnIhkQ0hQbLm2X/tNoPoMd2bQne1hMsHIZ6IOG2+OS+UQ2tLH7GBmWVuc2Iz
	 LpLmbqDL7GhN7ly8JYfSW3aSbBJYeTmmkr4XxgogFRzALOMmq2Pc218tofLlliK7Wz6rh
	 5RBF0VFg/61xTuyqah/xuXvHZEF5+Hq4HlerxLiDtqf2ON0WkrPoVUVnk1ZHuY4aw0yyU
	 uWIFnH2WB+Y+NqCAQErDVMcWUnnolSfWvLPwy12k/3/Gmhxj1WK1zlY15RB5aQ3i0UHR+
	 NuQQ3zSoUquBafrgsG7yaOslAW73MVs2wK1uF6civhyJUXiHKWxWEiKIhUPG6fwTMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=83b8iSZcp2nGxjGhe+tXFu0+X8RtZcoV3KyNQbQg5eo=;
	b=IWADxRJKj1TveFxqyZqjpfnefJ0BI6BIoZh9vd+Lk9FwxwVTPPYae/iLY5QhPEC7wEVg
	 b5XomNykjvWx3S51ZCqdm8AqbAWquo0elX4RwqEYH4Y/3SqFLXDni0tK71bQ4OY+Y9dNY
	 GL+n2djYEgrFWysYUYl9oChR4ofbMVk8JDVourxESxO1DZT/UKQ3aMKXTZC+Zz7ZvTOQ6
	 T9H5a6BFCWp+epuAWPbBf/I17hzx7wou2r6gZoOUza3+9z0qB1MgnJwlBtLnusisO+oxt
	 8X9OTNTTIHjIKNu7iAPEKPt2hw5HQiC8iGfhxBM2ef8yDjUEhyRUSeTBWnVSHr2hTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luW9ppJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA6C606A31D;
	Thu, 10 Dec 2026 18:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luW9ppJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB851F0092B;
	Thu, 10 Dec 2026 18:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928038;
	bh=83b8iSZcp2nGxjGhe+tXFu0+X8RtZcoV3KyNQbQg5eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=luW9ppJKR1LzcuBj3w+H6r01Sl0yN7fk38HWBcrvcEabeWCOrs+PGGQVVlipYFyTX
	 95u3kR6TNGFPbkw4UuKIUorhoU1x4a/PiayBdfVfz5wI63eOHVTtuGG3hu/JUD+fqY
	 M8Hn0cEQzkinQ0fcj0bwVMEt2Shm92BWpbajcPKg7R9QLoK6FGu1grnNIGiEGabJE0
	 JjybK/ASzzzu6jO10PpVLWrm3f0VVq44B5Z1DC4RR75PDYSNWs36cqL09kPGF9btx5
	 cvzPFHJtCuYQ2rPVZzTS+uhMhkOX0SAjH6tYyuv3afA0WKP6QturXjNznAVJwE9UzT
	 zCppfNLH5ww7Q==
Message-ID: <sashiko-outbox-261868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v5 3/3] arm64: dts: allwinner: a523: drop the PA
 GPIO interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210182619.377618-4-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
 <20261210182619.377618-4-pmazzini@gmail.com>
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
Date: Thu, 10 Dec 2026 18:40:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: allwinner: a523: Fixes tag risks breaking stable
  and bisect
--

commit 98405192a18b1cedf0e2828079cc40d64833ffa0
Author: Pablo Mazzini <pmazzini@gmail.com>

arm64: dts: allwinner: a523: drop the PA GPIO interrupt

This commit removes the PA GPIO interrupt (GIC_SPI 67) from the A523
pinctrl node so the interrupts property lists only the 10 implemented IRQ
banks.

> Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO inter=
rupt")

[ ... ]

> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/=
boot/dts/allwinner/sun55i-a523.dtsi
> index 85ef492ffeae7..fc4d714a96eaa 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
>  		pio: pinctrl@2000000 {
>  			compatible =3D "allwinner,sun55i-a523-pinctrl";
>  			reg =3D <0x2000000 0x800>;
> -			interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> -				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> +			interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
>  				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
>  				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
>  				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,

[Severity: Medium]
Can carrying Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing
GPIO interrupt") on this standalone DTS change break stable trees?

This revert applies cleanly on its own to Linux 7.2.y and 7.3.y, while its
required driver change in commit "pinctrl: sunxi: dt: number the IRQ banks
from the first one that has IRQs" also touches v7.4-only A733 code
(pinctrl-sun60i-a733.c and SUNXI_PINCTRL_NCAT3_REG_LAYOUT) and will not.

Without the A523 driver fix, GPIO IRQ banks PB through PJ shift off by one,
breaking SD card detect (PF6) and leaving level-triggered chained GPIO IRQs
unacknowledged in sunxi_pinctrl_irq_handler() in an interrupt storm.

Also, git bisect landing on commit "pinctrl: sunxi: dt: number the IRQ
banks from the first one that has IRQs" or commit "dt-bindings: pinctrl:
sun55i-a523: one interrupt per implemented bank" leaves the driver
expecting 10 interrupts while sun55i-a523.dtsi still lists 11.

Splitting the A523 driver fix from the A733 changes (or dropping the Fixes
tag) would avoid the stable backport hazard, and handling both 10- and
11-interrupt DTBs in the driver would preserve bisection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210182619.3776=
18-1-pmazzini@gmail.com?part=3D3

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917473;
	b=xKDBsJnECki6wl6E3JqmeyuF1RarOvF2xYSasrilQlKOifBS4nL3/3+KUH9kpyd47bTb
	 RZbGVLVelzjgj/Ew2F8RX6P8vr9QrTynBN2B9+lWEUa1sCd0W6EHT0l2wVVincWzR77nA
	 9gxAMv82TcmUh1PIMrcPdtRto+hXZxLQMV2hxMYgqnyNef+V4+pPVoOKBfl9DOF1C2D4D
	 yUHSJtC5bRBrV9ax1k230jA0Ikad920bw5X3r4ZRitWkBRagfVBX/RGelfU0iCDDZJCmb
	 LUU3Vw2Yhd3zoc1aZ04NQc6EpiXH9gbTCTW9IApVN+gIQAL4KOCl11U5c4iiTOI0dMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nacs7ZZQKaws9Yf+YPSOTOlaqKy5Z0sD2PMKo6L8gzc=;
	b=Jw6caKyG6JSkfOE6qHDrm/kl9cwgbuVLhxB6JAQWxb97Dmif3ZtkSjIfzcccxz6BH3jj
	 JG6DO9OQQ1izGpRCRZOOd8Muotu6pBOdif39Kmoo9IKv13l455k3aQv+i1zNKxl4vbiho
	 kkZfeWuZ+yIYtV1y3pF2J98Vs6rvc/8Qd1kQxbDNMzBKHoPFXlgo2sV5A2K0i1cwTYlib
	 cAeI8NycNdBCACDKDKSqwYZjucXXQctEHYhbv2zy/2JKgaCNpTNJCxtQZgLiAeutkxHXz
	 xUUc2Ou9TQluTFS3PKHLjGIzdEwP4T5d1WgFE6wgVupT6h9AqyACuCK98Cmu/qDwGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTzebf5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2639F606A31A;
	Thu, 10 Dec 2026 15:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTzebf5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D1F1F00A06;
	Thu, 10 Dec 2026 15:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917473;
	bh=Nacs7ZZQKaws9Yf+YPSOTOlaqKy5Z0sD2PMKo6L8gzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LTzebf5rgNlLo4rVLKjfBXMjxEfjrcA9EMfhKATpuOABzA4QDIQwMjGBUQykyhan8
	 FEWQQ3k9BYajAuJSXQpvllK5N1BeX+RiksiBeV9xtx82JJy707QuDJ/d1GWG21afwI
	 E7yCkEkaNQ8dCnZhIR+HyYwTPexrpykEP/lSGWME7M9zC0EhraAw6Valf6+9/U2ECj
	 5cLybXIxeGxxB7on8LYlgbLvYd3GXjq87xCWhLlaaoAlYe4ItUf7Ts6nHvt7bMcMNJ
	 RsiB64hIpICF/Rs4rWitw2MU+oarTTpGVlpAEJSuABuJF6xLHzYxAnwx2ABdjv2/80
	 b5XhPQ+JL/ZuA==
Message-ID: <sashiko-outbox-261491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO
 interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210152926.355111-4-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
 <20261210152926.355111-4-pmazzini@gmail.com>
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
Date: Thu, 10 Dec 2026 15:44:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: allwinner: a523: DT ABI break shifts GPIO IRQs off
  by one
- [Medium] arm64: dts: allwinner: a523: Fixes tag risks breaking stable
  and bisect
--

commit e0d75a67b7d424531cf80e6eea2118e1e19fe1e7
Author: Pablo Mazzini <pmazzini@gmail.com>

arm64: dts: allwinner: a523: drop the PA GPIO interrupt

This commit removes the GIC_SPI 67 interrupt entry from the pio pinctrl
node in the Allwinner A523 devicetree, leaving 10 interrupts for the
implemented GPIO IRQ banks.

> Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO inter=
rupt")

[Severity: Medium]
Could this Fixes: tag cause stable trees to silently regress A523 GPIO
interrupts?

This two-line revert applies cleanly on its own to v7.2.y and v7.3.y
stable trees carrying 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add
missing GPIO interrupt").

However, it depends in lockstep on commit "pinctrl: sunxi: dt: number
the IRQ banks from the first one that has IRQs".  That patch also
modifies pinctrl-sun60i-a733.c and SUNXI_PINCTRL_NCAT3_REG_LAYOUT, which
do not exist before v7.4, so it fails to apply cleanly to stable.

If stable picks up this DTS revert alone, A523 GPIO interrupts shift off
by one and trigger level-triggered interrupt storms.  The same lockstep
dependency also breaks git bisect between the driver and DTS patches, or
out-of-order pinctrl and sunxi DT merges.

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

[Severity: High]
Does dropping GIC_SPI 67 break DT ABI compatibility with existing Linux
7.2 and 7.3 DTBs and kernels?

Commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO
interrupt") shipped 11 interrupts under allwinner,sun55i-a523-pinctrl.
sunxi_pinctrl_init_with_flags() reads platform_get_irq(pdev, i) for 0..9
without checking platform_irq_count(pdev).

Booting a new kernel with an 11-interrupt DTB shifts PB..PJ off by one,
drops PK, and misaligns input-debounce in sunxi_pinctrl_setup_debounce().

When PF6 (MMC0 card detect) asserts GIC_SPI 77,
sunxi_pinctrl_irq_handler() reads PG's status register instead of PF's,
leaving the level-triggered SPI in an interrupt storm.  Booting a 7.2 or
7.3 kernel with this 10-interrupt DTB shifts banks the other way.

Could the driver check platform_irq_count(pdev) for
allwinner,sun55i-a523-pinctrl (as sun50i_h5_pinctrl_probe() does in
drivers/pinctrl/sunxi/pinctrl-sun50i-h5.c) and offset the interrupt and
input-debounce lookups by one when 11 entries are present?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152926.3551=
11-1-pmazzini@gmail.com?part=3D3

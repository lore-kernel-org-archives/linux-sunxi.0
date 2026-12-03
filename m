Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317929;
	b=du80DeOZIifAqeyufv8S8Rt2vrWCd0KCXW5fYI+tIv/73ngHpr03CUDbS1BgkQYZY2z6
	 GZoMwkrXhXrVCgoXUbP9VVqMZ9jXvNaCH8kINwT0uLLHr9paabB/rZdevtdikRGv2WSye
	 ZryljHaPuqPDCi2lTH0kXAw6CD6a20+nawXGdnIvPuFwmf4LMEoY38q7Tgk+rClNQw8L0
	 Doe2tQrlv52r4m38TgIYP8187p78W3xn9Q3LRDMtyNoilw7fksjGRzUlZdOrhLZKPLp1q
	 POgIEKrX/3ipKTwWeVa/qquE6yGB0zlXXgmKa93GBzFWDF/hbc0DZKjgA4HMTss48fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zhtuo73hBTtdrameMTLMaBRmcYKL9QrJEi0W1DFfF+k=;
	b=qxqHhnhuo1rOwPAeVbybTLL9I8ZxuEuykN+WLHU6gzgcPCE6DrDLgGKKTffLFFBqsDE1
	 vl53iHoJ3804u7L535QLJmI9DBS5y0uIrnffu3KTQ6aXZRL4R30PqcfOIrqoZ4vgPe4KM
	 XIedmQy427eFCeMBIcERrdPE4/qLlu6lWQbTUJOlufgAXGbsGuIU5I7m3h+2HiMVGsNsb
	 EbQduUQWy8R4gQZzT6130Pa4TSsV0oU0KA9gvWHofsblnywRbPACfsQXF4tgxBDnvGjWW
	 zqnnHKIfRQxk6dQb57UL+G4ZMHhTOH4uxXLPXMNRnRe+i0OyV7oWBlSqWtXbaEqWIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkRNFnlo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB212606A680;
	Thu,  3 Dec 2026 17:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkRNFnlo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3561F0092C;
	Thu,  3 Dec 2026 17:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317929;
	bh=zhtuo73hBTtdrameMTLMaBRmcYKL9QrJEi0W1DFfF+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RkRNFnlo32d2EZqTPa0bJ4W5fm1JJmD16t8n1qjCGGE2jL9TAXaZCG+4VeCywXaLI
	 /uc/MBi/68+dO3xQG1aaUNp39/yF0/4oTKAmluESKR7jK22FQIlbN7S9dey7xj8CEs
	 93my740MpeaLbWTA9w0aDhBZbNXtGmznCrKEha+ijPE32o/p13KkMgFE598RqJkAvi
	 kdnbUox74GnNbp5KvDM7VEgBnzjqCg4hNGguQFXjB0pSpkIYbMFCpkKYa37rj3wooI
	 WQT3wU+PUD5ms3Ngw7Lr8LedWOJwFe+T58B7oLmlh2BQJuavHznTPGCCPYKpl3Il5r
	 +AfVgXRNdieWg==
Message-ID: <sashiko-outbox-248244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/5] arm64: dts: allwinner: add A733 SoC description
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enzo Adriano" <enzo.adriano.code@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-2@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
 <20261203-a733-cubie-a7s-dt-v7-2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 17:12:08 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: allwinner: missing Port A interrupt in A733 pio
  node
- [Low] arm64: dts: allwinner: undocumented allwinner,sun60i-a733-uart
  compatible
--

commit a6cf968129b840c012594c8362ce55be24457ecb
Author: Enzo Adriano <enzo.adriano.code@gmail.com>

arm64: dts: allwinner: add A733 SoC description

This commit adds the base Devicetree include file for the Allwinner A733
SoC, describing its CPUs, PSCI, timers, GIC, RTC, clock/reset and pin
controllers, UARTs, I2C controllers, and MMC controllers.

Link: https://gist.githubusercontent.com/apritzel/60fd7379b9560a15b8b352986=
b69d39f/raw/efd9cdf8f26ba5b0c7e138f093af44a1cf322469/sun60i-a733.dts
Link: https://lore.kernel.org/r/20261126172253.1097838-2-andre.przywara@arm=
.com

> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> new file mode 100644
> index 0000000000000..63f5322cce883
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi

[ ... ]

> +		pio: pinctrl@2000000 {
> +			compatible =3D "allwinner,sun60i-a733-pinctrl";
> +			reg =3D <0x02000000 0x800>;
> +			interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 81 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 87 IRQ_TYPE_LEVEL_HIGH 0>;

[Severity: High]
Is pio missing the Port A interrupt entry at index 0?

Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
requires 11 interrupts for allwinner,sun60i-a733-pinctrl, so listing only
10 interrupts (GIC_SPI 69 through 87) fails dtbs_check.

In pinctrl-sunxi, prepare_function_table() assigns irqbank 1..10 to Ports
B..K and sunxi_irq_base_reg() maps bank 0 to Port A.  Because
sunxi_pinctrl_init_with_flags() indexes pctl->irq[] from 0, omitting the
Port A slot shifts every main-domain GPIO bank interrupt off by one.

When a GPIO interrupt fires (such as microSD card-detect on PF6),
sunxi_pinctrl_irq_handler() reads the preceding bank's status register and
dispatches the wrong hwirq, leaving the level-triggered GIC SPI unhandled.

[ ... ]

> +		uart0: serial@2500000 {
> +			compatible =3D "allwinner,sun60i-a733-uart",
> +				     "snps,dw-apb-uart";

[Severity: Low]
As reported by Chen-Yu Tsai on v5 [1], is allwinner,sun60i-a733-uart
documented in Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yam=
l?

That schema does not include allwinner,sun60i-a733-uart, so dtbs_check fails
on all nine UART nodes (uart0..uart6, r_uart0, r_uart1).  Either document
the compatible in the binding or use bare snps,dw-apb-uart like other
Allwinner arm64 DTSIs.

[1] https://lore.kernel.org/r/CAGb2v64c5oirvfq7R3a1CWQCydfOOipcRD7dhSFAb=3D=
zczRdTHw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-a733-cubie=
-a7s-dt-v7-0@gmail.com?part=3D2

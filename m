Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583394;
	b=Q2pBv1jqA8AQSUcgbO+Vi0KHa6SUNpRtsqemYeMnCC8Pzdo9F2H4CsSWUn+hxPQSvDhS
	 4a2qXdoNWjbISV0Oc6YCmgISNV/wzV7vkhIEaM90rRUQC5yrRFRCEEpTASRmjImeHP9Jv
	 +Rybb0OyZeOOY+Qu5jqLza89MBmxDUL3P1S7kHYdFx6E3sqiD37qvU38QPBZ2Npi2uZXS
	 +muAoac9qYTmK7eXy/AvQ11semSOkXDluwUICx8p2TnV6F2XxqjlgjagF9H+3boT/cTLh
	 vnOekTCiGoPG/CeB0+4orVf5P1ar8bsgFjAuycoGJXYgcMnPThMwmgCWbdyGGYajFdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ql3ebMQj9FvXbBtqmJ/2ORQH9lwIz4Hmc8ktOKh/dc8=;
	b=KOkrHvEk4KP+56Vee2ZXbsbtBejXHME9YMs4DJ3oUgeGHAUOri1heYxL6kG1sIsk5Ozq
	 zAOrI6pms8iyvcBg3SfBZ6c+Flu0neLAPwNAMi2nuMPuGyIqbKalTpgdm8igkvHjll5kQ
	 y9Q9hGkMAaPYfqSMkPsm349jkTNtLa8zdC+f9LhiuexrT99ZgGbGZyHgv/m54JmTMsby/
	 ten0U99+znQNlT+ymq6WbC1Ci8zssPETtAvW6BJuIGNjv3gOuQoFcsiqJgB/oHw3TDzTn
	 bOGFO5CvJ7i5kaWaWJov8fZMQB3LQVNS8NeIePi9+JJQAqbJXL/5nJBF6pE0NqmdlFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMNQfUuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC80F606A32D;
	Fri, 18 Dec 2026 08:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMNQfUuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E3D1F000DA;
	Fri, 18 Dec 2026 08:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583394;
	bh=ql3ebMQj9FvXbBtqmJ/2ORQH9lwIz4Hmc8ktOKh/dc8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QMNQfUuMaZ8faIXXRYNM1b0kHxMLMWgr4YeN5z6ZjV5MKlzTHqsvPkpEieetlibgq
	 Ip8TGL5rnFM7XLCFXaaYZuWD7OLd5SdcIUOOo/dlYvv98IJ3DhTl/yQ/qQG2S7K8Ry
	 FQ5vnSYmZX+YiLU90ecxzSZppDqeDsdJ3ySYM2IcgWn51NQuYveWdz4U+nUQ/aqdMj
	 3M3E2wdDS5YZmYMKOirezuhHS3ODTUfSVgKh8GkkgN9lUEJJTogijpSIPhr/hN6A+0
	 /9uYIZqPdHixblbWs6o8v0l0nPpu3Jpl03gxgAz5KXJ6qmRvYRIjFg6bAGWoThkZqs
	 7zlWwlNZBwu/A==
Message-ID: <sashiko-outbox-277018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
References: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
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
Date: Fri, 18 Dec 2026 08:43:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] riscv: dts: allwinner: enabling UART DMA drops RX via
  sun6i_dma_tx_status()
- [Medium] riscv: dts: allwinner: 256B UART FIFO triggers UB in
  find_burst_size()
--

commit 7833b622c8d31a03199ac52b79f762236ce7c4de
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

riscv: dts: allwinner: d1s-t113: Add UART compatible

This commit adds the "allwinner,sun20i-d1-uart" compatible string to the
six UART nodes in sunxi-d1s-t113.dtsi so 8250_dw detects their FIFO
depths (64 bytes on UART0 and 256 bytes on UART1 through UART5).

> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>  		};
> =20
>  		uart0: serial@2500000 {
> -			compatible =3D "snps,dw-apb-uart";
> +			compatible =3D "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
>  			reg =3D <0x2500000 0x400>;
>  			reg-io-width =3D <4>;
>  			reg-shift =3D <2>;

[Severity: High]
Does enabling FIFO depth detection here cause silent RX data loss on
non-console UARTs by activating sun6i-dma?

Previously, p->fifosize stayed 0 on D1/D1s/T113s, so dw8250_probe() left
up->dma NULL and UARTs ran in PIO mode.  Once 8250_dw populates
p->fifosize, dw8250_probe() hooks up DMA using the existing dmas
properties on uart0 through uart5.

When a non-console UART receives fewer than PAGE_SIZE bytes,
serial8250_rx_dma_flush() calls dmaengine_pause(), __dma_rx_complete(),
and dmaengine_terminate_async().  sun6i_dma_pause() does not record a
paused state, so sun6i_dma_tx_status() returns DMA_IN_PROGRESS:

drivers/tty/serial/8250/8250_dma.c:__dma_rx_complete() {
	...
	dma_status =3D dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
	if (dma_status =3D=3D DMA_IN_PROGRESS)
		return;
	...
}

__dma_rx_complete() returns early without pushing dma->rx_buf to the TTY
layer or clearing dma->rx_running, so dmaengine_terminate_async()
discards the buffered RX bytes and leaves dma->rx_running stuck at 1
until close/reopen, breaking users such as Bluetooth HCI on uart1.

Should sun6i-dma be fixed to report DMA_PAUSED before enabling UART DMA
here?

> @@ -334,7 +334,7 @@ uart0: serial@2500000 {
>  		};
> =20
>  		uart1: serial@2500400 {
> -			compatible =3D "snps,dw-apb-uart";
> +			compatible =3D "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
>  			reg =3D <0x2500400 0x400>;
>  			reg-io-width =3D <4>;
>  			reg-shift =3D <2>;

[Severity: Medium]
Can the 256-byte FIFO on uart1 through uart5 trigger shift-out-of-bounds
undefined behavior in sun6i-dma's find_burst_size()?

With p->fifosize set to 256, dw8250_probe() sets src_maxburst and
dst_maxburst to p->fifosize / 4 (64).  On every RX and TX DMA transfer
preparation, sun6i_dma_prep_slave_sg() -> set_config() passes 64 to
find_burst_size():

drivers/dma/sun6i-dma.c:find_burst_size() {
	...
	if (BIT(maxburst) & burst_lengths)
		return maxburst;

	/* Hardware only does power-of-two bursts. */
	for (u32 burst =3D rounddown_pow_of_two(maxburst); burst > 0; burst /=3D 2)
		if (BIT(burst) & burst_lengths)
			return burst;
	...
}

Evaluating BIT(64) is out-of-bounds undefined behavior on both 64-bit
RISC-V D1/D1s and 32-bit ARM T113s (and BIT(32) on the next iteration is
also out of bounds on 32-bit ARM), triggering UBSAN splats on every
transfer preparation.

Should find_burst_size() clamp maxburst to
BITS_PER_TYPE(burst_lengths) - 1 before shifting?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218083213.1748=
415-1-angelo.compagnucci@gmail.com?part=3D1

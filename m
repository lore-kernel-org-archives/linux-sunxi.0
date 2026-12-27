Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392595;
	b=n/n/ic8GySLft0M5MLc1REvLk8nuDpY+E4lN1vVmjUtWxWkHSItcbBCHNsON2QcJhKgs
	 fce645ybn3/T08Ck2b6aKpEh5h0G3KfajlfMx+e7L7KG5jBNFNdAjcvTlnt4FSUCTCqY1
	 HmGa3lHD3orKuur4uKbYIARJnvyrYGxvuY9f3FFtfaXI45Nbsh4/S6Pps/EXhaIS47Eab
	 fGfLXDWisgoEwckPeVJXrSSCY5oR3u793gSjjxkM+r953UwSx1B6ijDZAiV5y5YKqsLwf
	 4vgirE/EY3AtcLF1J/GpbwA6rGzgjvFFL8LMfDPLRW41Yep7Yvh5WAZNPeXV7ogdJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392595;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HsgXeEnoUTerIQ2MM8SrRbU5yskUjRtb0422D3y4wzI=;
	b=Ey5cp4J0jOoMWaKa/7hSYicK+4twnXhxul+IveL8fI4l6XFISBkn5R0Emk34NyZaDmqE
	 curbORu8QrbT94GoS+xnj5cutgr1zFGULGotUOstsBzoUV3BznxmUQUm0XciO5aGKvsJJ
	 449fz8jDp7FgmSG4+Z2qB21UalhRwdDq8FN7XZRvKQSf2koxdIt+39QeodUkurDUEyhhu
	 9nNDNvzWgWKd3GgWCxU7TS3YIHziIDw9gRdbAQ75IMYJS9E3gzzsBZZJtPL8wW9a8vd+y
	 E8GvdjcUtvr957zZaT+AJg1KiVLyvtJY17APsM42s3PU6A9lXpGubGZJMSghL0fypAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7GSgq5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1179B606A32C;
	Sun, 27 Dec 2026 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7GSgq5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18041F000D9;
	Sun, 27 Dec 2026 17:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798392594;
	bh=HsgXeEnoUTerIQ2MM8SrRbU5yskUjRtb0422D3y4wzI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C7GSgq5dEHgb2Zp+UbwkfIzOxz9+r37eYdr7Pp0f1jh0NRW/xE2PWPpmRozbYfybq
	 1mn0haNXuoNyxAwnUHukBSRJWI+GfFqP0zThZSNqECBCIY+g08wgpJF1EqmiCjFyJU
	 dXkoBADJs97aEybSiSz+bbckbb0hGCbWwEfM+WgCCBrQ6GHBpXsioP/eY9zKc86qhc
	 tW+pyR7XcE1nmEsdbDuFH7nguK/lzq0skvjHA3mMA63DcpVC8b7orKU09n2+9CuBq/
	 xG65UXN14md1Q4mrZj2Q3gwtwhWDIOHaSkFINmt0pfpQzcuy3ibfyCw+eyh1sLLvvs
	 yAwoBaN7S8RDA==
Subject: Re: [PATCH net v2 3/4] net: stmmac: dwmac-sun8i: Fix DMA RX/TX
 threshold comparisons
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de
Date: Sun, 27 Dec 2026 17:29:53 +0000
Message-ID: <179839259326.179043.10056790647081914772@kernel.org>
In-Reply-To: <20261223170835.89622-4-wens@kernel.org>
References: <20261223170835.89622-4-wens@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message cites a TX failure path that cannot occur on
  dwmac-sun8i.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a TX FIFO
  underflow on dwmac-sun8i never raises the programmed EMAC_TX_TH…

--

net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons

This commit changes the RX and TX DMA threshold comparisons in dwmac-sun8i
from strict less-than to less-than-or-equal, with a final else branch for the
maximum threshold. Exact boundary values are no longer shifted up by one step,
and values at or above the maximum no longer wrap to the 0 encoding. With
snps,force_thresh_dma_mode and the default tc = 64, TX now programs 64 bytes
instead of 128 and RX programs 64 bytes instead of 96.

> and leave values at or above the maximum threshold (128 RX / 256 TX)
> programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
> stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

[Severity: Low]
This isn't a problem in the code, but can stmmac_bump_dma_threshold() ever be
reached on dwmac-sun8i?

Its callers in stmmac_main.c only call it when the status contains
tx_hard_error_bump_tc or tx_err_bump_tc:

stmmac_dma_interrupt() and stmmac_msi_intr_tx()
    require tx_hard_error_bump_tc

stmmac_tx_clean()
    requires tx_err_bump_tc

The sun8i interrupt handler reports an underflow as plain tx_hard_error:

drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c:sun8i_dwmac_dma_interrupt()
	if (v & EMAC_TX_UNDERFLOW_INT) {
		ret |= tx_hard_error;
		x->tx_undeflow_irq++;
	}

The normal descriptor ops used by sun8i return plain tx_err from
ndesc_get_tx_status() in norm_desc.c, so stmmac_tx_clean() doesn't request a
bump either.

The TX wraparound itself looks real, but it seems to need the driver to probe
with module parameter tc >= 256 and snps,force_thresh_dma_mode set.

Could the commit message name that trigger instead? As written, it also
implies that sun8i raises the threshold automatically after a TX underflow.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 90d0b3822cbd0..5936b6af44828 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -589,13 +589,13 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
>  	} else {
>  		v &= ~EMAC_TX_MD;
>  		v &= ~EMAC_TX_TH_MASK;
> -		if (mode < 64)
> +		if (mode <= 64)
>  			v |= EMAC_TX_TH_64;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
sun8i recover from a TX FIFO underflow by raising EMAC_TX_TH?

As noted above, sun8i_dwmac_dma_interrupt() in dwmac-sun8i.c and
ndesc_get_tx_status() in norm_desc.c never return the bump_tc flags. The
threshold programmed from tc at probe then stays in place however often the
FIFO underflows.

The existing tx_hard_error recovery also looks mostly ineffective here.
sun8i_dwmac_dma_init() doesn't enable the underflow interrupt:

	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);

An underflow is then normally noticed only alongside an RX or TX completion,
when handle_rx or handle_tx is also set in the status. In that case the
equality test in stmmac_dma_interrupt() fails and stmmac_tx_err() is skipped:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_dma_interrupt()
		} else if (unlikely(status[chan] == tx_hard_error)) {
			stmmac_tx_err(priv, chan);
		}

This patch increases the exposure. With snps,force_thresh_dma_mode and the
default tc = 64, the comparison above now selects 64 bytes where the old code
selected 128. There is no automatic step-up if 64 bytes is too low for the
memory latency of a given board.

The later commit "net: stmmac: Resume TX DMA after underflow in
stmmac_bump_dma_threshold()" in this series only changes stmmac.h and
stmmac_main.c, so its resume logic doesn't appear to be reached on sun8i.

Should sun8i_dwmac_dma_interrupt() return tx_hard_error_bump_tc for
EMAC_TX_UNDERFLOW_INT, as dwmac_dma_interrupt() does for DMA_STATUS_UNF, and
should the underflow interrupt be enabled as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223170835.89622-1-wens%40kernel.org

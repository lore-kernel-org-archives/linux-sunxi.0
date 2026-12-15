Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356354;
	b=wdBawETB+ZeZDyMxschrQhcOdav4n84Ym6JwSQ/LmAQv3BQhcoNM57G7yCt0jXkuZd2n
	 pBZVAgWeWGu5B6lZWOpeQ+PVpbleYSuFrzu7H9plT2WnB41HTrQxQO+Xv/DeE5IoSq4Mi
	 sVre+xM/x20EkLlfXCrrpOAlUOvw0f4Fakqwfl7HKetMryc2SUpEHB/5MCOSU1KKslBVV
	 HRPnrNAzmgolCMhqoo3vEHdPrIscmTxUHOWapWdcX/3joj4tZJaQdAqbmYs1JMY1WEohg
	 y9ULYDFdR0H6mOqCq9VcNVw1y7i8L8pW2tqFWc89/FNYO1iI556zoz9XYoNyL6z9TKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ioZYifa6EdwhiS9DJpgVq7lbCX7fPISEHvP3XUBYnTg=;
	b=APxAASpst89rfarXF1Jg9euSwTeuDVrc0q5I+cwBMN2agg03abRzwFWNeNXGMnsmZW0q
	 6/3LKrHXvgZwCHEi8leuFcj0R+vWIqwPX7aBv8W3h/oXa8RwxC/sUHwNLvxfrmdW8I9+o
	 lG6MBRJeA1SUhXXePywKxVs8FpqL8sdYgeW8RjLxN0mXb2/KEkxXNqN9DjNwIWrzOb0PY
	 TVMsJxl7j5cNmHomiADF4w3dDKS3ilzxrZdwE8dMjz1F/f6M1Gdjxt4d7lQocwLz7YNeW
	 m2zepQJspZc03LsxMl3o+52CJsiCyo6omRr2k74Tkooc9kbSTMk/lLt9I+0U0UbjvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVQzZfxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6387606A31D
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 17:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVQzZfxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2DD1F01567;
	Tue, 15 Dec 2026 17:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356353;
	bh=ioZYifa6EdwhiS9DJpgVq7lbCX7fPISEHvP3XUBYnTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DVQzZfxzJNhLmIe0Rp2DgGIOBcKlSy8ptKiTSMzRHhIXjgbPSdCBAElbZlsOUb3t1
	 ZRbz+x/5+Yn9i9u+x9eRFnZX1XD0J+o6C3fX1FG72PynuXDWw0QezR0N5oLryQG2TY
	 WFdUGbo0OeWEenRtJR99QbPpnr9WHjF2OqG4It/SxPfAoc1oHvUOxE9LUOebLcd2AD
	 gksXh4l6MANie+QMoY5efpyt/ZTNG8+3b96yGI3JpxCQ4vlCqgoAy9zVXYVVXVpFxt
	 n7ECtYHgS3zl2mjyjYBWtIcrIRRx7bHfql0zXJhODcqzzV0ol5/WLLjxVXTzBXiEnC
	 fLan+BQ8V9Z3g==
Message-ID: <sashiko-outbox-271177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on
 TX underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261214173815.1457826-7-wens@kernel.org>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-7-wens@kernel.org>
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
Date: Tue, 15 Dec 2026 17:39:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: stmmac: dwmac-sun8i: TX timeout drops both TX error
  paths with RX/TX IRQ
- [Medium] net: stmmac: dwmac-sun8i: unmasked TX underflow IRQ UAF in
  AF_XDP queue stop
--

commit 19c06660860605e1eae971552794887a4ba04fe0
Author: Chen-Yu Tsai <wens@kernel.org>

net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow

This commit enables EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_dma_init() and
changes sun8i_dwmac_dma_interrupt() to return tx_hard_error_bump_tc on TX
underflow while keeping tx_hard_error on concurrent TX timeout.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 7c9ef7bb759f0..a6ef64f0be0a8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -324,7 +324,8 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
>  static void sun8i_dwmac_dma_init(void __iomem *ioaddr,
>  				 struct stmmac_dma_cfg *dma_cfg)
>  {
> -	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);
> +	writel(EMAC_RX_INT | EMAC_TX_INT | EMAC_TX_UNDERFLOW_INT,
> +	       ioaddr + EMAC_INT_EN);
>  	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
>  }

[Severity: Medium]
Can leaving EMAC_TX_UNDERFLOW_INT unmasked in sun8i_dwmac_disable_dma_irq()
cause a use-after-free on tx_q->dma_tx and tx_q->tx_skbuff during AF_XDP
queue teardown?

sun8i_dwmac_disable_dma_irq() only clears EMAC_RX_INT and EMAC_TX_INT, and
sun8i_dwmac_dma_ops has no deinit_chan callback.  When
stmmac_xdp_enable_pool() or stmmac_xdp_disable_pool() tears down a live TX
queue without synchronizing the IRQ, a pending underflow can still fire:

CPU0                            <hardirq>
stmmac_disable_tx_queue()
  stmmac_disable_dma_irq(...)
  stmmac_stop_tx_dma()
  __free_dma_tx_desc_resources()
    dma_free_coherent(...)
    kfree(tx_q->tx_skbuff_dma)
    kfree(tx_q->tx_skbuff)
                                stmmac_interrupt()
                                  sun8i_dwmac_dma_interrupt()
                                  stmmac_tx_err()
                                    dma_free_tx_skbufs()  <-- use-after-free
                                    stmmac_start_tx_dma()

If EMAC_TX_TIMEOUT_INT is also latched (with EMAC_RX_INT and EMAC_TX_INT
clear), sun8i_dwmac_dma_interrupt() returns tx_hard_error and stmmac_tx_err=
()
double-frees the TX skb tracking buffers, zeroes freed descriptors, and
restarts TX DMA on freed coherent memory.

A stale latched underflow can also fire right after stmmac_request_irq() in
stmmac_xdp_open() before queues and NAPI are re-enabled.

Masking EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_disable_dma_irq() (and
re-enabling it in sun8i_dwmac_enable_dma_irq() when tx is set) and clearing
EMAC_INT_EN in a deinit_chan callback would keep TX error interrupts masked
on stopped queues.

> @@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_=
priv *priv,
>  	if (v & EMAC_TX_BUF_UA_INT)
>  		x->tx_process_stopped_irq++;
> =20
> -	if (v & EMAC_TX_TIMEOUT_INT)
> -		ret |=3D tx_hard_error;
> -
>  	if (v & EMAC_TX_UNDERFLOW_INT) {
> -		ret |=3D tx_hard_error;
> +		ret |=3D tx_hard_error_bump_tc;
>  		x->tx_undeflow_irq++;
>  	}
> =20
> +	if (v & EMAC_TX_TIMEOUT_INT) {
> +		ret &=3D ~tx_hard_error_bump_tc;
> +		ret |=3D tx_hard_error;
> +	}

[Severity: Medium]
Can clearing tx_hard_error_bump_tc on EMAC_TX_TIMEOUT_INT skip both TX error
recovery paths when EMAC_RX_INT or EMAC_TX_INT is also pending?

sun8i_dwmac_dma_interrupt() sets handle_tx and handle_rx in ret, while
stmmac_dma_interrupt() (and stmmac_msi_intr_tx()) checks tx_hard_error with
exact equality:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_dma_interrupt() {
	...
	for (chan =3D 0; chan < tx_channel_count; chan++) {
		if (unlikely(status[chan] & tx_hard_error_bump_tc)) {
			/* Try to bump up the dma threshold on this failure */
			stmmac_bump_dma_threshold(priv, chan);
		} else if (unlikely(status[chan] =3D=3D tx_hard_error)) {
			stmmac_tx_err(priv, chan);
		}
	}
	...
}

Because EMAC_TX_TIMEOUT_INT is not enabled in EMAC_INT_EN, it is usually
seen alongside EMAC_RX_INT or EMAC_TX_INT.  When EMAC_TX_UNDERFLOW_INT is
also set, clearing tx_hard_error_bump_tc skips stmmac_bump_dma_threshold()
while handle_rx or handle_tx stops status[chan] =3D=3D tx_hard_error matchi=
ng.

Neither recovery path runs after EMAC_INT_STA is cleared, leaving TX DMA
stalled until another transmit or the TX watchdog fires.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214173815.1457=
826-1-wens@kernel.org?part=3D6

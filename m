Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550796;
	b=xT3J1VvNqCWTnOr50Lc3VR83psZS9HESPbaXIQAWqNBiA+eMGUjPMIEfznn7Vsx2TMmP
	 6eNhoWvA3jjhppOPPVP6mRgB97t4/QsQuBgkFIOzpIteOW89X1zr8qJLzXHWOj0TrtOBu
	 pt1l/5OaS4p7rbjjLr1VXVh123pi3US02bf5sdxm/oRvakEjVvHgrA2rIvAf6mBqd7nRW
	 14hhMGaEYjzRDcOaoCI51L4vHAxHC2L1j84w5ApN5ZwLGWydIAddMmFn8Xb+lxsfDl3z7
	 IHOwYZDy+doAah93WsjfSfU9B+hnlww+cab6L+uFeLUISp5Xbb+Rb4FQDGwest6TL5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550796;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fC8X8EBOLvNUaLhmsUNSDUaC5+cXV6h4pDhBW0ml+cE=;
	b=cRjwrDeXdHp2kDNF/6X1SADydFXvm6vdQMggWyXlRBooWlIuxQmXcd8UmY4eCJBiFgyw
	 pdBbbZeWRlaXqrY7M81Tkn+1RXXAiiBgjwF/D/u9Q4vjdpo/ihjZlMb69nYp2slY+kXvZ
	 U9p2EG3P3BlQ5c/uMPrbYXK61Pdlv78mP94OPxlqZmK0nzp9IDCaF6N85g8B8trD7O0Dc
	 WqpwFnFvT8ERRxgsQE2ZeSbkta/yr6W61lASMWIB/4kGs9SiWjaVmE/pIC9bVVMe5rMwT
	 632VdX5SwfGN3nBeu4+nqD6LHz5DbKjAjx+BJhLnUZWv8IgIQ8UUtLoVWClaKfYHgHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/SsMRr7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137DC606A31D;
	Thu, 17 Dec 2026 23:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/SsMRr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134DE1F000DA;
	Thu, 17 Dec 2026 23:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550795;
	bh=fC8X8EBOLvNUaLhmsUNSDUaC5+cXV6h4pDhBW0ml+cE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D/SsMRr7GJza5CK5oHXQhDedxOs2bzqiLJtWM5O5kbXLbzH0OKqQe90gf0uHIIfQO
	 Cb6SculCxa2refVeXR8iTfXe0ztZgMtj7iQaVQ58QNvc3HgOVuV45bNWtgwe5BF4no
	 RhZwxqheyF7pTBGeJOkcLDUdFzF6Hd42n92e9A1aRyQiF8Nievz+rR108bZBSNJl+D
	 sRaLjiDCVjp7IRNWlREWa3UZiuwirGPyRAOiMoDcZDvjgeo0yqxYdnZZbRuEOfEvTx
	 picE4VFJJ9WmNWecIqRe2wJSUl2p1KwOj/9DJxcPupeQsq2ENeW5SC5WuFW4gj+4TF
	 fXfCq9m1nLNQA==
Subject: Re: [PATCH net 4/6] net: stmmac: Resume TX DMA after underflow in
 stmmac_bump_dma_threshold()
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:54 +0000
Message-ID: <179755079462.3147.7831494781670334921@kernel.org>
In-Reply-To: <20261214173815.1457826-5-wens@kernel.org>
References: <20261214173815.1457826-5-wens@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: stmmac: TX DMA resumed before enh_desc_get_tx_status()
  flushes TX FIFO

--

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -2840,6 +2840,13 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
>  		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
>  
>  	priv->tx_threshold[chan] = thresh;
> +
> +resume:
> +	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
> +	 * sun8i EMAC until a transmit poll demand is issued after clearing
> +	 * the underflow status bit.
> +	 */
> +	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
>  }
>  
>  /**

[Severity: Medium]
On cores using enh_desc_ops, doesn't this resume TX DMA before the
driver has finished handling the underflow?

stmmac_dma_interrupt() and stmmac_msi_intr_tx() call
stmmac_bump_dma_threshold() from hard IRQ context, right after
stmmac_napi_check() schedules TX NAPI. With this change the poll
demand goes out from the IRQ handler, before stmmac_tx_clean() has
looked at the descriptor that underflowed. TX DMA then leaves SUSPEND
and starts fetching the next queued descriptors into the TX FIFO.

When stmmac_tx_clean() later reaches the underflowed descriptor,
enh_desc_get_tx_status() sees ETDES0_UNDERFLOW_ERROR and calls
dwmac_dma_flush_tx_fifo(), which sets DMA_CONTROL_FTF. By then the
FIFO may already hold data for the frames that were just resumed, so
the flush can throw them away. Any frame that comes back with
ETDES0_FRAME_FLUSHED then triggers another dwmac_dma_flush_tx_fifo().

This hits legacy DWMAC with enhanced descriptors in threshold mode,
which looks like the RK3328 setup used for testing, whenever more
descriptors are queued behind the one that underflowed. The result is
dropped or truncated frames rather than a crash.

Was the FIFO flush in enh_desc_get_tx_status() taken into account
here? Should the poll demand be issued only after the flush, for
example from the TX clean path once the underflowed descriptor has
been processed? Or is the flush in the status path no longer needed
now that DMA is resumed from the IRQ handler?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

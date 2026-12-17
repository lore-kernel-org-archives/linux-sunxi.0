Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550799;
	b=jFGwtq/bVh4JteijyraC2upfUc0efBi8FS8WXLUMRAcoiCHYCOLYU0lKnFxAC/otgY0k
	 dXBh5FsW9/AFaXhd6i9s8Yx+MAzK/wZXdxfZetIMlMFG3Pv5H6PwIbX59QSO6s5oZoWa6
	 iQ7ELyxbbCgFjy2XcoCz2XAbJ6ViatQT0RjgOnaKcVvAuYg5uemMNldrJc68YWdkcD0/K
	 2Ln2WhVUWloQpEmbqcMJ5fRfsoBog2Z+sbksaIjjvvGQqFp7DXC7zWOhUm2Z8/gz6IAJB
	 IroV6tEuODVyIaB+efvDTcoyf8wbUBs0CGXY1fdCSpcxLysvxQlfk6yjPWhAuiuduCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550799;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HZkdygymflBh7K5rqOZcqcFkK1i3+ahFxHi0MrYKn2g=;
	b=utdOndkIASrYacG8rszK0ESE3xNvVGkOzP/ACjVt5MIBG5D5yQLj3RrpKfvtqFwPDJyQ
	 0detReRiT/7yProQP8F/+3ZOaz+mABBP6RWhauYhnYAiPDo4KjvYNjbBTaa9D/OFNycg8
	 Niopy7BEy3gEfcdddKoGp0bHX1d+ux40YKWzbboztLpIYpL6phBv3yrcpiVTt7ihaevFa
	 4Y1uVIFjyavbhhCW4z6/hNQ1FEozvBBeJ1NQCvjzIRLl0FqYRF2js2D9jpvC8fjUuGWxL
	 1bsUQd9JYKcePRpTvSsPXyHm1m4Bq8gYMzVtA2TnrrjTMveGzDo7wX9zshVJHXpQT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR5yjELV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24F7606A334;
	Thu, 17 Dec 2026 23:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR5yjELV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E493F1F000D9;
	Thu, 17 Dec 2026 23:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550798;
	bh=HZkdygymflBh7K5rqOZcqcFkK1i3+ahFxHi0MrYKn2g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NR5yjELVwfHld21pQC2nJ7KDwzL//tdspsuUGtSN067scT1zzLbqOppmLWTkhmR68
	 Dk4kCgYKOiTe5aJIePbRVcTcTYp5VElXZmQPB5I0wjU+auDTACncBA/i1Kz11uA9mr
	 ieE78dolP6b0dPvn6zViZ8Lgm0q2PfVPGiCLbrAcB/H+B7mWjBHVmEUKOJs6Xle6O0
	 FEqo+QTraj+Kl3a0cYVKvddb59LBeDJ2MRqNAdQvpMJh/DImMBwzegUHZEAuY4fGcJ
	 jbSKk3UMduGVMdSMAalGt2oCOR6MNIoNZIr4RWM3Fk+1YNeEdOWzylabDZXFcPTG5U
	 r81j3CQX1igoQ==
Subject: Re: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX
 underflow
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:57 +0000
Message-ID: <179755079747.3147.9867557229620389301@kernel.org>
In-Reply-To: <20261214173815.1457826-7-wens@kernel.org>
References: <20261214173815.1457826-7-wens@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In sun8i_dwmac_dma_interrupt()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c), an…
- [Low] The commit message says that before the patch, a TX FIFO
  underflow "caused stmmac to tear down and flush the TX ring via…

--

net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow

This commit enables EMAC_TX_UNDERFLOW_INT in EMAC_INT_EN. It also makes
sun8i_dwmac_dma_interrupt() return tx_hard_error_bump_tc on a TX FIFO
underflow, so the core bumps the TX threshold. If EMAC_TX_TIMEOUT_INT is
also set, the bump bit is cleared and tx_hard_error is reported instead.

> When operating in TX threshold mode, a TX FIFO underflow therefore
> caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
> without ever bumping priv->tx_threshold, leaving TX stuck at the initial
> 64-byte threshold and repeatedly underflowing on multi-descriptor
> frames.

[Severity: Low]
Is this an accurate description of the behaviour before the patch?

Before this patch, sun8i_dwmac_dma_init() enabled only EMAC_RX_INT and
EMAC_TX_INT in EMAC_INT_EN, and dwmac-sun8i has no host_irq_status op. On
a normal IRQ entry, the EMAC_INT_STA read would also contain EMAC_RX_INT or
EMAC_TX_INT. sun8i_dwmac_dma_interrupt() would then return
handle_rx/handle_tx | tx_hard_error.

stmmac_dma_interrupt() calls stmmac_tx_err() only on an exact match:

	} else if (unlikely(status[chan] == tx_hard_error)) {
		stmmac_tx_err(priv, chan);

In the common case, then, the latched underflow was counted and cleared,
with no teardown and no threshold bump. TX DMA stayed suspended until the
next xmit poll demand. stmmac_tx_err() would only run in edge cases, such
as a spurious IRQ or netpoll, where the underflow bit was the only one
latched.

The "not serviced promptly" sentence seems closer to the real symptom.
Could the commit message be updated so stable backporters see the actual
pre-patch impact?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 7c9ef7bb759f0..a6ef64f0be0a8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
>  	if (v & EMAC_TX_BUF_UA_INT)
>  		x->tx_process_stopped_irq++;
>  
> -	if (v & EMAC_TX_TIMEOUT_INT)
> -		ret |= tx_hard_error;
> -
>  	if (v & EMAC_TX_UNDERFLOW_INT) {
> -		ret |= tx_hard_error;
> +		ret |= tx_hard_error_bump_tc;
>  		x->tx_undeflow_irq++;
>  	}
>  
> +	if (v & EMAC_TX_TIMEOUT_INT) {
> +		ret &= ~tx_hard_error_bump_tc;
> +		ret |= tx_hard_error;
> +	}

[Severity: Medium]
What happens here if EMAC_TX_UNDERFLOW_INT and EMAC_TX_TIMEOUT_INT are
latched in the same EMAC_INT_STA read as EMAC_TX_INT or EMAC_RX_INT?

EMAC_TX_TIMEOUT_INT is not enabled in EMAC_INT_EN. However, this handler
still reads and acts on latched status bits, so the timeout can appear
alongside the enabled sources.

On the path stmmac_interrupt()->stmmac_dma_interrupt()->
stmmac_napi_check(..., DMA_DIR_RXTX), v is not masked. This function would
therefore return handle_tx | tx_hard_error or handle_rx | tx_hard_error.

stmmac_dma_interrupt() then does:

	if (unlikely(status[chan] & tx_hard_error_bump_tc)) {
		/* Try to bump up the dma threshold on this failure */
		stmmac_bump_dma_threshold(priv, chan);
	} else if (unlikely(status[chan] == tx_hard_error)) {
		stmmac_tx_err(priv, chan);
	}

The first test fails because the bump bit was just cleared. The second
fails because of the extra handle_* bit. Neither branch runs, and
writel(v, ioaddr + EMAC_INT_STA) has already cleared the status bits.

The poll demand that resumes TX DMA after an underflow is issued only in
stmmac_bump_dma_threshold():

resume:
	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
	 * sun8i EMAC until a transmit poll demand is issued after clearing
	 * the underflow status bit.
	 */
	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);

Would TX DMA stay suspended until the next stmmac_xmit() issues a poll
demand? If the ring is full and the queue is stopped, and tx_clean cannot
free enough descriptors to wake it, it looks like only the netdev watchdog
would recover, through a full reset.

The commit message says "without masking a concurrent EMAC_TX_TIMEOUT_INT
hard error". In this case the core's exact-equality check still drops the
hard error, and the bump and resume are skipped as well.

Could the bump and poll demand be kept when the timeout coincides? Or could
the hard error be reported in a way the core honours even when handle_*
bits are set?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550797;
	b=DBL88xSM6MQQxw7R3s1aemKxe8D17lb1tGAIo+0gpreG2wrkTQ8wDjOftMunieQOyMrN
	 8I/xy4izEWf1OUUcoQRe6WVh+7MGv0m/GaNttwhfhqGFNp0fYINN5uqICxE6TniSxbT9H
	 tt/k346Pis/9ujASgNhkrjnwhMFYYKPGYyRFidHNmXdVtgDWg2GFMhdF0cysIQcO9Lr/R
	 zBka5qrjhE2U7Oi1YGLjxtM8X/Cx7HjmzAx/1ill6YHSThTQrNc2FQwCz1lI60RUdQjTR
	 V4tueQVe74/DPb9udOi4eAgA4Zom6vdqSTJW66yHtDv0NTXlzNpbClFYj9DrplZD8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550797;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r9epxk6gHdc3eiK5ws5hxvjJM71a27M1B3zresre4nk=;
	b=W6VN3MySwkuyiz8iMKLVI9LdzwQzeG8jsWG4ISnhzj7FXpHZKx+6eFDXciL9Mt7Nhjf9
	 19cemdJd7NA9U2o7SdZwBWE+kA0KTLh5qmHNsZa5uS23XFCdb1OvjiakQYxjlOa5BfDmx
	 B/XRsJDcU0TAbPR2Xl6GPzEMUoxouxzmw6BIw/Brm0Q0+5dPpCvdZ3q7aB5tdLwR9Nf8Z
	 92EAmbi6bHLejeI3ef6uHLe2A21XzEzhUg6mp0tR/bzwJoCpnLdU93EvmCh5MfCQGtE8i
	 gj3fhTE0I7fagFwXD0K2gmnSqaxlHUMLj8v7n+qu6wz2axcanzot2NvKv/WB9OJK9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbUKX9Na;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2614606A32F;
	Thu, 17 Dec 2026 23:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbUKX9Na
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E4C1F000D9;
	Thu, 17 Dec 2026 23:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550797;
	bh=r9epxk6gHdc3eiK5ws5hxvjJM71a27M1B3zresre4nk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LbUKX9NaYiD+7J2cBILohRzCHkA2vhydoDqyw4rSubJf6D+oj2LwN69WKHHm+dE3Y
	 yCoAKl4AcYJHpsJ9f0yp6gL4bdgdmyLBQ1waG8BYVz4Uj7MiN05IXnb2x5DteKRjag
	 CsqgXVPY9nxxqgkd2ujHh6nxl1ARCQ0QTze/2EH40TLftSM9lYhwR5+yU5lp7OmFqw
	 8Lfudm7+JIpvs/sFlTsakhr8VXMBbJMJtlM0/cFJj4+Dk600FGzjeMkvH1hR+GOw/d
	 dMkcbdiJ11kR5WmomCApE7Adrf/2z1mVNAoU8JgE9S4MXeLk3XEQ1qks6pt6xoq5QX
	 VQ4Xw+rGHJfnA==
Subject: Re: [PATCH net 5/6] net: stmmac: dwmac-sun8i: Serialize RX/TX DMA
 control updates
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:56 +0000
Message-ID: <179755079610.3147.13477860261696430414@kernel.org>
In-Reply-To: <20261214173815.1457826-6-wens@kernel.org>
References: <20261214173815.1457826-6-wens@kernel.org>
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

- [Low] This patch carries `Fixes: 9f93ac8d4085` (the original dwmac-
  sun8i driver, 2017), so stable trees are expected to pick it up.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but EMAC_RX_CTL0
  in dwmac-sun8i is still updated by unlocked read-modify-writes from…

--

net: stmmac: dwmac-sun8i: Serialize RX/TX DMA control updates

This commit renames mac_device_info::irq_ctrl_lock to reg_lock. It then
uses the lock to serialize the read-modify-write updates of EMAC_TX_CTL1
and EMAC_RX_CTL1 in dwmac-sun8i. It also passes struct stmmac_priv to the
enable_dma_transmission DMA op, and changes
sun8i_dwmac_enable_dma_transmission() to set EMAC_TX_DMA_START only when
EMAC_TX_DMA_EN is already set.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504b..4e5d0a0b5864b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -641,10 +641,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
>  
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Serializes updates to shared MAC control registers. */
> +	spinlock_t reg_lock;
>  };

[Severity: Medium]
This is a pre-existing issue, not one introduced by this patch. The new
comment does describe more than reg_lock actually covers in dwmac-sun8i,
though. EMAC_RX_CTL0 is still updated by unlocked read-modify-writes from
paths that share no lock:

  sun8i_dwmac_set_mac() sets RECEIVER_EN, and TRANSMITTER_EN in
  EMAC_TX_CTL0. It is called from stmmac_mac_link_up() and
  stmmac_mac_link_down() in the phylink resolve worker.

  sun8i_dwmac_flow_ctrl() sets EMAC_RX_FLOW_CTL_EN. It is called through
  stmmac_mac_link_up()->stmmac_mac_flow_ctrl().

  sun8i_dwmac_rx_ipc_enable() sets EMAC_RX_DO_CRC. It is called through
  stmmac_set_features()->stmmac_rx_ipc() with only rtnl held.

dwmac-sun8i.c:sun8i_dwmac_set_mac() {
    ...
	t = readl(ioaddr + EMAC_TX_CTL0);
	r = readl(ioaddr + EMAC_RX_CTL0);
	...
	writel(t, ioaddr + EMAC_TX_CTL0);
	writel(r, ioaddr + EMAC_RX_CTL0);
}

dwmac-sun8i.c:sun8i_dwmac_rx_ipc_enable() {
    ...
	v = readl(ioaddr + EMAC_RX_CTL0);
	v |= EMAC_RX_DO_CRC;
	writel(v, ioaddr + EMAC_RX_CTL0);
    ...
}

Suppose ndo_set_features runs at the same time as a phylink link-up or
link-down. Can one writer overwrite the bit the other just changed? That
could leave the receiver in the wrong state, or silently turn off RX
checksum checking.

The cover note leaves EMAC_RX_CTL0 to James Hilliard's separate series,
so the fix may come from there. Until it does, should this comment
describe only the registers reg_lock protects today?

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> index 8d26b43ab2a6a..df7ce8051ff59 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -341,7 +341,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
>  		needs_setup = false;
>  	}
>  
> -	spin_lock_init(&mac->irq_ctrl_lock);
> +	spin_lock_init(&mac->reg_lock);

[Severity: Low]
This patch carries Fixes: 9f93ac8d4085 ("net-next: stmmac: Add
dwmac-sun8i"), so stable trees back to 2017 may try to pick it up. The
lock it renames and relies on is newer than that. It was added by commit
442a8c68f083 ("net: stmmac: add stmmac_mac_irq_modify()"), and that
commit also added this spin_lock_init().

Stable trees older than 442a8c68f083 have no lock for the sun8i guard()
calls to take. The rename hunks in common.h, hwif.c, dwmac1000_core.c,
dwmac4_core.c, dwxgmac2_core.c and stmmac_fpe.c also won't apply there,
and neither will the enable_dma_transmission signature change.

Could the commit message state this dependency? Splitting the cosmetic
rename into its own patch would also make the backport smaller.

There is also an ordering dependency inside the series. The later commit
"net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow" carries the
same Fixes tag. It only touches sun8i_dwmac_dma_init() and
sun8i_dwmac_dma_interrupt(), so it will likely apply cleanly to old
trees.

That commit makes sun8i_dwmac_dma_interrupt() return
tx_hard_error_bump_tc. On sun8i, this makes the following hard IRQ path
reachable:

stmmac_dma_interrupt() / stmmac_msi_intr_tx()
  stmmac_bump_dma_threshold()
    stmmac_set_dma_operation_mode()
      sun8i_dwmac_dma_operation_mode_rx()
      sun8i_dwmac_dma_operation_mode_tx()
    stmmac_enable_dma_transmission()

The earlier "net: stmmac: Resume TX DMA after underflow in
stmmac_bump_dma_threshold()" commit does not reach sun8i on its own.
sun8i only returns tx_hard_error_bump_tc after the "Bump TX threshold"
commit.

What happens if a stable tree takes the "Bump TX threshold" commit but
this patch fails to apply? Wouldn't that tree end up with unlocked
EMAC_TX_CTL1 and EMAC_RX_CTL1 read-modify-writes in hard IRQ? It would
also keep the old sun8i_dwmac_enable_dma_transmission(), which sets
EMAC_TX_DMA_EN unconditionally. That is the race this commit says it
closes.

Mainline is not affected, because the series applies in order there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

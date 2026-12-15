Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356353;
	b=kLtvJRGJHlSABTfHkv13KX5j8ILMsC6mb2oG1o3mN7BVMmLVchq8enfr5s0gP010n73H
	 Dwzisje4jwCcWgA9s5JEESk+APR1rJdIG1+3nAHbQeB892j8+osD9S+xVfPOmyZVSGPM7
	 FNhz44D97ozM0thJSYB3ezvasFhFX5K+/k1hYMAu09ZE+rAQScEWkW++miH1nRnQfK0sf
	 SbI6LtvoHnnzQOsJDb6EuBt7CoCh6hoOwjDaBRhCx5CUa6nibAgFN84dspT3i30Y8sqOh
	 fTMUW8mgPbSZgo/wm6Yb0RYfdBBF4GOiO9i6FYgVX0THS55N7pacVJxj7RpP1PSv7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=utGPFluoiMAAlhrwbhbUWR0EiyqNNt6SSe8pw3WvIqw=;
	b=YDH1526DsBZX/bE6iVePA37DOFta05jO8ywuU4A0DPs1uXcB1ZBuDhHiut426Xp7TUyz
	 VlENvznHaZt8Oz5tY1cSdKvD5TK2/JjNUtWXco/4C2IWdjEbZlmElVaR1ISbJioSspUzW
	 3Pdz6sa/+EjgCHD8m8+9OisFQaTM2rtcwRuOsL7sHYKHLpGWj1ZoDER/WBh6uEpJW38Vd
	 MKYABS3VdgRgKoGGTSIw7LKR2dB9zhvj1D+NE7Sa0Ywt1uHOc3yk03DdGzSNebYUi8iQI
	 qWrnTzY2iLukEi9uP9bXNJIWwVALedffs0As5E/8Peg4v93u+wY3fEZ3DEDadLgNyMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIHTnCqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A249606A31D
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 17:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIHTnCqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20C5A1F01567;
	Tue, 15 Dec 2026 17:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356353;
	bh=utGPFluoiMAAlhrwbhbUWR0EiyqNNt6SSe8pw3WvIqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fIHTnCqqvhJHxXTx36v/QXhxX+21n+dhUR2m1FKWkIrUP2OG02VwhkDmlbXb9z0pZ
	 oNuKw4rkqUKsAJVOC1gfrC/dhLTX6V+CJ3RFxHvCc2XacizrL+BMPKSghTrQpJ5lof
	 KFgVoLlayouhQV/VFXfIbTwMjBlDgfiPes24etUwFAHheCmir9LLRuE3TXS1cVSYvD
	 twQoBqWNf+3DD5gXb9wT2fH1JFVcUzGaZxqrJK4wBphrJ/vmNGeYMzLhnDrwS1PI0F
	 aYLjWPnuy+++fHHGctE0WXjJYWeHVFYuNrlo3e92o/rlG2m/Idk5vtEDEk0KN91CZq
	 diSEcTqTEDhsA==
Message-ID: <sashiko-outbox-271176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 5/6] net: stmmac: dwmac-sun8i: Serialize RX/TX DMA
 control updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261214173815.1457826-6-wens@kernel.org>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-6-wens@kernel.org>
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
Date: Tue, 15 Dec 2026 17:39:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: stmmac: cacheline false sharing between reg_lock and
  hw_vlan_en
- [Medium] net: stmmac: dwmac-sun8i: per-packet spin_lock_irqsave on TX
  doorbell path
--

commit c0b654abb275f635df9812cd8db427dc37681fe3
Author: Chen-Yu Tsai <wens@kernel.org>

net: stmmac: dwmac-sun8i: Serialize RX/TX DMA control updates

This commit renames mac_device_info::irq_ctrl_lock to reg_lock, passes
struct stmmac_priv * to the enable_dma_transmission DMA op, and serializes
EMAC_TX_CTL1 and EMAC_RX_CTL1 updates in dwmac-sun8i with reg_lock.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/e=
thernet/stmicro/stmmac/common.h
> index a972bee66504b..4e5d0a0b5864b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -641,10 +641,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
> =20
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Serializes updates to shared MAC control registers. */
> +	spinlock_t reg_lock;
>  };

[Severity: Medium]
Does acquiring reg_lock on every TX packet introduce cacheline false
sharing with hw_vlan_en?

In struct mac_device_info, hw_vlan_en sits 6 bytes before reg_lock on the
same cacheline.  Previously irq_ctrl_lock was only taken on infrequent
control paths, so struct mac_device_info stayed read-mostly during packet
processing.

On dwmac-sun8i, sun8i_dwmac_enable_dma_transmission() now dirties reg_lock
on every TX packet, while stmmac_rx() reads priv->hw->hw_vlan_en on every
RX packet.  When TX and RX NAPI run on different CPUs, the shared
cacheline bounces between cores.

Separating reg_lock onto its own cacheline (for example with
____cacheline_aligned_in_smp) would avoid this false sharing.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 8e2bd9738775a..7c9ef7bb759f0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> -static void sun8i_dwmac_enable_dma_transmission(void __iomem *ioaddr, u3=
2 chan)
> +static void sun8i_dwmac_enable_dma_transmission(struct stmmac_priv *priv,
> +						void __iomem *ioaddr, u32 chan)
>  {
>  	u32 v;
> =20
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v =3D readl(ioaddr + EMAC_TX_CTL1);
> -	v |=3D EMAC_TX_DMA_START;
> -	v |=3D EMAC_TX_DMA_EN;
> -	writel(v, ioaddr + EMAC_TX_CTL1);
> +	if (v & EMAC_TX_DMA_EN)
> +		writel(v | EMAC_TX_DMA_START, ioaddr + EMAC_TX_CTL1);
>  }

[Severity: Medium]
Does taking spinlock_irqsave on priv->hw->reg_lock here add per-packet TX
overhead and hard-IRQ latency on dwmac-sun8i?

stmmac_enable_dma_transmission() runs on every transmitted SKB in
stmmac_xmit() and every descriptor in stmmac_xdp_xmit_zc().  Each packet
now acquires and releases reg_lock while keeping hard IRQs masked across
synchronous MMIO readl() and writel() accesses to EMAC_TX_CTL1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214173815.1457=
826-1-wens@kernel.org?part=3D5

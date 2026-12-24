Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083725;
	b=A+a/Man1Z2GY5gDQZSdYOIzs9iWWYR1KTYU4M+7HRvX5xKwATMu/VjUbMkhDr0YJHBcw
	 BQcy5XtWgXHkqHV2BQiHWxau2rBfYuNitdgx+y7M57ms4MEOHbDJq+5/ywharvwXuxxnp
	 BgKxDJwB6MPasPzU/X/E1UUcuW+JWi3SGRYi52SsHY87mVBRkJmLGszrvi5PnO9JMhBl3
	 JmJf28OgubDlnGIfPa2jQofBTNn5lGUESuv8GYVZX2RGXSl6HThxJfdfVYCfqalakfAo4
	 JBz0FO1oYE95upQtJWFjPNz0QmBaBju2vXtF0hds23Npc+RM+Ga9dELYc3Y0neNrH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083725;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9T9rbeKaRRTrF2/FjPxysVe+zQjyjp47QKI9/7wnctg=;
	b=BhSvS48YqncZaW4OeJCjuFcpk4MevpsB9tFMk5mlGMK5QQB5q3dbVx2zjhSq+9XX/Din
	 Z71TlJ7adJfrK63D0RGWmiVfH8rmyyNif4w9NdQtHmKu8EW/mg/V1NcjgybaM+G/Uu9rp
	 8VricuZtwUivTo5PH9GMBZAaG2YDLGUG95GVEggjxrSMKH1kHuL5+yPI6aiU43sS5jxzG
	 HImi3qgEFGrUWD29MDPTQGk25iF/AGy4FPplJ0x6NHkdIjmn3Uok7TwcUVh6c3jLobj6y
	 jwW/VjC+F7O7PJhB5hIyWBUVsnW6meeDkFyXardeIg7j+ol86Gc/ebRj6KtDrpGSWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd3a6jB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31538606A31A;
	Thu, 24 Dec 2026 03:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd3a6jB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B991F000DA;
	Thu, 24 Dec 2026 03:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083724;
	bh=9T9rbeKaRRTrF2/FjPxysVe+zQjyjp47QKI9/7wnctg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fd3a6jB6ulvJouR7B48dVsuBM2oFXxPzBbm9wzSXMV6AmKWSs7sEdWQ3bcSxfvq2L
	 m2kwFeo7Vu8bx5ZFhGufo2WqFjdE0EEzjZSJhXNSG/IveBfF1IrE8OTIsWs2/cqKVA
	 uxLua2gAH3wlhthqB6FvLylRScV63HTSBvguHErCg3fSQI7vrXFQNoHyRJqAqEQtGa
	 9sfyAVa6nUUOin+qgAgG/P7P5WQoNlDnWI4r4V8ec8LXNESTk2pWvGzRncz28dElad
	 cdvQoF6zPHwvhtnlALTNoY/CxncewK/KbzkTaUc6oDdKlvS2XhnUNLdJyk9YqdMdS/
	 G63WF6Xs9dkHg==
Subject: Re: [PATCH net-next v7 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:03 +0000
Message-ID: <179808372323.179043.2228533745422115217@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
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

- [Low] The new comment on struct mac_device_info::reg_lock
  (drivers/net/ethernet/stmicro/stmmac/common.h:656) says the lock…

--

net: stmmac: dwmac-sun8i: serialize receive control updates

This patch takes the per-MAC spinlock around the EMAC_RX_CTL0/EMAC_TX_CTL0
read-modify-writes in sun8i_dwmac_set_mac() and sun8i_dwmac_flow_ctrl().
This keeps an XDP-triggered MAC stop/start from undoing the negotiated RX
pause setting. It also renames irq_ctrl_lock to reg_lock and removes the
file-level "no locking is necessary" note from dwmac-sun8i.c.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index cc59293fae40c..443f45b1a9258 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -653,10 +653,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
>
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Protects interrupt enables and sun8i RX/TX control RMWs. */
> +	spinlock_t reg_lock;

[Severity: Low]
Is this comment broader than what the lock actually covers?

In dwmac-sun8i.c, reg_lock is only taken around the EMAC_TX_CTL0 and
EMAC_RX_CTL0 read-modify-writes in sun8i_dwmac_set_mac() and
sun8i_dwmac_flow_ctrl().

The other sun8i TX/RX control registers, EMAC_TX_CTL1 and EMAC_RX_CTL1,
are still read-modify-written without reg_lock. For example, in
sun8i_dwmac_dma_start_tx():

    v = readl(ioaddr + EMAC_TX_CTL1);
    v |= EMAC_TX_DMA_START;
    v |= EMAC_TX_DMA_EN;
    writel(v, ioaddr + EMAC_TX_CTL1);

The same unlocked pattern shows up in
sun8i_dwmac_enable_dma_transmission(), sun8i_dwmac_dma_stop_tx(),
sun8i_dwmac_dma_start_rx(), sun8i_dwmac_dma_stop_rx(),
sun8i_dwmac_dma_operation_mode_rx() and
sun8i_dwmac_dma_operation_mode_tx().

A later patch in the series adds sun8i_dwmac_set_rx_all(), which does an
EMAC_RX_CTL1 read-modify-write. It relies on RTNL rather than reg_lock, and
this comment is still the same at the end of the series.

This patch also removes the file-level note in dwmac-sun8i.c:

    /* General notes on dwmac-sun8i:
     * Locking: no locking is necessary in this file because all necessary locking
     *		is done in the "stmmac files"
     */

Together, the new comment and the removed note suggest that reg_lock now
covers every sun8i RX/TX control read-modify-write.

Could the comment name only the RX_CTL0/TX_CTL0 enable and flow-control
updates, so a later change doesn't assume the CTL1 registers are protected?

>  };
>
>  struct stmmac_rx_routing {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com

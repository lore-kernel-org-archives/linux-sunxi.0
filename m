Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083726;
	b=UkOS6SgAQkVF1VA/YYJrGhLotRjhAzPm0FVTSmMyJwtzY4bV9yQqFywXPYaV1D0zhvzr
	 HhnWd+P/j3txigIXxlGR23LM7QFxcSqB0LTc6ZwC8P/dW73RUsfG7uHz8/2Sq32rVinas
	 3tCEsU61sfEoZj0dGSpytyCE7+SAYLF3Zct1g9d9VfxeLInZOGvbtpdg22UnE56QubnQo
	 Dl8uFWlvY/qpNRTn0QScFxV/EZTOnpszK8Aqqlt9MnxitRAyVwc0xfWRPms/YKNByLOdC
	 TIcrITwSHiooiyTQ+iEjSBgtU5lZb/jv5bw/BzwyclZgS1TySLSmiz0q7hyA8uFcvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083726;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jFpHUIaFSw2gXh4YMoqAmy9p083aBzWbrfFQ4+IMo2U=;
	b=AKrYmUFJEOA5hp5qcCr5AGmES5cJvszYAN2awC2zT9PD+woHmON6uLcniqjUYRjQ85RD
	 +T6KY1t3HicTTi2AYhg522QLpcNMu12Lns1KoVuQPHcwfNxdUXP98D5o+cz6YI2wKn4Td
	 Tg9l9/VvgZ34in2/4SXnf4ihO/bYau3T5F+S22VbRPnxHIfcj11CDc9ZKkzdaLseO1Yjw
	 y4pKh799JyXhc2yLAC3vb01Pt+GfNQVBNmBNUVgyFt9nvHpgYHO+W+RjJ0PwQ+ZpDaC4d
	 SZmD6Fmq+3IRD1ZjAMo3LPBjaV1DuhkLoQhFHoy5SQ1hYSYadUHcPdXPEVOGTPIOiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+6wXjAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A368606A33C;
	Thu, 24 Dec 2026 03:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+6wXjAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F7F1F000DE;
	Thu, 24 Dec 2026 03:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083726;
	bh=jFpHUIaFSw2gXh4YMoqAmy9p083aBzWbrfFQ4+IMo2U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T+6wXjAbh+TSkyMKFtNR7N8/c/cSVNDy2SnTZXCHsiA2BTOhQM282ScfIQ0gkkHb6
	 jmH3BTX0+NBcVibSWiekcX7S/wAmWZ1iztT5Ko0QuVTmUJvTmb7Z2WH5OgCKQ4Kmyj
	 63NT33VKcKvZYPIb3cMSHxn4+dGaWyF8cD3BXmZoVFQjHWmrYGH+nl/yPjamiCAR1P
	 shSLcFR4earNDxffULi4Yzj1HAz4k7Qf0gWZyKffb0jHfqmvOxXneswV4tLU3+LZ4s
	 Bz6je7f+81E8X4VeW0ArFUjhhZRTUzliPdjnVSztSh+l61IVVN40dmYmRJsPonm0jd
	 MVK8sS224dznw==
Subject: Re: [PATCH net-next v7 6/7] net: stmmac: add common RXALL handling
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:04 +0000
Message-ID: <179808372494.179043.9334263442377278170@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: stmmac: stmmac_resume() races with stmmac_set_features()
  RXALL update
- [Low] Concern: the RXALL infrastructure added here has no in-tree user.
- [Low] Concern: with rx-all on, stmmac_rx_discard() lets frames flagged
  rx_error_frame into stmmac_rx() and stmmac_rx_zc() with no minimum-…

--

net: stmmac: add common RXALL handling

This patch adds an rx_error_frame RX status bit and a set_rx_all
stmmac_ops callback. When NETIF_F_RXALL is enabled, frames with that bit
are delivered without trusting the hardware checksum and are not counted
as good packets. NETIF_F_RXALL is only advertised when the MAC provides
set_rx_all.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> index bae4ea8f637a7..bc2663ac55883 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> @@ -360,6 +360,10 @@ struct stmmac_ops {
>  	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
>  			   struct netdev_hw_addr_list *uc,
>  			   struct netdev_hw_addr_list *mc);
> +	/* Change NETIF_F_RXALL on a running MAC, serialized with other
> +	 * register updates. core_init() restores dev->features on startup.
> +	 */
> +	void (*set_rx_all)(struct mac_device_info *hw, bool enable);

[Severity: Low]
At this commit, no stmmac_ops in the tree sets .set_rx_all. No rx_status
decoder returns rx_error_frame, and no core_init() restores RXALL from
dev->features.

Until a user shows up, are the RXALL branch in stmmac_rx_discard(), the
new checksum and stats conditions, and the stmmac_set_features() hunk
all dead code?

The next patch in the series, "net: stmmac: dwmac-sun8i: support ethtool
rx-all", seems to add every missing piece:

  - sun8i_dwmac_ops gains .set_rx_all = sun8i_dwmac_set_rx_all
  - sun8i_dwmac_rx_status() returns rx_error_frame for runts and wire
    errors
  - sun8i_dwmac_core_init() sets EMAC_RX_RUNT_FRM when dev->features
    has NETIF_F_RXALL

So with the full series applied this looks fine. I'm only noting that
this patch adds the API one patch before its user.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index d36b0fae80253..5506cc2b9718a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -5720,6 +5722,21 @@ static int stmmac_get_rx_status(struct stmmac_priv *priv, struct dma_desc *p)
>  	return stmmac_rx_status(priv, &priv->xstats, p);
>  }
>  
> +static bool stmmac_rx_discard(struct stmmac_priv *priv, int status, u32 *rx_errors)
> +{
> +	if (likely(!(status & (discard_frame | rx_error_frame))))
> +		return false;
> +
> +	if (status & discard_frame) {
> +		if (!priv->hwts_rx_en)
> +			(*rx_errors)++;
> +		return true;
> +	}
> +
> +	(*rx_errors)++;
> +	return !(READ_ONCE(priv->dev->features) & NETIF_F_RXALL);

[Severity: Low]
With rx-all enabled, frames flagged rx_error_frame go on into
stmmac_rx() and stmmac_rx_zc(). The common code does not check for a
minimum length first. Both paths then strip the FCS from unsigned
lengths:

stmmac_rx_zc():
		if (likely(!(status & rx_not_ls))) {
			buf1_len -= ETH_FCS_LEN;
			len -= ETH_FCS_LEN;
		}

stmmac_rx():
		if (likely(!(status & rx_not_ls)))
			len -= ETH_FCS_LEN;

Could a runt shorter than ETH_FCS_LEN wrap buf1_len or len here? That
would give an out of range xdp->data_end or skb_put() length, or call
eth_type_trans() on an skb shorter than an Ethernet header.

In the series as posted, sun8i_dwmac_rx_status() is the only producer
of rx_error_frame. It returns discard_frame for frames shorter than
ETH_HLEN + ETH_FCS_LEN and for frames that don't fit in buffer 1. So
this doesn't look reachable today.

Would it make sense to state that minimum length next to rx_error_frame
in common.h, or to enforce it in stmmac_rx_discard()? Then future
producers wouldn't need to know about it.

> +}
> +
>  static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
>  {
>  	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];

[ ... ]

> @@ -6494,6 +6507,9 @@ static int stmmac_set_features(struct net_device *netdev,
>  		priv->hw->hw_vlan_en = false;
>  
>  	phylink_rx_clk_stop_block(priv->phylink);
> +	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
> +	    netif_running(netdev) && netif_device_present(netdev))
> +		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
>  	stmmac_set_hw_vlan_mode(priv, priv->hw);
>  	phylink_rx_clk_stop_unblock(priv->phylink);
>  

[Severity: Medium]
The netif_device_present() check skips the hardware update and relies
on core_init() reapplying dev->features when the device comes back.
Is there a window in stmmac_resume() where that doesn't happen?

stmmac_resume() takes rtnl_lock() and runs stmmac_hw_setup(). That
calls core_init() with whatever dev->features holds at that point.
It then calls rtnl_unlock() and only afterwards calls
netif_device_attach().

Suppose __netdev_update_features() gets RTNL in that gap, for example
from ethtool -K rx-all on. stmmac_set_features() sees netif_running()
true but netif_device_present() false, skips stmmac_set_rx_all(), and
returns 0. __netdev_update_features() then commits the new
NETIF_F_RXALL bit to dev->features. Nothing reprograms the MAC,
because core_init() has already run.

After that, ethtool -k and stmmac_rx_discard() disagree with the MAC
about rx-all. This lasts until the bit is toggled again or the
interface is reopened. Users asking for rx-all would silently not get
the error frames, with no indication anything went wrong.

Would moving netif_device_attach() before rtnl_unlock() in
stmmac_resume() close this? Or should stmmac_set_features() handle
the not-present case some other way than silently returning 0?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com

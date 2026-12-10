Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864677;
	b=dWzkEJY4PtywOe568NVwlLr6nX5wtZCC5AH5fCGdq7GNEVFmgNBJDZ/wXW/2+2J5KJy0
	 C+Bgx+U8Q9gGuSIYi7MUIWiuNRv7+myhV6td/aFjyscyvAeSEMbDKrROWIWniOWNEV63E
	 vHzSyn3r+tMYYaYwE/oslNoIGRM7l2sFi9JqHULmdXfTYFne9SqjB4ZPZ1ZBY/GBsDFrD
	 v/YDi2VCeKOlKYt7KE0wSFqqFjTjIrZz8TDLq6GpUWa0RnMXfGQgsfqgR21rPiBN+0U0n
	 QoH1522G5kZNdK22i2KXhFHQ57CJBPqgjuAdJrPth0wVJ0N+ou/q80556REyNUz9M0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864677;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VyedlKG2ROzLUVzgNPKIqRtQUIQXA4EOhZ1ALit3+Kc=;
	b=SVhReSjmXweid8HcXp9IJiDkCQJ85JeqDLyL+U5+FwXtwwJ7fDhibhqtY+mr6k4xCKPW
	 hgM85flA1BmRgb3YxZYt06FrfOAV7/klxoBdJH/uZ0tjk8OoroB2nepT4+prstucsqxUP
	 W6ad4H9A3MUPcHBHD60nnTu0fuBh1TnKGP4VBPArSsvTR8jWEr57Yrps85CYIHFm4+22x
	 ueONBMs5awCL7dfcsCfYen/R9zISDk4zr59l0C/h0n2eb/OMGnmHCl7n1ecBn0u0hY6Tp
	 evClux7aoWC31M1I7pKyAMilZSe/ZDBmrgJ1yXd7W5Q67cs9c7JWSacSdL1IsxoGocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISlyqE2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7931F606A334;
	Thu, 10 Dec 2026 01:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISlyqE2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409E11F00936;
	Thu, 10 Dec 2026 01:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864677;
	bh=VyedlKG2ROzLUVzgNPKIqRtQUIQXA4EOhZ1ALit3+Kc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ISlyqE2UWiz+yvl/LPaGsxayLsfa2j0sMIe/Dvgo9nz4B6uE0Yzk24L9o2aPYiOZF
	 Vt47VL0v2tG7cTp1op8W96um/ziPJDPGfeJJfYdcg2Gf1BlGskE7p5wGZ6eazRPm3d
	 qK0FKz0RhpkGAwJxcWp6QiPEjLXEnpzJj9+Jt8365F3qaJdlBqdlp0Udi6fuEzFWNt
	 0dbLF4RMpPK4qnlZ3MH8eeoLa7l5Cz6DT37Cj+c2A60zpPBJvwgja0BUfb4Fne00HQ
	 7StYLkLvDzBDz4ummC/8awi4pL0e1zjkkFQ951oVUf6k383KE9xrTm+7a84dhFhbF9
	 SCovmW4GLVKLg==
Subject: Re: [PATCH net-next 2/2] net: stmmac: keep RXC running while
 accessing VLAN registers
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, rmk+kernel@armlinux.org.uk,
 jacob.e.keller@intel.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 10 Dec 2026 01:04:35 +0000
Message-ID: <179686467583.3148.5849812525974045080@kernel.org>
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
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

- [Medium] The VLAN-path changes in this patch do nothing on the current
  tree, and the commit message describes a bug that is already fixed.
- [Low] net: stmmac: Fixes trailer cites wrong commit 4218647d4556

--

net: stmmac: keep RXC running while accessing VLAN registers

This patch wraps the VLAN hash and per-VID filter programming in
stmmac_vlan_rx_add_vid(), stmmac_vlan_rx_kill_vid() and
stmmac_vlan_restore() with phylink_rx_clk_stop_block()/unblock(). It also
removes the FIXME comments that said these paths may run with BH disabled.
In addition, stmmac_hw_setup() now holds a single RXC clock-stop block
across the whole function.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 3a00e4a01394f..ed60da4d33871 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -7112,9 +7108,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
>  	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
>  }
>  
> -/* FIXME: This may need RXC to be running, but it may be called with BH
> - * disabled, which means we can't call phylink_rx_clk_stop*().
> - */
>  static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
>  {
>  	struct stmmac_priv *priv = netdev_priv(ndev);
> @@ -7129,12 +7122,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
>  	if (be16_to_cpu(proto) == ETH_P_8021AD)
>  		is_svlan = true;
>  
> +	phylink_rx_clk_stop_block(priv->phylink);
> +

[Severity: Low]
The Fixes: tag here points at 4218647d4556 ("net: stmmac: convert to
phylink managed EEE support"), but I don't think that is the commit
that introduced the code being changed here.

The phylink_rx_clk_stop_block()/phylink_rx_clk_stop_unblock() helpers
used in this patch didn't exist at 4218647d4556; they were added later
in ddf4bd3f7384. The two narrow block windows in stmmac_hw_setup() that
this patch collapses into one, and the FIXME comments removed from
stmmac_vlan_rx_add_vid() and stmmac_vlan_rx_kill_vid(), were added by
dd557266cf5f ("net: stmmac: block PHY RXC clock-stop"). PHY RX
clock-stop during LPI also predates 4218647d4556, as stmmac was
already calling phy_eee_rx_clock_stop() from stmmac_mac_link_up()
before the phylink EEE conversion.

stmmac_vlan_restore(), which this patch also modifies, only exists
since bd7ad51253a7. Stable tooling following the current tag would
try to apply this to trees that have neither the phylink helpers nor
stmmac_vlan_restore(), where it will not apply or build.

If the intent is to complete the RXC blocking added by dd557266cf5f,
shouldn't the tag point there instead? On the other hand, since
c171e679ee66 already clears config->eee_rx_clk_stop_enable whenever
NETIF_F_VLAN_FEATURES is set, and this is posted for net-next, is this
a fix at all? If it is preparatory work for allowing RX clock-stop
with VLAN enabled again, wouldn't it be better to drop the Fixes: tag?

[Severity: Medium]
Can this block ever take effect on the current tree?

Commit c171e679ee66d7 ("net: stmmac: Disable EEE RX clock stop when VLAN
is enabled") already dealt with the same "Timeout accessing
MAC_VLAN_Tag_Filter" symptom. It turns RX clock-stop off whenever VLAN
features are present:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_phylink_setup() {
    ...
	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
		config->eee_rx_clk_stop_enable = true;
    ...
}

Before stmmac_phylink_setup() runs, stmmac_dvr_probe() sets
NETIF_F_HW_VLAN_CTAG_RX unconditionally under STMMAC_VLAN_TAG_USED. It
also sets the CTAG/STAG filter features when dma_cap.vlhash is present.
So with CONFIG_VLAN_8021Q enabled, eee_rx_clk_stop_enable ends up false,
and it is never recomputed after probe.

When that flag is false, phylink_bringup_phy() has already told the PHY
not to stop RXC. The block/unblock helpers also skip the PHY access:

drivers/net/phy/phylink.c:phylink_rx_clk_stop_block() {
    ...
	if (pl->mac_rx_clk_stop_blocked++ == 0 &&
	    pl->mac_supports_eee_ops && pl->phydev &&
	    pl->config->eee_rx_clk_stop_enable)
		phy_eee_rx_clock_stop(pl->phydev, false);
}

The ndo_vlan_rx_add_vid/kill_vid callbacks and stmmac_vlan_restore() only
reach hardware when VLAN features are set. Doesn't that make the new
calls here, in stmmac_vlan_rx_kill_vid() and in stmmac_vlan_restore()
no-ops in exactly the cases where they run?

The commit message describes the timeout as a live bug:

    The PHY may stop RXC during EEE LPI, so a VLAN add or delete issued
    at that point can time out and leave the hardware filter out of
    sync with the software VLAN state.

It doesn't mention c171e679. That commit, reviewed by Russell King,
stated that "VLAN add/delete operations may be invoked with bottom halves
disabled". This patch asserts the opposite without referring to it.

If the goal is to replace the blanket disable with targeted blocking,
should this patch also remove the NETIF_F_VLAN_FEATURES condition from
stmmac_phylink_setup(), and explain why that is safe? Without that, EEE RX
clock-stop stays disabled on essentially every stmmac device in a
CONFIG_VLAN_8021Q kernel, and the new blocking never takes effect.

If the goal is only to fix the timeout, is the Fixes: 4218647d4556 tag
accurate, given that the timeout can't happen on mainline?

On a stable tree that has 4218647d4556 but not c171e679, this patch would
add MDIO accesses to the VLAN ndo paths. That behaves differently from
anything this patch does on mainline.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b%40oss.qualcomm.com

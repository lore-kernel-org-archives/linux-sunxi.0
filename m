Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864676;
	b=YB2kb2X20r4NEeeNhnaRtC3GQJV4FAeiYM61iUEeyb5Tqnp23sFu/thloLrxEBJIfL+X
	 OHexx3UX+hh6vP5jZOfjiBHSgzscx/lGhk32ZReeMVPOOT/wNbwOZ0gNPuPko/Obh82KL
	 fT8CnjyCxbFQBQRCsxYkYm6kNnHubNBr+Pue0NT9/UIXf2hL/H26RBoEYga/ON/fOVtL7
	 qUiFKcE4ySVzjdvN0+sMTYGuiQ6eDujT9TmxqQWMoAhGjVFEzHibxVDIYaemCKg7WxBLx
	 lcTbS7yVXjZUeo7w9MNJLjrxS0uVnpZsDckUTQ0NYLwHUjrC8986Du3kXNIpVtSN6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864676;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iGnkto7ua/lzIuIOCxzHh5VdsZXcHaTSUQnfiYSQDr0=;
	b=S0BagEtQXj4bEE8J0tzFynlFa3MejnVRZ8HEESN5tbpbOiyjNUzKs/Od0+T3F5jiKmvh
	 i1plm27+lLB4BNAlyWivPS6iYtKZY/SRBdXx8Rri5jGoHs0PTIlRhDxcYlZ/bJ3EBn79y
	 ofDYRzE1YdJbt60uTmFCoryTIVzduFFksuE384/pGL1U3yW0/TK87jDo68kmlgm2j3Nat
	 GP3rCLBcaaq9aGY6IYAhinb+Snun4mQc35z5LrLvOlW25GEhxwmP+4/hwm/q/489UdBS8
	 5wFt5KQafiKXyG/nKWMVbdiD79kFgO8eTxBmgwgZp9ixFjOIXx1KhMYo7kAUZ2KpHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+IHQoSs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223E0606A31A;
	Thu, 10 Dec 2026 01:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+IHQoSs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46BC1F0092B;
	Thu, 10 Dec 2026 01:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864675;
	bh=iGnkto7ua/lzIuIOCxzHh5VdsZXcHaTSUQnfiYSQDr0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b+IHQoSsia9OafPSLV6y11CL2d6MP3iiWsVZm4n45DfqcHtdRHI0kbEBJqMbZW0tF
	 AIfax82uE2zOhQNWENUiysSHZUWGBpg/nBanblKC0jBj/f6rcAM8SkuVubyffe8JbF
	 UfLOXuAoMKjhpk1FXPfJln3fssM05Q39tKl422k8/bsKRpWUiLeFHgAg4/vYLo2vrx
	 aeWA07B2SEDHrFQvCObIRLGXfVnBMvFirDrprJ9l24YvcJy7nDoNvvyl/9tQui8Mwz
	 NRIChpvwwB3PTfxtXOkJip1/j6Iy5/gfWSHBtJT5BwaibMHi3rL8Gv1se88uzjvKqi
	 R8KwvYag+WX8g==
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement ndo_set_rx_mode_async
 callback
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, rmk+kernel@armlinux.org.uk,
 jacob.e.keller@intel.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 10 Dec 2026 01:04:34 +0000
Message-ID: <179686467423.3148.4449783753922969804@kernel.org>
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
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

- [Medium] Four stmmac ethtool self-tests now fail every time:
  stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and…
- [Low] The patch has a Fixes: 4218647d4556 tag, which marks it for
  stable trees back to that commit.

--

net: stmmac: implement ndo_set_rx_mode_async callback

The driver moves from ndo_set_rx_mode() to ndo_set_rx_mode_async(). The
new callback runs in process context under RTNL, so it can block PHY RXC
clock-stop while the MAC filter registers are written. The mac set_filter
ops now take the uc/mc address list snapshots supplied by the core.

> Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")

[Severity: Low]
Can this be backported to the trees the Fixes tag points at?

The fix depends on the core ndo_set_rx_mode_async infrastructure:
netif_rx_mode_run(), the address-list snapshot and reconcile code,
netdev_work, and the netdev_hw_addr_list snapshots passed into
set_filter. ndo_set_rx_mode_async is not in include/linux/netdevice.h at
4218647d4556.

There is no prerequisite note or stable annotation in the commit message.
Stable trees could pick up a patch that won't build, and backporters get
no hint that those trees need a different fix.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index b3524d46863da..3a00e4a01394f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -7582,7 +7589,7 @@ static const struct net_device_ops stmmac_netdev_ops = {
>  	.ndo_change_mtu = stmmac_change_mtu,
>  	.ndo_fix_features = stmmac_fix_features,
>  	.ndo_set_features = stmmac_set_features,
> -	.ndo_set_rx_mode = stmmac_set_rx_mode,
> +	.ndo_set_rx_mode_async = stmmac_set_rx_mode_async,

[Severity: Medium]
Does this break the filter tests in stmmac_selftests.c?

With the async op set, __dev_set_rx_mode() in net/core/dev_addr_lists.c
no longer calls the driver inline. It only queues the update:

	if (ops->ndo_set_rx_mode_async || ops->ndo_change_rx_flags ||
	    netdev_need_ops_lock(dev)) {
		netif_rx_mode_queue(dev);
		return;
	}

The queued work runs from netdev_work_proc(), which calls
netdev_lock_ops_compat(dev). stmmac is not ops-locked, so that becomes
rtnl_lock().

For ETHTOOL_TEST, __dev_ethtool() sets need_rtnl because
!netdev_need_ops_lock(dev) is true. It then holds RTNL for the whole of
stmmac_selftest_run().

stmmac_test_hfilt() then does:

	ret = dev_mc_add(priv->dev, gd_addr);
	if (ret)
		return ret;

	attr.dst = gd_addr;

	/* Shall receive packet */
	ret = __stmmac_test_loopback(priv, &attr);

The hash entry won't be in hardware until RTNL is released after the test
run. Won't the "Shall receive packet" loopback time out with -ETIMEDOUT
and set ETH_TEST_FL_FAILED?

The same pattern appears in stmmac_test_pfilt() and stmmac_test_mcfilt()
after dev_uc_add(), and in stmmac_test_ucfilt() after dev_mc_add().
Promiscuous mode can't mask this, because stmmac_filter_check() returns
-EOPNOTSUPP when IFF_PROMISC is set.

Before this patch, the legacy branch of __dev_set_rx_mode() called
stmmac_set_rx_mode() inline, so the filter was programmed before
dev_uc_add() or dev_mc_add() returned. The later patch in the series,
"net: stmmac: keep RXC running while accessing VLAN registers", doesn't
touch the selftests, so the regression is still there at the end of the
series.

Could the selftests sync the rx mode after dev_uc_add() and dev_mc_add(),
or program the filter directly? netif_rx_mode_sync() does this, but it is
currently declared only in net/core/dev.h.

>  	.ndo_tx_timeout = stmmac_tx_timeout,
>  	.ndo_eth_ioctl = stmmac_ioctl,
>  	.ndo_get_stats64 = stmmac_get_stats64,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b%40oss.qualcomm.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987441;
	b=voOwvnHrPGriqgrE+3ddlmQdNWXrS50IE4UdAtzm9SE2vi5q5d1vcly9EVr08g8imdDA
	 mU5WA9QY7kqC5GZ6K0ej006IQGhX4w67x8QCGopxzYcyymTwuuzbry2M1I+nQDRx+Enss
	 /Tc3sfPPypIa0v9VTsAmm5ejwUSJ1eGF42WBa5YGR3gFXO4A45E3XRBweUW3SPv0GpvoY
	 U7LxFPH1T3Iy3HK/A+3qDXrKFxS1xtyoIT/RYCYC40+2UHQq0ozXf86dzX2toQm0/UpuC
	 f2TQZuSTLGFt0dWbAJiIoJErdKLPdjhAjxhNiqy4AAPVFkIl4KaSBzM9uKWuH2G+hUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kCOwNaYp2PPCoJW7qacmdXer9lO4lIzCQkzm2X50ntc=;
	b=fkwjdYiMu0mMeUG2Gpzr/+v+oeTWuXefoaKdyg4Ksn1BhTZryupsQZaeq60dL/xcZ+rB
	 iBP4MUNX2Slcxv+SnLZsohyPVifps1x51K296ldK7y5wd5RdOZftWu10SJ7NquMtq7mBa
	 ChrQDs0SQWd8EURepeCzgPEhvLcMAVfP1aXL1H2BuJhnHMEuewxpyBiZMQvrOM7KHHqvs
	 jXvD+GF3N2xJWUqI5qknecjN0ua3mUClsZ2DdNwQuZ7FlaglPM7PiVXSv5nxIlVZgUteN
	 VzirMeTdYNpMpFbxAz30m+j+7CAX/D658ZQLB9/Jdrvk7SGVc2aP8NJvJvLxS0ARiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYz6wj0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F468606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 11:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYz6wj0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1092F1F0093B;
	Fri, 11 Dec 2026 11:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987441;
	bh=kCOwNaYp2PPCoJW7qacmdXer9lO4lIzCQkzm2X50ntc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EYz6wj0enKzziRgke7/Glw3q1B2/2AgittyafMa/y6/zLHynp84xViqwbVrfJFUG3
	 yvoyb+kiqkigKdmzut/SXJxit16/j2l57VM1v4lxlLcfB2gYdEOWOrcMbrWASb87Zd
	 sna/w670CoCFkG1HXkYfH347AKxNlbUIZtPhrMibllKUuR/sHTGydMs3Xqlc7OXr7P
	 9KLm0EW8fDOuJMbcl9iJWkew0VwNRRtxC14QNaneqkemiOz82QE9N1g/uPsTWR4uU+
	 w1qLTk8f1+rbxuAgQqszoHIh8Et/TweJdgiMdGyjhtb9RpmLZpoCzdZoaEABoj7f18
	 SdcJ+TP+JG6fQ==
Message-ID: <sashiko-outbox-263230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 11:10:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: race between stmmac_set_rx_mode_async() and
  stmmac_suspend()
--

commit 093a4db61e277d9818a81927224d58de8c31ac13
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

net: stmmac: implement ndo_set_rx_mode_async callback

This commit switches stmmac from ndo_set_rx_mode() to
ndo_set_rx_mode_async() so the driver can block PHY RXC clock-stop around
filter updates, and exports netif_rx_mode_sync() for the stmmac selftests.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15a3fa41879c2..e9eda9235b241 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -6329,23 +6329,30 @@ static void stmmac_tx_timeout(struct net_device *=
dev, unsigned int txqueue)
>  	stmmac_global_err(priv);
>  }
> =20
> -/**
> - *  stmmac_set_rx_mode - entry point for multicast addressing
> - *  @dev : pointer to the device structure
> - *  Description:
> - *  This function is a driver entry point which gets called by the kernel
> - *  whenever multicast addresses must be enabled/disabled.
> - *  Return value:
> - *  void.
> - *
> - *  FIXME: This may need RXC to be running, but it may be called with BH
> - *  disabled, which means we can't call phylink_rx_clk_stop*().
> - */
> +static int stmmac_set_rx_mode_async(struct net_device *dev,
> +				    struct netdev_hw_addr_list *uc,
> +				    struct netdev_hw_addr_list *mc)
> +{
> +	struct stmmac_priv *priv =3D netdev_priv(dev);
> +
> +	phylink_rx_clk_stop_block(priv->phylink);
> +	stmmac_set_filter(priv, priv->hw, dev, uc, mc);
> +	phylink_rx_clk_stop_unblock(priv->phylink);
> +
> +	return 0;
> +}

[Severity: Medium]
Can stmmac_set_rx_mode_async() race with stmmac_suspend() and access the MAC
and MDIO bus after suspend has torn down the hardware?

netdev_work runs on the unfreezable system_wq under rtnl_lock(), and
stmmac_set_rx_mode_async() does not take priv->lock.  stmmac_suspend() holds
only priv->lock while detaching the netdev, powering down SerDes, disabling
the MAC (or entering PMT), and selecting sleep pinctrl state, acquiring
rtnl_lock() only afterwards for phylink_suspend().

CPU0 (kworker)                        CPU1 (suspend)
netdev_work_proc()
  rtnl_lock()
  netif_device_present() -> true
  stmmac_set_rx_mode_async()
    phylink_rx_clk_stop_block()
      /* sleeps in MDIO */
                                      stmmac_suspend()
                                        mutex_lock(&priv->lock)
                                        netif_device_detach()
                                        stmmac_legacy_serdes_power_down()
                                        stmmac_mac_set(..., false)
                                        pinctrl_pm_select_sleep_state()
                                        mutex_unlock(&priv->lock)
                                        rtnl_lock()  /* blocks */
    stmmac_set_filter()  <-- MAC disabled / sleep pinctrl
    phylink_rx_clk_stop_unblock()  <-- MDIO in sleep state

When stmmac_set_rx_mode_async() resumes, phylink_rx_clk_stop_unblock() issu=
es
MDIO transactions while the pins are in sleep state, which can fail and lea=
ve
the PHY EEE RXC clock-stop state out of sync with phylink's
mac_rx_clk_stop_blocked counter.  stmmac_set_filter() also writes MAC filter
registers after SerDes and MAC power-down (and on DWMAC100 races a
read-modify-write of MAC_CONTROL against stmmac_mac_set()).

Holding rtnl_lock() across the hardware teardown in stmmac_suspend(), as
stmmac_resume() already does, would serialize it with netdev_work_proc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-stmmac-rxc=
-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com?part=3D1

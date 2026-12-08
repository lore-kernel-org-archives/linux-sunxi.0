Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724145;
	b=OTnBoh+vWF4X3fwngWh88DU0AwLTcfOuQboqCLgiXxXaa48w3GemmBCVLA8PjZtYO+pI
	 0QLOj4ZnGIzj3DyDtICaIfaqd2/kE6F/Ue4ziG2bl6wQv8VOK7kZrkI2XIJ5YkXp1Qrjc
	 mlHCSmr+IEoPOH9sHmjLYINNbPEXxD5Q5A9EqRVCkxSaoT+yeLpsgv0xhkoHLZBMSqMZ8
	 X4gOYAdCqEdI1M5ahoG/Nw7HXWoD1zROemvcZfCa9vNQtO73kma4iv+6/t9mHGXCmj0k5
	 xcrvBx5pkiCE/xNGfB+Cq+pmSFK2IfbCkWmSgDS1zMh9py6ZP85W6B16BPcQ5kldf2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3kAK3NFR35AB8vgDh2MFGRsnY2M6jXfaMi9dQlGkSlw=;
	b=qVn6pmOdnfKnGPny52/uvlQXjOK0+z4xv9MYcaecVsdIIMfMeF36lEJ2lCzV7UyYjuZv
	 dhhQ7FMPb8l7coH54fT+9xiF8R5zIKrwVvaoTq5iVEoiWC7yh6oJUOaqpNaeRJ8cjyiN/
	 GwZHh7i17vE4Jj1LKxBUpgdRWqgdSaORRXb/TNTc/AuQmLf6TZx4HIW4qR8YXc39esX7H
	 Ft9fs60RekezMQD1GNDK5bJjSc+kKv8y592yXXLN2E8kmmdFT6/d8SXtiRye6Wh9up/2t
	 M/mjLtokS3x2TaJMDGvFVxk4earwQ6yauAPpboKUETDUkZIV752GSvPT7apty76etkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxV0DOd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D380606A31D
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 10:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxV0DOd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0661F0092B;
	Tue,  8 Dec 2026 10:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724144;
	bh=3kAK3NFR35AB8vgDh2MFGRsnY2M6jXfaMi9dQlGkSlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nxV0DOd01qGfUJJ1IBNXBwPC7MTBJWtwIxjBu3JPjgEp5daJVqhsD/jcXHDRZ6xiU
	 6UAkFRUgQqa0C+F//cpP3QTpcQW5/2X1iQuqBzTvkGNWRIoMQEHLJFaLikGktMXDlj
	 pa7n/9oZFdB86RD3Im8vuu2obXZ6Hk0ul/hsykQ6h41ICzC6zpUBX0ffs7N6MvuTnT
	 7ioZ21kT1KRC1m6lUoAp+rB4k0OqhyH8+bSqxVAVrtXOQdsu7WPt86DHkAaZpINkNq
	 Ng1o+NOXiU9iWsgGGvsSCq9rVYxYpsfCjtBcE7bPH/dtiHJoN35Lh2bvoH50bOL1uL
	 RsAT0GvcolwFA==
Message-ID: <sashiko-outbox-256133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:02:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: stmmac: ndo_set_rx_mode_async breaks ethtool MAC filter
  selftests
- [Low] net: stmmac: inaccurate Fixes trailer citing commit 4218647d4556
--

commit d0485ef3e149aece51a222a79cb917aa9a28e305
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> net: stmmac: implement ndo_set_rx_mode_async callback
>
> The DesignWare MAC requires the receive clock to be running when the MAC
> address and multicast hash filter registers are written. When EEE LPI is
> active the PHY may stop RXC, and a filter update issued while RXC is
> stopped can be lost, leaving the hardware filter out of sync with the
> software address lists.
>
> ndo_set_rx_mode() runs with bottom halves disabled, so it cannot use
> phylink_rx_clk_stop_block() to keep RXC running across those register
> writes (see the FIXME in stmmac_set_rx_mode()).
>
> Switch the driver to ndo_set_rx_mode_async(), which runs in process
> context under RTNL. The callback blocks PHY RXC clock-stop while it
> programs the filter. Pass the unicast/multicast snapshots supplied by the
> core through the mac set_filter op, so the implementations no longer walk
> the live address lists without netif_addr_lock held.
>
> Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> callers; it now takes netif_addr_lock_bh() while programming the filter
> and blocks RXC clock-stop around it too.
>
> Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support=
")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[Severity: Low]
Is the Fixes tag citing 4218647d4556 ("net: stmmac: convert to phylink
managed EEE support") accurate here?

That commit only migrated the existing phy_eee_rx_clock_stop() call to
phylink_config.eee_rx_clk_stop_enable; PHY RXC clock-stop during LPI was
already enabled since d765955d2ae0 ("stmmac: add the Energy Efficient
Ethernet support").

In addition, this patch depends on ndo_set_rx_mode_async from 3554b4345d85
("net: introduce ndo_set_rx_mode_async and netdev_rx_mode_work"), which is
absent from older stable trees.  Dropping the Fixes tag would avoid queuing
broken automated stable backports.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index b3524d46863da..3a00e4a01394f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -7582,7 +7589,7 @@ static const struct net_device_ops stmmac_netdev_op=
s =3D {
>  	.ndo_change_mtu =3D stmmac_change_mtu,
>  	.ndo_fix_features =3D stmmac_fix_features,
>  	.ndo_set_features =3D stmmac_set_features,
> -	.ndo_set_rx_mode =3D stmmac_set_rx_mode,
> +	.ndo_set_rx_mode_async =3D stmmac_set_rx_mode_async,
>  	.ndo_tx_timeout =3D stmmac_tx_timeout,
>  	.ndo_eth_ioctl =3D stmmac_ioctl,
>  	.ndo_get_stats64 =3D stmmac_get_stats64,

[Severity: Medium]
Does switching to ndo_set_rx_mode_async break the ethtool MAC filter
selftests?

With ndo_set_rx_mode_async set, __dev_set_rx_mode() defers filter updates to
netdev_work instead of programming the hardware synchronously.  When running
ethtool -t, __dev_ethtool() holds rtnl_lock() across stmmac_selftest_run(),
so netdev_work_proc() blocks on rtnl_lock() until the selftests return.

Because stmmac_set_rx_mode_async() cannot run under rtnl_lock(),
dev_mc_add() and dev_uc_add() in stmmac_test_hfilt(), stmmac_test_pfilt(),
stmmac_test_mcfilt(), and stmmac_test_ucfilt() never reach the hardware
before __stmmac_test_loopback() runs, so all four fail with -ETIMEDOUT.

The cleanup deletions and dev_mc_add() in stmmac_test_flowctrl() are also
deferred until rtnl_lock() is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-stmmac-rxc=
-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com?part=3D1

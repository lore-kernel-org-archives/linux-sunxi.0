Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724145;
	b=o/PdSjx1sJpfPCX3Np942BV2svuklEYZb3557fVRskk3PeCug5mkxgJsvsWWX79vEg53
	 xNrhx1xWCu/0qOJz1xCSeqdeQeblBqF4XT4zoUpJ5O1ayFpTNc6a0TQvr2Hic7Il55LkE
	 pGrw8TEU0m9WMYDTnI1E9UKALZqWtZ7PNHRGCArwLceo9yHx4pimuqntcri2JaPPaLQJg
	 RqgGSK6GF6OgkIQ2zdQW5dC/3SD5SZ9LO4M9nZp6ycK7oQPVc/nORA0ePzIVZAx0JQ2Rn
	 8nvsySdcy8mszIQ0va2HeJTGHKUCvqZxODVY3ILHWgb1E1GIGlqqj0LjRT+Nt9pRZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FtD7xFN/xaSIn3HO8OawzQCrVfiF12ZOMRhhZp1tdM8=;
	b=bAekIbO5KwSd6DeLaZBz/91KRy6kYogFh4y6CPDpmlfXGTcx1Wp6mO6YO0o9LAQZkg0T
	 Ig5LonXklbLRdn3kzuuVppGnlHKm+wh4Wlpp5+FExW5k/K0M46hA+ge8YS5QHdKbuBfP7
	 NdDZZnOpVoZ2Qf9M6TGLl0C29ozB9aRsFE4FN4A3rwHo9fiEslt7E28VT4ibRA0tb6/mz
	 HoZNkxnrRsOHfk+VOhG9YzVEvEHugwn9FWZ3aEF4Wk/EN9/jYmkJtybm7QyeQM1PxqteW
	 fbt5wrhihkOfDlFwki9x/w1/Hs0xbPdhfl5C7K684KXXA2/CuPxjLkMeMly76tuPk5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mZhuj/sX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E4E606A31D
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 10:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZhuj/sX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5541F00A04;
	Tue,  8 Dec 2026 10:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724145;
	bh=FtD7xFN/xaSIn3HO8OawzQCrVfiF12ZOMRhhZp1tdM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mZhuj/sXeygVOIWPqjFBcLzPrjJnM6HKFstj9tDR5JJ3P+vLnZPvoiy/6ZNY+9lQP
	 7/ACkbZNhwTPFk9B1KBXbMRvxEYT6WX5KQT+zl2qM03l1nGYptjc4EHW/Wjr/kMEka
	 asXInGGyOgIik039RzbWnJzaRiJBgpmYTtM7XEaewMkJ4stCbUK2yaxJSrKiVnsyr7
	 kKrh9alw2Bj68xTIhBuq6wOp0/pIswbcXGzJ9TPco5ymO2VN8NPemLmqI+iJ6RCEBJ
	 I84Anqoy/d7/a7WvIkkcPYCuEQvlHJCwoyTg1p3qCRm5qcpEGAYj4UCyJIsJK2L39y
	 MD9sbWbUP3O1A==
Message-ID: <sashiko-outbox-256134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: keep RXC running while
 accessing VLAN registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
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
- [Medium] net: stmmac: VLAN RXC guards inert due to
  stmmac_phylink_setup() workaround
- [Low] net: stmmac: Fixes trailer cites wrong commit 4218647d4556
--

commit e3d5e27cbbc5b4d6acaf50524ce23c0bf6c5eda7
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> net: stmmac: keep RXC running while accessing VLAN registers
>
> The DesignWare MAC needs the receive clock to be running when the VLAN
> filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
> MAC_VLAN_Tag) are accessed. The PHY may stop RXC during EEE LPI, so a
> VLAN add or delete issued at that point can time out and leave the
> hardware filter out of sync with the software VLAN state.
>
> The VLAN callbacks were left unguarded (with FIXME comments) because of
> the assumption that they could not sleep. They are in fact invoked in
> process context under RTNL - both vlan_vid_add()/vlan_vid_del() and the
> NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO notifiers hold RTNL - so the
> PHY RXC clock-stop can be blocked there with
> phylink_rx_clk_stop_block()/unblock().
>
> Block clock-stop around the VLAN hash update, the per-VID filter
> programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
> from open/resume. Also hold a single block across the whole
> stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
> covered, instead of the two narrow windows around the DMA reset and the
> VLAN mode setup.
>
> Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support=
")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  4218647d4556 ("net: stmmac:
convert to phylink managed EEE support") did not introduce PHY RXC clock-st=
op
or the clock-stop guards modified here.

phylink_rx_clk_stop_block() was added in ddf4bd3f7384 ("net: phylink: add
functions to block/unblock rx clock stop"), and the stmmac guards and VLAN
FIXME comments came from dd557266cf5f ("net: stmmac: block PHY RXC
clock-stop").

Pointing Fixes at that commit directs automated stable backports to kernels
that lack those helpers and stmmac_vlan_restore(), which was added in
bd7ad51253a7 ("net: stmmac: Fix VLAN HW state restore").  Should this cite
dd557266cf5f ("net: stmmac: block PHY RXC clock-stop"), or drop Fixes?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 3a00e4a01394f..ed60da4d33871 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -7129,12 +7122,14 @@ static int stmmac_vlan_rx_add_vid(struct net_devi=
ce *ndev, __be16 proto, u16 vid)
>  	if (be16_to_cpu(proto) =3D=3D ETH_P_8021AD)
>  		is_svlan =3D true;
> =20
> +	phylink_rx_clk_stop_block(priv->phylink);

[ ... ]

> @@ -7201,10 +7195,12 @@ static void stmmac_vlan_restore(struct stmmac_pri=
v *priv)
>  	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
>  		return;
> =20
> +	phylink_rx_clk_stop_block(priv->phylink);
>  	if (priv->hw->num_vlan)
>  		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
> =20
>  	stmmac_vlan_update(priv, priv->num_svlans);
> +	phylink_rx_clk_stop_unblock(priv->phylink);
>  }

[Severity: Medium]
Are the new phylink_rx_clk_stop_block() guards in the VLAN paths currently
no-ops on the PHY?

When CONFIG_VLAN_8021Q is enabled, __stmmac_dvr_probe() sets
NETIF_F_HW_VLAN_CTAG_RX before stmmac_phylink_setup() runs, where the
workaround from c171e679ee66 ("net: stmmac: Disable EEE RX clock stop when
VLAN is enabled") is still in place:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_phylink_setup() {
	...
	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
		config->eee_rx_clk_stop_enable =3D true;
	...
}

Because config->eee_rx_clk_stop_enable stays false whenever VLAN is enabled,
phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() skip
phy_eee_rx_clock_stop(), leaving EEE RX clock-stop permanently disabled and
the VLAN timeouts described in the commit message unreachable.

When CONFIG_VLAN_8021Q is disabled, the VLAN callbacks are unreachable and
stmmac_vlan_restore() returns early.

Should the stmmac_phylink_setup() workaround be removed once remaining
RXC-dependent paths (such as stmmac_set_rxfh() and tc_config_knode()) are
guarded, or should the commit message note that this change is preparatory?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-stmmac-rxc=
-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com?part=3D2

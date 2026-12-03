Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279364;
	b=W78sGKR8c1lb4vtaS6JebLl9oY5QpTMo0Uk3JHlWrgkcWc4mXY6esWvXwaZiBAmrOIu3
	 ImG0tq8NYU4zP3JwXegbp2fdLJOjoa509ho94KSseQ3IZqx553J2Bo693MwM/GpMV6lnC
	 plKhiFaGxgcii0WZwU1T0j/EmhMvfAQ7pEMLIs1FMjO+NEtD4pAyG5fh1uWwvN/vfdvr1
	 c/2IUCVESsYRGwKNgVWHkK9B4CCc0FxdYFkUzh8UFb7zFLDwNzpaa+GTAtQnxTCcyI3ct
	 JvYIT+mg5wnAroDTtJ+j5Pp61pEUtJkuYPKxQXCcGG/jbN83yzWI/nZi6dMoW5cn70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dFDYU29onZTF70edmCFZsY8Lu+g4/gmxnLM6o2i4fK0=;
	b=PifcW8n602jnwgR0g490GpO8lOojcVA0CWFcTVhjVk4/+FW2EfDB0js7PNoWkTILOUUK
	 I5J2PcpcgpPUF+hKFiP4mUPhZ3kV8iRrBhp9MTzgZw66mrBfx5sd6nCbrssl3KnJKBMff
	 GtnvrUS6d+60t9NeiRaeD9IB92HS5rPpKrqrcMq6B7NzhfvyZV7FdYFwC/rsxO5bqZgDP
	 xTJ7jTwISrFUj8Mg4d2Z/+GfC06b1QFfG96m+Qu4mZ6AlyZpcfaADFWLheSrKVnCpkcNV
	 5L7uavu0bw20oXu3wNlnHEc+zMYBQWA7cCmLRj8W/h3YA6pk8bpKbRlZvXKnVKfv6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwJmWElU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB297606A322
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 06:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwJmWElU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415DC1F000C1;
	Thu,  3 Dec 2026 06:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796279364;
	bh=dFDYU29onZTF70edmCFZsY8Lu+g4/gmxnLM6o2i4fK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bwJmWElUL+8+OtX0CbJ2DL/JrGIDHWp7lpJ7/xFnX2NOUg9L4t26kNeaFcear9Csg
	 gwaGe0GngzFKvcQ2NxRf632fAVDz6oRjA+WU55gCNlXZamRwlqGy+vpKYlelX1O3Ys
	 hj+V5x2yYbQWzwWDpwnd9UBOahHR/X5ZcbMOF+3kPfmGYmxD2zOMXc2d4fQfvw1xBv
	 VlaKqMwWxpOXZPfkVTok40n3FfguJcaTcwfT+GsuTu6WTpUnLf0Yk67GUeG7CcSlA0
	 NLNSkmfzJeM0M2XVCmWCBBNDn1109o/7cy5h/MXGMSXjkqijc7hXt5prrSPUmA5ODW
	 NzstFD0pjAJow==
Message-ID: <sashiko-outbox-247233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 4/4] net: stmmac: dwmac-sun8i: support
 ethtool rx-all
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-4-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
 <20261201-submit-sun8i-rxall-v1-v3-4-01aa6280e6ae@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:29:23 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: dwmac-sun8i: EMAC_RX_CTL1 RMW race in
  sun8i_dwmac_set_rx_all()
--

commit 39ced794d174f2d3a44a86ff63330a2f1a439467
Author: James Hilliard <james.hilliard1@gmail.com>

net: stmmac: dwmac-sun8i: support ethtool rx-all

This commit adds NETIF_F_RXALL support for dwmac-sun8i by controlling
EMAC_RX_RUNT_FRM in EMAC_RX_CTL1 and returning rx_error_frame | csum_none
for runt and wire-errored frames.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 8377dc7985377..c1c5ab38022ac 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -655,7 +656,21 @@ static void sun8i_dwmac_core_init(struct mac_device_=
info *hw,
>  	writel(v, ioaddr + EMAC_BASIC_CTL1);
> =20
>  	/* Forward checksum failures to software before starting RX. */
> -	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
> +	v =3D EMAC_RX_ERR_FRM;
> +	if (dev->features & NETIF_F_RXALL)
> +		v |=3D EMAC_RX_RUNT_FRM;
> +	writel(v, ioaddr + EMAC_RX_CTL1);
> +}
> +
> +static void sun8i_dwmac_set_rx_all(struct stmmac_priv *priv, bool enable)
> +{
> +	u32 v =3D readl(priv->ioaddr + EMAC_RX_CTL1);
> +
> +	if (enable)
> +		v |=3D EMAC_RX_RUNT_FRM;
> +	else
> +		v &=3D ~EMAC_RX_RUNT_FRM;
> +	writel(v, priv->ioaddr + EMAC_RX_CTL1);
>  }

[Severity: Medium]
Can sun8i_dwmac_set_rx_all() race with sun8i_dwmac_flow_ctrl() on
EMAC_RX_CTL1?

stmmac_set_features() calls set_rx_all() under rtnl_lock(), whereas
sun8i_dwmac_flow_ctrl() also updates EMAC_RX_CTL1 from phylink_resolve()
workqueue context under pl->state_mutex without holding rtnl_lock():

drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c:sun8i_dwmac_flow_ctrl() {
    ...
	v =3D readl(ioaddr + EMAC_RX_CTL1);
	v &=3D ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
	       EMAC_RX_FLOW_CTL_TH_DEACT);
	if (fc & FLOW_TX)
		v |=3D EMAC_RX_FIFO_FLOW_CTL |
		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
				EMAC_RX_FLOW_CTL_TH_2K) |
		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
				EMAC_RX_FLOW_CTL_TH_4K);
	writel(v, ioaddr + EMAC_RX_CTL1);
    ...
}

If an ethtool rx-all toggle overlaps with link-up resolution, the two
read-modify-write sequences can interleave:

CPU0                                  CPU1 (kworker)
stmmac_set_features()                 phylink_resolve()
  sun8i_dwmac_set_rx_all()              ...
    v =3D readl(... + EMAC_RX_CTL1)         stmmac_mac_link_up()
                                            ...
                                              sun8i_dwmac_flow_ctrl()
                                                v =3D readl(... + EMAC_RX_C=
TL1)
                                                v |=3D EMAC_RX_FIFO_FLOW_CT=
L...
                                                writel(v, ... + EMAC_RX_CTL=
1)
    v |=3D EMAC_RX_RUNT_FRM
    writel(v, ... + EMAC_RX_CTL1)  <-- overwrites flow control bits

Depending on which write finishes last, either the RX FIFO flow-control
settings or EMAC_RX_RUNT_FRM is lost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-submit-sun=
8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com?part=3D4

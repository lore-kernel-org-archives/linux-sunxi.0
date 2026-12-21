Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821970;
	b=n9ZPIzT7MWrdEaGfqrHuwgeElQe2Ue10pz1gR1uFmQn+YtC8sgS00vSty5BrzTDeMDtN
	 hMN2jpuVU2EnUaGM+Xzvrt6rlYkMmhvBA7Iv5nRNfXzf+jPKhRLdXx2YIKhvXrGqMIbSl
	 CdNAeIiaoJ6GtpJKTNfS7MKU+3pEv7TgaOu6cs/az9a2IxWvPP2/5arftZ8MtCF7wx2Zd
	 L8bsV1N78KphOso0fwm4kYqjuUlIEyuhA1RZzBsG5kcSrcWNcRZymujmvwYTlgrz/j0JH
	 3EBOIWMJsEPivpy7I0Rm4Ck/4AIJPyYhS6jmlQu8a0wbfUHOCrWqwDiMlx8VIaGgZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W7JDpGOdNKp2Dwp26DOWYgo7VPmsk5N0Khk4dqXS1O0=;
	b=OZRHMxoEHUsABF9a2iuPavpOwbUvTTJWkhMU2DdodZt30QMSJ9II8uOivi5B+BVpSJ1u
	 Mcm/rkPWV/+N17xnYRybEYkPd4zUIMDiSgT3wKcmQIc+g4CIU1/riD9UN572lQcnqNxKK
	 2LOxGjiujOEueCDXS+VWZXuY7e1ZNc4skLqOyJ+ByMavMnm5oK9SoQW9Hdgkt5uhaSB6h
	 4nkmWcNLRyHClwarIKZpBztqO2oMdgwKCqM/szNJaFHvJpB+lYmFAgrDmayUE5xll1hZL
	 LvcFhMyyckzjXPGqwDhosOc8g7r/0PAGlk5fLDfice5qq2ilwsHSnDCWfWvpgHjcTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmr8tN0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37F0606A333
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 02:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmr8tN0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2C61F000DA;
	Mon, 21 Dec 2026 02:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821969;
	bh=W7JDpGOdNKp2Dwp26DOWYgo7VPmsk5N0Khk4dqXS1O0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dmr8tN0AEJv2hm9fiF7Xxb5TW90UMyIRPJnlzch8A0l52TrBV36T9BTlNUKGiTaE0
	 aeifj6UgwdluIH6LWYKVVULE1MLNMnARntohe+dEdjJ4HgwJ8HMPLVvqArO0oQ90Sy
	 7BgJhX7mZrwC+3dE19vlF9RNbS8oruyRDVMR3UGJ4Hur8Yjo6WQmKgNmTNf08/8aio
	 AayNzzW3WNbPaWOomv2DZcVdSAG+NrbhO7nkASOh0PWKfYx3s9QFn0jIBIIHfPX5jr
	 DbO+NXGZI6euv+nDLp30m8X0qjrMqjn0Uyf7luqurdOV5GVc/vzuF4i6Y1/HbIQas6
	 U8GIXab1qqHNA==
Message-ID: <sashiko-outbox-280884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 6/7] net: stmmac: add common RXALL handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
 <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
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
Date: Mon, 21 Dec 2026 02:59:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: stmmac_resume() races with stmmac_set_features()
  RXALL update
--

commit 9c35cc5a7302a6ee73bc3b8c3d44af024958f293
Author: James Hilliard <james.hilliard1@gmail.com>

net: stmmac: add common RXALL handling

This commit adds common NETIF_F_RXALL support to stmmac, delivering complete
frames with wire errors when RXALL is enabled without trusting their checks=
um
or counting them as good packets. It also advertises NETIF_F_RXALL and
programs it via a new set_rx_all MAC callback.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index d36b0fae80253..5506cc2b9718a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -6494,6 +6507,9 @@ static int stmmac_set_features(struct net_device *n=
etdev,
>  		priv->hw->hw_vlan_en =3D false;
> =20
>  	phylink_rx_clk_stop_block(priv->phylink);
> +	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
> +	    netif_running(netdev) && netif_device_present(netdev))
> +		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
>  	stmmac_set_hw_vlan_mode(priv, priv->hw);
>  	phylink_rx_clk_stop_unblock(priv->phylink);

[Severity: Medium]
Can this netif_device_present() guard drop a NETIF_F_RXALL update during
stmmac_resume()?

CPU0                            CPU1
stmmac_resume()
  rtnl_lock()
  stmmac_hw_setup()
    ... -> stmmac_core_init()
  rtnl_unlock()
                                rtnl_lock()
                                __netdev_update_features()
                                  stmmac_set_features()
                                    netif_device_present() =3D=3D false
                                    /* skips stmmac_set_rx_all() */
                                  dev->features =3D features  <-- out of sy=
nc
                                rtnl_unlock()
  netif_device_attach(ndev)

stmmac_resume() releases rtnl_lock() before calling netif_device_attach().
If a feature update runs in that window, stmmac_set_features() skips
stmmac_set_rx_all() and returns 0, leaving dev->features out of sync with
the MAC hardware until the interface is reopened or RXALL is toggled again.

Calling netif_device_attach(ndev) before rtnl_unlock() in stmmac_resume()
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-sun=
8i-rxall-v1-v7-0-7caa457267d8@gmail.com?part=3D6

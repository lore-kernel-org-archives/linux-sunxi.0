Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417998;
	b=A3bC+S9t7Gn+04sSsZKlG2yYeldCHdxugBBvk0qFWMMP+QUySBtMUTZ9Yjhjvo61P8FC
	 JVMUA6xex0SMlN9NNspy+crn/q7Jn/ijkHpSo7VOcK2FcGZkGhsT+/9DEnRYmHfF+rRk4
	 YADzQcpAkYpsQbLQoG0Ejtg5VZ4BKIZTcvno3S9ZKjJc17d8F/pZL5bLhYfizfE7dbw13
	 LWABP6G/nYVbNvrevhWSMQQt8Y/q4ATMeWrhoAX7QUIcw08YR34TgMIjOk2sNu9RG7VEu
	 82jAFln5sgKjWG74k8fGdLaCK+FRwXPXWf8tGhAU8yun7D8Vghpc0z2tkiYzcj39BMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Ie6x7bSoYx/WF+ZvasiLAe52o3grpVfYd7wEunTILg=;
	b=USIW4gTYDXtQ13rTz6tcg8MSCP2Ui8cRY1DTe0cRVZAp6prlloAcCJ9gH5kQSQOrJR6v
	 EfJ96u45/1s7QdE9JS+qS/TPM6TOv7SwmFTsxZk8B63GXz3aBKMYzIOiOczugoS3dUjdo
	 S14WVPiyyc798ObUqcLKqEzwuRlIROHXh8hghnUODRC+/+Z6/Vnt+2kGPDGYW+aOotQ1X
	 7sPYWAgEDHy+xaO/JWKjnUmFXah1bTKQPiHWZc6tAExR9Uqq+kBXr3Q3U3Gzr7uIiRWQD
	 4iyrXvhrJjnTWsmLiiYBk2n2BsisO4JFdtHaIArpPUzDJ0SSqxDDTr5r8sPUctxiU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BN/JX2+5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE30A606A31F
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 10:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN/JX2+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F93D1F01565;
	Wed, 16 Dec 2026 10:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417998;
	bh=7Ie6x7bSoYx/WF+ZvasiLAe52o3grpVfYd7wEunTILg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BN/JX2+5jyN3scxuovlXv+0KE00cSLshMufoM99sv2RdCR3kj35qqhXo4gC45+y1a
	 8tWtlmzMPF4vDuI5vFBGxWJR+MkofKY3c3YfQdMlke+t+OtQsOqMQ973fsw/M+3Wxj
	 U8hBoXZV3BXXy/7Qm26EqpkgsQyerir4mVEt1hT6AtCr4m7pDIm9lgJRO/s8I5ESHX
	 5H3Mw3gTb4vBVShSwBr2vftSGpvMjt83Gx8nmsNUVZ+5wKfRBbOwZfvPN/zPX/Z2IA
	 uO9Ie/M8COM/Uw5thmb/Lh6j798rNT6zl+TSBiTHcx1bfn6VE+Yj1STYitKZBq/2eX
	 WK+cGVaMss3Cg==
Message-ID: <sashiko-outbox-272787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 3/3] net: stmmac: keep RXC running while
 accessing VLAN registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Bianconi" <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 10:46:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: stmmac: stmmac_hw_setup() returns stale non-zero ret on
  success
--

commit 9a8a594b18f463188717b0685df32087703c955e
Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

net: stmmac: keep RXC running while accessing VLAN registers

This commit keeps the PHY receive clock running across the entire
stmmac_hw_setup() path and around the VLAN filter add, kill, and restore
callbacks.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 38d34d6d47d87..951ff618d1a90 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -3862,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
> =20
>  	/* Start the ball rolling... */
>  	stmmac_start_all_dma(priv);
> -
> -	phylink_rx_clk_stop_block(priv->phylink);
>  	stmmac_set_hw_vlan_mode(priv, priv->hw);
> +clk_unblock:
>  	phylink_rx_clk_stop_unblock(priv->phylink);
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Low]
Can stmmac_hw_setup() now return 1 instead of 0 on success?

Earlier in stmmac_hw_setup(), ret is overwritten by
stmmac_rx_ipc(priv, priv->hw), which returns 1 when RX IPC checksum offload
is enabled (for example in dwmac4_rx_ipc_enable()), and ret is never reset
to 0 before reaching clk_unblock.

Current callers (__stmmac_open() and stmmac_resume()) check ret < 0 so this
is masked today, but it breaks the 0-on-success return contract for any
caller checking if (ret).  Setting ret =3D 0 before clk_unblock or using a
separate variable for stmmac_rx_ipc() would preserve the 0 return value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-stmmac-rxc=
-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com?part=3D3

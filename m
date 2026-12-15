Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356352;
	b=yOsJbHkf7hb+HIwtKmvRiJvKmeev5/7uT3Xkz6Bbu5q6SwiGvfu8O0IEd+OIDCO+O0Wb
	 4ep6jx+WdDo04+FiQ/xwTxS9uANXRUenZGicLgOoJuZ87UdpR1Q0vbEU0GnxrPN8sniZE
	 Q2sblDTB4D8xZLFMwXtc3nu4pLl5Po+k/SFjV8jwMg7FCGEFQxO1LThpaYEpV/PhIbAex
	 6USyJ/Sxis5mzE0SFB7xvcEB53cSOzZPD5xa0mJ4/OT5T8fKQNRZQqFfd6x4anRLOg5fR
	 Zc+9yZtiy4+l1Lh5j4hiB2HRETkTyKnm9Rw8+OrSTmBSMOAczEcA77PDy8EqVM9R21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9SdnXvfvhlKHZG5WMxQAPvQk49NZpPyHP8eytL5cJ8A=;
	b=5hdTu89CfDolhTaE7Q44ZAP2gSNTOUpq4282PcvOtPkds2Gl/CLljD/4A3dG/g6ISeiX
	 8N1kBPIRUVy/RJerak9uyHkyIMosT9C/ydZqX+BI044ZaVp3MDhrZ+E5POSEt3BsFZFRk
	 5wo4NacJRz02mDueLOdFWQejI7QR5EQUsWei1fkGDGWS/p1ZdgzTGA1WvvkFL6+ySkX6S
	 SzUbl1DneJjbe7KFgGFd4OToRCM2jfSYhU9y0immAc36ckGqaxeQPh36JuXaAoP7Dm1fq
	 /I1ospQhj3A8yO4WwH4/zdgB1+t7nJ07HNSMJ3wlmLYLaptKvlxDwbZW/gUxI97+2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLqUZjV0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7D606A31D
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 17:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLqUZjV0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870881F01565;
	Tue, 15 Dec 2026 17:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356352;
	bh=9SdnXvfvhlKHZG5WMxQAPvQk49NZpPyHP8eytL5cJ8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KLqUZjV0PxZ54vMQlreQ9LCFXMo2B3KH1uRL6zzYxRh/QKd09Fj37eU0w+DOQBHXv
	 7h/rhnIKYhHYT+FYncoqE2IaYxAmWBezLio4YGKQYnQjKMBsSVCRAJgmLOi2sFxCrf
	 kVyH7HXBHHK5437piXfxYRKoPqjhdVxDfs4Zj42W66jqzvftAD/rWgVhEj5RkQ+gMW
	 eum12iH733k7AtW+/t+KLHAn+n8k3k071mR0rxZGCTosRpInDCITMpHE7P+rjJ0HGP
	 e6+zXc8ESMe4QyvT/5UFFZr9WKYE4qtls00uss4aRCxBbr6VQwAQqA0b2+sVuBfQnH
	 e/+3Gc2Cpe5Dw==
Message-ID: <sashiko-outbox-271175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 4/6] net: stmmac: Resume TX DMA after underflow in
 stmmac_bump_dma_threshold()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261214173815.1457826-5-wens@kernel.org>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-5-wens@kernel.org>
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
Date: Tue, 15 Dec 2026 17:39:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: TX DMA resumed before enh_desc_get_tx_status()
  flushes TX FIFO
--

commit 23cbef9a04b4a597b5bdac8cf3e01c959cd1772f
Author: Chen-Yu Tsai <wens@kernel.org>

net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()

This commit calls stmmac_enable_dma_transmission() at the end of
stmmac_bump_dma_threshold(), including when the TX threshold has already
reached its maximum, to resume TX DMA after a TX FIFO underflow.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index c40a4484c6c24..89ea9b443260f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -2830,7 +2830,7 @@ static void stmmac_bump_dma_threshold(struct stmmac=
_priv *priv, u32 chan)
>  	u32 thresh =3D priv->tx_threshold[chan];
> =20
>  	if (unlikely(thresh =3D=3D SF_DMA_MODE) || thresh > 256)
> -		return;
> +		goto resume;
> =20
>  	thresh +=3D 64;
> =20
> @@ -2840,6 +2840,13 @@ static void stmmac_bump_dma_threshold(struct stmma=
c_priv *priv, u32 chan)
>  		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
> =20
>  	priv->tx_threshold[chan] =3D thresh;
> +
> +resume:
> +	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
> +	 * sun8i EMAC until a transmit poll demand is issued after clearing
> +	 * the underflow status bit.
> +	 */
> +	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
>  }

[Severity: Medium]
Can resuming TX DMA in hard IRQ context cause the later TX FIFO flush in
enh_desc_get_tx_status() to discard subsequent frames?

On legacy DWMAC controllers using enhanced descriptors, a TX FIFO
underflow sets ETDES0_UNDERFLOW_ERROR and suspends TX DMA. With this
change, stmmac_bump_dma_threshold() wakes TX DMA before NAPI cleans the
underflowed descriptor:

<hardirq>                             <softirq>
stmmac_dma_interrupt()
  stmmac_napi_check()
  stmmac_bump_dma_threshold()
    stmmac_enable_dma_transmission()
                                      stmmac_tx_clean()
                                        enh_desc_get_tx_status()
                                          dwmac_dma_flush_tx_fifo()
                                            <-- flushes active TX FIFO

Once TX DMA resumes, it starts fetching subsequent queued descriptors
into the TX FIFO. When NAPI later cleans the underflowed descriptor,
dwmac_dma_flush_tx_fifo() sets DMA_CONTROL_FTF, discarding data from
those newly resumed frames and triggering cascading flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214173815.1457=
826-1-wens@kernel.org?part=3D4

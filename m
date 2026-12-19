Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666766;
	b=M1a1wy7FGKXvcSYXSIbIkQ0+ACQF79erLeSqr8RhGpQNtPnaBU8iP1wpCjZT9AI4dKHx
	 XcYNXca/pDd/Fk/KtIR8+JgkkfSOweqQ9ltk0zTLZty2PD+/JkRxmivE2Oe4dBd3kw/Fu
	 pVuLJbxEskw+0xp7kIAXOQJiP/BU2uaNN73hza2FAp4oCIsCI1uS6eHnk1PUajXVaX0L8
	 KEmqdP8i7kTePJNEJsaUMG5HmmJvTSb0V43FaE/KFv8iaDbrXxCr/YM4XTTBxVrTBnhGw
	 6zxEICkdbl7MyB0U5ABUSnZrP82DmiF+tB5w7E1GUrJswqk6DW4ZcKv0SnKdgJuYebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666766;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=eEUpGBHRyddD8fsaCYDN7siyqU64Uz1qFQZl8PBEEkk=;
	b=mbwbYg1+ObBbWu/oMd7XTWJ0Digj8TFZ6knDZdpfuuMgjxdiOjBtJreXwge6PlWoyHxP
	 LU6ZVHfUqKPoQ6WIhERTl2vvC6TyooUJnkIaNTxOIBun+SzjFQujEaf02+Zy9YA2z3AuQ
	 sA7J+k6Vhc3VIbZkL6lXyFnmKDnT1NetfZVOhc/wzH2drkOAmAhMUA31+Gy3l1p7a0jGG
	 7kVE1GEMyTYYXeLM/ulM0COdSQPvstXuwCQ369gNf+WiZHQrJEeElkC8paGsWWNLq0yms
	 EnY4A92QS/MjKGCTk3PAZFr2peXh1HuLxnPQ635zy6IcIk+53UFyCu1VOduHHyef+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="fwUY0/Za";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FD3606A331
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FD3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fwUY0/Za
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EC6FF1A1B44;
	Sat, 19 Dec 2026 07:52:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE27E6088C;
	Sat, 19 Dec 2026 07:52:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 294C1103C1006;
	Sat, 19 Dec 2026 08:52:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797666760; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=eEUpGBHRyddD8fsaCYDN7siyqU64Uz1qFQZl8PBEEkk=;
	b=fwUY0/ZaE3AK7BDfSVNmaS6InXc7Uhb2kwURf5FgH773lHNnhchivmjAXj5/jNHsI043H8
	r4g3lU1GuT2GxAyqYMowOrEAsE2g4VV10ZZZ8aGybKthqTkEDzBliTeZLHMisFdRYQdB8W
	Uj8bG4WdfiNCtlOmaR3OBIygKHARpbJF1G6r1SgfwFe/KTyoLG8eztE02Z1RghLSXXaXZA
	qcUPWs/K5tjeNbmXFfS4QLHytWwZVx7R6QpUtO4xQZBZwR0tcHprT7ygVnZhIEc19UDCyQ
	5H2xzsVvVJ338KtUsOa7s+zicNVqZGjmx8F1HRysfkSiNsqm4v3tXRtbYemmAg==
Message-ID: <d4685214-e006-4250-8e95-98b49ba62aed@bootlin.com>
Date: Sat, 19 Dec 2026 08:52:33 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/6] net: stmmac: Disable TX checksum offload in
 forced threshold DMA mode
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-2-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-2-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 18:38, Chen-Yu Tsai wrote:
> In stmmac_hw_init(), clearing priv->plat->tx_coe when
> priv->plat->force_thresh_dma_mode is set currently lives inside the
> `if (priv->hw_cap_support)` branch. On MAC cores without a hardware DMA
> capability register (such as dwmac-sun8i), platform code sets
> priv->plat->tx_coe = true and stmmac_get_hw_feature() returns an error
> (-EINVAL when .get_hw_feature is not implemented, or -EOPNOTSUPP when
> the register reads zero), so stmmac_get_hw_features() returns 0 and TX
> checksum offload remains enabled even though hardware cannot compute TX
> checksums in threshold DMA mode. Booting an Allwinner H618 board with
> snps,force_thresh_dma_mode broke all outbound TCP/UDP traffic (including
> SSH) due to invalid TX checksums while ICMP still worked.
> 
> Move the force_thresh_dma_mode check outside the
> `if (priv->hw_cap_support)` block so TX checksum offload is always
> disabled in forced threshold DMA mode regardless of whether the core
> exposes a hardware DMA capability register.
> 
> Triggered at runtime while testing snps,force_thresh_dma_mode on
> Allwinner H618 (Orange Pi Zero 3, dwmac-sun8i); drafted with
> Antigravity (AI coding assistant) under the author's direction and
> review, compile-tested with W=1 C=1 on arm and arm64, and
> hardware-tested on Allwinner H616.
> 
> Fixes: a8df35d45800 ("stmmac: hardware TX COE doesn't work when force_thresh_dma_mode is set")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab..c40a4484c6c2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -7604,11 +7604,7 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
>  					ilog2(priv->hw->multicast_filter_bins);
>  		}
>  
> -		/* TXCOE doesn't work in thresh DMA mode */
> -		if (priv->plat->force_thresh_dma_mode)
> -			priv->plat->tx_coe = false;
> -		else
> -			priv->plat->tx_coe = priv->dma_cap.tx_coe;
> +		priv->plat->tx_coe = priv->dma_cap.tx_coe;
>  
>  		/* In case of GMAC4 rx_coe is from HW cap register. */
>  		priv->plat->rx_coe = priv->dma_cap.rx_coe;
> @@ -7623,6 +7619,10 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
>  		dev_info(priv->device, "No HW DMA feature register supported\n");
>  	}
>  
> +	/* TXCOE doesn't work in thresh DMA mode */
> +	if (priv->plat->force_thresh_dma_mode)
> +		priv->plat->tx_coe = false;
> +
>  	if (priv->plat->rx_coe) {
>  		priv->hw->rx_csum = priv->plat->rx_coe;
>  		dev_info(priv->device, "RX Checksum Offload Engine supported\n");


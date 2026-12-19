Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667174;
	b=BFP/n04524v4e0RTvH2r/itUUdpHypx08O18wJl+2pO4ekEKCLbLA0d6gClGliBAekJW
	 t4cqBxEhlfJ4vaqX5utJzygk94jkG6BvDKvmloj02B3WNxli2R+EyMxcAHo2Nict0vzZS
	 iP80CiO4Mppm6EhnAlj6ANFbDCY8GQTxxj2uScIhukfRMUJNy9BfB++hM2wHHxPIrkR5A
	 0cE7LlKBMODhwXPDUoZEbeRAZzuIrIKDQ0Yx7GCvxXlmlvLHtq9Gn/pgZeGiHciT3Q6/z
	 IU23NwmGzYksFOiJV4+wNEJaPIpUZo+lMzjeT6k4bOJVav9l04q6ZD8GO1ujnaIXKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667174;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zEbLnWtHMA2t6w2TJNGiL2TupNnumo31iM0MiuH4GnA=;
	b=nmyiiwjNlwwYEr4Oe5iJf3DCzvXz8KnWMI8Bk4lRNiAkchPE2DgPUK6Ly7aqy/DXRBYn
	 1/NGD6dBkLM2NLl03QVcm8dCFQ6eMKAYsp1BkewN/aGIn+zXTGDYBnQk7EnuiZ2q7oDXm
	 kgCJi77qgSHMLb2isURm7u8jyPWl6EVPPyUHT8bfifO/QjnvpcP2Jvj6+hz0pQSnTkVaP
	 Ai6+seu9WnJgHIylVzQcXKVDkqSZ+s/bLYc/XlA47duXLyniU61izhd9ViyHoHusOR5Hq
	 hf8acsM8KEgiU9FaFYm/Uq3/75dJ2a2fxaI9WG8fUCqp/hcfsQeKyjNZmOvftoVO0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M59zeV0e;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5758606A32F
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5758606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M59zeV0e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 47EB31A1B2E;
	Sat, 19 Dec 2026 07:59:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C4816088C;
	Sat, 19 Dec 2026 07:59:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07DE3103C1006;
	Sat, 19 Dec 2026 08:59:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797667171; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zEbLnWtHMA2t6w2TJNGiL2TupNnumo31iM0MiuH4GnA=;
	b=M59zeV0eKLEHT9uinwdGWeK9uM8lxEWF/HRTD24SUkbLlIGQ1KuxWG3E3W2SH5ZI/2RsJY
	B8znzDnw7e/HiUnnP/WO2lr99PsxpRP+Dh9xRQ5ljzA0vlnxQzx1Vi+flTXLUjJrPrREgR
	W36kUeCVP67XPuqKLICmaliayaXDo65YTzrtNm3F1M1cy5uaaik9JZh7nU7KAVb66+ztv+
	YKex7+NuULXbpDlJ7UbVTLGJG12VnebJEh5kJUgsNloH1yrTWMCTg65+idpA4X5Arqeit0
	5sCzL+Zf5+kqTBB+8sKL7PMt3R2fshkrI8F2c+w60VkG+J0oR+q5TRez1ix6YA==
Message-ID: <9b70b9ea-b4aa-4a95-9078-f29dce0d93a2@bootlin.com>
Date: Sat, 19 Dec 2026 08:59:27 +0100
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
Subject: Re: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX
 underflow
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
 <20261214173815.1457826-7-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-7-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:38, Chen-Yu Tsai wrote:
> In sun8i_dwmac_dma_interrupt(), EMAC_TX_UNDERFLOW_INT returned
> tx_hard_error instead of tx_hard_error_bump_tc (unlike dwmac_lib.c).
> When operating in TX threshold mode, a TX FIFO underflow therefore
> caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
> without ever bumping priv->tx_threshold, leaving TX stuck at the initial
> 64-byte threshold and repeatedly underflowing on multi-descriptor
> frames. In addition, EMAC_TX_UNDERFLOW_INT was left masked in
> EMAC_INT_EN, so underflows without a coalesced TX completion interrupt
> were not serviced promptly.
> 
> Enable EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_dma_init() and return
> tx_hard_error_bump_tc on EMAC_TX_UNDERFLOW_INT (without masking a
> concurrent EMAC_TX_TIMEOUT_INT hard error).
> 
> Triggered during jumbo frame TX threshold-mode testing on Allwinner
> H616 and identified by a coding agent audit; drafted with Antigravity
> (AI coding assistant) under the author's direction and review,
> compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
> Allwinner H616/H618.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details:
> - Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3) booted
>   with snps,force_thresh_dma_mode: verified EMAC_INT_EN = 0x00000111,
>   hardware TX underflows stepping q0_tx_threshold from 64 -> 128 ->
>   192 -> 256 -> 320 (clamping EMAC_TX_CTL1 = 0x40000300) during 32 MiB
>   SHA-256-verified TCP transfers, and zero stmmac_tx_err() calls or TX
>   stalls.
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 7c9ef7bb759f..a6ef64f0be0a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -324,7 +324,8 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
>  static void sun8i_dwmac_dma_init(void __iomem *ioaddr,
>  				 struct stmmac_dma_cfg *dma_cfg)
>  {
> -	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);
> +	writel(EMAC_RX_INT | EMAC_TX_INT | EMAC_TX_UNDERFLOW_INT,
> +	       ioaddr + EMAC_INT_EN);
>  	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
>  }
>  
> @@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
>  	if (v & EMAC_TX_BUF_UA_INT)
>  		x->tx_process_stopped_irq++;
>  
> -	if (v & EMAC_TX_TIMEOUT_INT)
> -		ret |= tx_hard_error;
> -
>  	if (v & EMAC_TX_UNDERFLOW_INT) {
> -		ret |= tx_hard_error;
> +		ret |= tx_hard_error_bump_tc;
>  		x->tx_undeflow_irq++;
>  	}
>  
> +	if (v & EMAC_TX_TIMEOUT_INT) {
> +		ret &= ~tx_hard_error_bump_tc;
> +		ret |= tx_hard_error;
> +	}
> +
>  	if (v & EMAC_TX_EARLY_INT)
>  		x->tx_early_irq++;
>  


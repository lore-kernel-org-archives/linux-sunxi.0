Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666849;
	b=ydDxGt/y1MJvfOXUQutveUFSQ/EBPy/F9wYz+E9lqZ8kpd2QHiql/zNej4qMzQnauABk
	 elh2/fCZn5rH7seYZOaDWyFS1OeOqpmeEUVQjk90XHF2zpjlNXnD2zq7j+Cj6A6Psesm8
	 LkFl+VoklmdZb0Ooupx7M1Uw8K8NZhBxtxXA+OlJrcm1pgn9aE6XaWPoWEeknzTU5DT/Q
	 pk2fGVEQ2RYfP3r6qWcnOb0UiheoArBhMp+nYFlORR2Vfzrfm1PJNyqCU/J69bjpjb3iz
	 rtmnsfvsHfZK0xEtp+w15Nv9FG0nq594wDsDMqkRVXXRomqIYZp18eSfEs1pAwVoNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666849;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=lZ9mtlFBpfcl9e0RDApstL/YIxleeZTyJIywy9tyqaE=;
	b=Ln4VD4U7RLn72hKKglkmiWaYeJXItl3i3XshHw61gkv+QFY9Kmt7aSs1ZtzzgHavBFeb
	 dKdoinW8esGba2mvmqjVtcd1MKGrk9Qb50KA61mu1sP6yosVE7n5c6WlYoh9Ki1hDpPp1
	 NU9EU/uZbbBT4vRYl8D/3wTT75QddIkZSKpwtV0GH0c+GadQSVZDjplNRqCA19f8958vd
	 uANRnxb7HFmll221TN/pYw/8EPTpNHY1KxAVsKCQ8GluIPnuMhZhbVXm4lbgaNO5pO0Pk
	 fa8dU9lw/b/aYo2DfUkswRpvV2s8hSFpViyisQp+y3+UgaHxgklQHYVSkuhCE2Ksx2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="MP/zQXCW";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C65B606A331
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C65B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MP/zQXCW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D5AA64E41A3F;
	Sat, 19 Dec 2026 07:54:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AA3CC6088C;
	Sat, 19 Dec 2026 07:54:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0FCB2103C1006;
	Sat, 19 Dec 2026 08:54:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797666846; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=lZ9mtlFBpfcl9e0RDApstL/YIxleeZTyJIywy9tyqaE=;
	b=MP/zQXCWduf35ZBl3Heh333u1/UZ49WbjxGpLauR2yGGvbrbwo91N4GvGDTOC+Uf+RpuMf
	S64qpgbH9Mu4W0nH19du+yMRz+LYo3WV+HdLon3+a/XP+Ncpbp8XERarb4jtcLRzeDAJm6
	45x7PcZxJ4cbdvHM0gAsIxd0AU7/ux6v3XMMw9UU0YLVea975SpGaK4p6Sjglmz9CaK+Wt
	VyN6ELsedQRKD5U/Bi8gqfOEZVbwV3PH1RRnFvysebs9LR1yTMMSfdYBJIzsEB442tOXgh
	7yAvYyFp3mBYqSTb9sbtYoCGKuoVgkSHRcPBvRl/MyuUz71Zxjv51f9TZEIwsA==
Message-ID: <99f457e0-cdaf-4263-8b80-95f900440edd@bootlin.com>
Date: Sat, 19 Dec 2026 08:54:02 +0100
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
Subject: Re: [PATCH net 2/6] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold
 encoding
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Arun Iyengar <aiyengar1990@gmail.com>, netdev@vger.kernel.org,
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-3-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-3-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:38, Chen-Yu Tsai wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The EMAC RX_CTL1 RX_TH field (bits 5:4) encodes 00 = 64 bytes and
> 01 = 32 bytes (H616 user manual v1.0, 6.5.10; 10 = 96 and 11 = 128 bytes
> as in the driver). The driver has the first two swapped.
> 
> The values are only used in RX threshold mode, which stmmac selects only
> when the snps,force_thresh_dma_mode property is set. No Allwinner device
> tree sets it, so no in-tree board is affected.
> 
> Discovered during datasheet and code inspection while working on
> dwmac-sun8i jumbo frame support, and hardware-tested on Allwinner
> H616/H618.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> [wens@kernel.org: Added discovery background and hardware test results]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details:
> - Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
>   snps,force_thresh_dma_mode before this fix: tc = 31 (< 32) programmed
>   EMAC_RX_CTL1 = 0x41D00000 (00 = 64 B instead of 32 B), and tc = 63
>   (< 64) programmed EMAC_RX_CTL1 = 0x41D00010 (01 = 32 B instead of
>   64 B).
> - After this fix (verified together with the following threshold-
>   comparison fix) on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
>   Pi Zero 3): swept module parameter tc across 32, 64, 96, and 128 and
>   verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30) via ethtool -d.
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 2ece7ba9dd73..acb7be45255d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -198,8 +198,9 @@ static const struct emac_variant emac_variant_h616_emac1 = {
>  /* Used in RX_CTL1*/
>  #define EMAC_RX_MD              BIT(1)
>  #define EMAC_RX_TH_MASK		GENMASK(5, 4)
> -#define EMAC_RX_TH_32		0
> -#define EMAC_RX_TH_64		(0x1 << 4)
> +/* RX_CTL1 RX_TH encoding (H616 UM 6.5.10): 00 = 64, 01 = 32 bytes */
> +#define EMAC_RX_TH_32		(0x1 << 4)
> +#define EMAC_RX_TH_64		0
>  #define EMAC_RX_TH_96		(0x2 << 4)
>  #define EMAC_RX_TH_128		(0x3 << 4)
>  #define EMAC_RX_DMA_EN  BIT(30)


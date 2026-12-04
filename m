Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372108;
	b=CcrMTGSiyBDC9FyWHMcSWO1Eddv31f8bEWQDyZ5emjZUf2+OD6UWRYOacKYfoTDJJhn/
	 jQ35I4Bb2tEhg9gwPfB6s95/97B+CpQr3Mz+Qo/G0bSaotTOdHKPPC6acLq8XmEA5Z5tj
	 cXOT3NjQcZGLqy/R+JDiMy+xjYPsemAZDDCS1wKHGamJFHmWa8yDMvoF585outCS6aGjS
	 V4+Kugc7bledMdJR4ku9lidossxV/VWaDoaglBJChoXwJ1KJv1hFpN3kWN8/4twG4aquy
	 JctLZrlRezBw/YqTWGoHAEmLGJt3QA4CKJflP/ByHppM6D5b9cIB2RbrFpOUgkgcPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372108;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=UtVmEK0aF7HWW25dP2lvzGGiMHy8aYUJBkUrBG5jGno=;
	b=drzHxEkxlhjvgEvfjehKoorKA5KmXoMxtU4aqnIiSVRq9qirMeCh0Iw/NYxlmlNYlRXR
	 iKdjw20BxEyd/oBsWMnvv1t0+8Bh1aOXf3UyPPfObPrz/vvzVTSJ2QA2IHviykWKCjFpd
	 jkZbBmmeMWj5Oqc5YEdwU/Pp0LdXJ+7wExRNuOMXadrh3/BQjJewEkyAlnFxNwxY7aEpt
	 oA0L4oyu9loGpzLcQ1vQf+WFCRHIgxHZeYFLag+ZglcHEEExkpggRLQ/d8bxAQu9ztH3i
	 MYzni6YosNJFBVGWAwE7in/FXamn60xNrZt9MUwDxxfRLXzn/E2r1HFVQOZ7N3FMTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="lpNbv/H8";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96BA606A32C
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 08:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lpNbv/H8
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 34D2DC026CE;
	Fri,  4 Dec 2026 08:15:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 30876607FC;
	Fri,  4 Dec 2026 08:15:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C9FCD11EA187F;
	Fri, 04 Dec 2026 09:14:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796372103; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UtVmEK0aF7HWW25dP2lvzGGiMHy8aYUJBkUrBG5jGno=;
	b=lpNbv/H8yAhgvMXepn1h7VVttOHLfin889vOJlBxx84KE0ULO3bjYJ1BdWgbNEKLWGGe5Z
	YVRAKDR1e1vEmkdBVxM9qc+o9bCEm7ONyZthy/3VizwCuSfCyXV6X5isQvYaF8EXGtfO0U
	nNJhOgw81o4R89ytCSGpQ0lSSSlmlHmIYoVUKhevemVc6KFLQVR3THP3/Sd0vIH/LuYds8
	+ZCDFWo/1XPpJvykWRNqsjGIfUFw5uX+W+FPiiornB9CtBP8HADDCI4BBluxXrkKGq+xKy
	VzXkXJLPHFLRblKDJp3qTcjmFHAXemH7Bp6riIuAI7iULkoQ2ach1+xbwMQh7g==
Message-ID: <2cd00a15-ab7e-43bc-8b87-7ebd6428e586@bootlin.com>
Date: Fri, 4 Dec 2026 09:14:44 +0100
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
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux@armlinux.org.uk,
 lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
 <179637103775.3146.6270261810238093842@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <179637103775.3146.6270261810238093842@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/4/26 08:57, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch changes behaviour without saying so, and the commit
>   message is inaccurate.
> - [Low] The commit fixes a race that commit 22fc89783468 ("net: stmmac:
>   dwmac-sun8i: emit pause frames when the RX FIFO fills") introduced,…
> 
> --
> 
> net: stmmac: dwmac-sun8i: set the RX FIFO flow control in the RX mode setup
> 
> This patch moves the EMAC_RX_CTL1 RX FIFO flow control threshold setup
> out of sun8i_dwmac_flow_ctrl() and into
> sun8i_dwmac_dma_operation_mode_rx(). The flow control path then no longer
> does a read-modify-write of the register that also holds the RX DMA
> start/enable bits. The thresholds and EMAC_RX_FIFO_FLOW_CTL are now set
> unconditionally.
> 
>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>> index 613199da57c1b..5a660d22b219f 100644
>> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>> @@ -562,6 +562,12 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
>>  		else if (mode < 128)
>>  			v |= EMAC_RX_TH_128;
>>  	}
>> +
>> +	v &= ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
>> +	v |= EMAC_RX_FIFO_FLOW_CTL |
>> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
>> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);
> 
> [Severity: Medium]
> Is this change in behaviour intended?

There's no change in behaviour.

 Before this patch,
> sun8i_dwmac_flow_ctrl() cleared EMAC_RX_FIFO_FLOW_CTL unless fc & FLOW_TX
> was set:
> 
>     v &= ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
>            EMAC_RX_FLOW_CTL_TH_DEACT);
>     if (fc & FLOW_TX)
>         v |= EMAC_RX_FIFO_FLOW_CTL | ...
> 
> Now this code always sets the bit, and the clear mask here does not
> include it. sun8i_dwmac_flow_ctrl() also no longer touches EMAC_RX_CTL1.
> The only thing that clears the bit is the writel(0, ioaddr + EMAC_RX_CTL1)
> in sun8i_dwmac_dma_reset(), and stmmac_hw_setup() sets it again right
> after.
> 
> When TX pause is disabled (ethtool -A tx off, or a link partner without
> pause support), only EMAC_TX_FLOW_CTL_EN in EMAC_TX_FLOW_CTL now gates TX
> pause.
> 
> If the sun8i EMAC does not gate RX FIFO threshold flow control on
> EMAC_TX_FLOW_CTL_EN, could the MAC now send pause frames in full duplex,
> or apply back-pressure in half duplex, while TX pause is off?
> 
> The other Synopsys cores do set the equivalent bit unconditionally in the
> rx mode path (DMA_CONTROL_EFC in dwmac1000, MTL_OP_MODE_EHFC in dwmac4,
> XGMAC_EHFC in dwxgmac2). I couldn't find anything showing that the
> Allwinner EMAC behaves the same way.

see my reply to Nicolai, "gating TX pause" with EMAC_TX_FLOW_CTL is
enough.

> 
> The commit message also says:
> 
>     Let's move the threshold setup in the DMA configuration path, making it
>     the only piece of code that touches this register. This is OK, as we
>     just set the thresholds, we don't change the FC status.
> 
> EMAC_RX_FIFO_FLOW_CTL looks like an enable bit rather than a threshold.
> 
> sun8i_dwmac_dma_reset(), sun8i_dwmac_dma_start_rx() and
> sun8i_dwmac_dma_stop_rx() also still write EMAC_RX_CTL1, for example:
> 
> sun8i_dwmac_dma_start_rx() {
>     v = readl(ioaddr + EMAC_RX_CTL1);
>     v |= EMAC_RX_DMA_START;
>     v |= EMAC_RX_DMA_EN;
>     writel(v, ioaddr + EMAC_RX_CTL1);
> }
> 
> Could the commit message say that the flow control path no longer writes
> EMAC_RX_CTL1, and mention the EMAC_RX_FIFO_FLOW_CTL change?
> 
> [ ... ]
> 
>> @@ -774,17 +780,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
>>  		v &= ~EMAC_RX_FLOW_CTL_EN;
>>  	writel(v, ioaddr + EMAC_RX_CTL0);
>>  
>> -	v = readl(ioaddr + EMAC_RX_CTL1);
>> -	v &= ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
>> -	       EMAC_RX_FLOW_CTL_TH_DEACT);
>> -	if (fc & FLOW_TX)
>> -		v |= EMAC_RX_FIFO_FLOW_CTL |
>> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
>> -				EMAC_RX_FLOW_CTL_TH_2K) |
>> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
>> -				EMAC_RX_FLOW_CTL_TH_4K);
>> -	writel(v, ioaddr + EMAC_RX_CTL1);
>> -
> 
> [Severity: Low]
> This isn't a bug, but this removes the EMAC_RX_CTL1 read-modify-write that
> commit 22fc89783468 added. The commit message already names that commit
> as the source of the race. Should this carry a Fixes: tag?
> 
> Fixes: 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when the RX FIFO fills")

it's net-next, I can add it but not super necessary, no need to
backport or anything.

Maxime


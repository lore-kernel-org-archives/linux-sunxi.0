Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796459672;
	b=TcRHZmqqD5vRppZlsXywCXmWWSq47qC8dNgQuEJA41fg12SyVtDcDXeqwiyvKCouQatX
	 QDyJvWLp2rX0f2QcJMjtdSC6XkZDETYUHZR1rFvy3giWivQyD9/P6cZgXJx66ielLyvb8
	 MjqsFtxq3pqo5Ox5art8gYgJcP2IHT99kGeNYSOLNtbqjRYeecQf2SWGj89PypUPu5lca
	 44AnKF5DCvHdD69kbm2IlNLBo23j8d/iarMf2WalUPu0bqV8LYZyvGwnjAr9X2NOVIOSi
	 abmegm9w2talA6O+crQu+WA3c7HdeEJHpFrGBWqf3RxqzbLU1kIz3eOohTWRBWy+pCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459672;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=STfqb6h1gbfbQnzvBkJRn/8WIKJMHGoyrDULKRcmQmk=;
	b=YVZllWqfI3kjYDsy+j1n2hsKFvDPhsS0H+g+CT6h+SIhVOxQ1/Z1nemRy9KujTtOP56f
	 qmgncKSD1lW70nIaziPG3ERIMWOakFmumIfmbvxGZxTMVIKoxcLZjW/MXr1Lvv++XaiBS
	 yzCsVMEfO/irP3XvAopv+okjonnyg/x2fpDRZZORFBANBFX6aRJ4A4A3umbG41wg9pZsb
	 59X87IIqSIGiuk9RgtTAo5yN1+bNmha7uZ2UIiNpP5j2CpFzudKVtGaqfSOF1CwgyQgyF
	 L94oM6x2gPORlVk8dnzm2lLkSHCaVaz+3XU4UVAkOK4liSQffoiERpiZd1hofqf9xMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5iPMtpK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897D9606A6BC
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 08:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897D9606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5iPMtpK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BD80F4E418B1;
	Sat,  5 Dec 2026 08:34:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7406960766;
	Sat,  5 Dec 2026 08:34:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 326A411EA00F0;
	Sat, 05 Dec 2026 09:34:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796459668; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=STfqb6h1gbfbQnzvBkJRn/8WIKJMHGoyrDULKRcmQmk=;
	b=b5iPMtpKBR4jmwei7uK8y1MymNUyT2tn6S8j0FHgVuBVqitwzqA9E6e370OqWKVri0tLuY
	Jy1K4zDS8SQF97o0Wu7f3TMvogr3Sk7AovWw2nN4J8tQlcpKMxLz+pnScoPJxJnWLYTSCO
	KdutA/KFjIiIzn8hkQcjYB81Zmboy4a2ZuP61eFVrNYucSBl06ctmc2PTXKOpTljRw8d6J
	lFLUKujxLtiMHOeZqa/qXLBQQT6Z58YcHVKS5fuCCeocXjcNeCs3ERmAVqrUsAOQI9A+Em
	ZQmX6FhlXK7U5uHOOeQmOfXY/Yn/6d8bxGRuSDu2252HfoHszIL5Lgi5Z3AcFg==
Message-ID: <46ef0af5-8b40-4b96-bcd8-a3575d4a1836@bootlin.com>
Date: Sat, 5 Dec 2026 09:34:19 +0100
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
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-sun8i: Drop received MAC
 control frames
To: aiyengar1990@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
References: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 11/28/26 18:28, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> sun8i_dwmac_set_filter() sets CTL_FRM_FILTER to "receive all control
> frames", so every PAUSE frame reaches the stack and is counted in
> rx_dropped. Leave it at 0, "drop", as the Allwinner BSP does; the MAC
> still obeys PAUSE.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Tested on an Orange Pi Zero2 (H616), net-next, MAC loopback, PAUSE
> (quanta 0xffff) sent to itself from a raw socket: the next frame waits
> 32.6 ms with and without this patch; rx_dropped per 20 PAUSE 20 -> 0.
> ethtool -t Flow Control passes on both (the test sets promiscuous mode).
> Claude (AI) helped find the cause and write the patch; I reviewed and
> tested it.

Thanks a lot for running the "ethtool -t" selftests, this is what I'd have
asked anyway :)

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Changes in v2:
> - Target net-next (Maxime).
> - Keep the EMAC_FRM_FLT_CTL define (Andrew).
> - Add the flow control test results (Maxime).
> - Link to v1: https://patch.msgid.link/20261126-sun8i-emac-ctl-frames-v1-1-e90ac94bc8c7@gmail.com
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 613199da57c1..aa1b62f84d07 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -728,7 +728,7 @@ static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
>  	struct netdev_hw_addr *ha;
>  	int macaddrs = netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
>  
> -	v = EMAC_FRM_FLT_CTL;
> +	v = 0;
>  
>  	if (dev->flags & IFF_PROMISC) {
>  		v = EMAC_FRM_FLT_RXALL;
> 
> ---
> base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94
> change-id: 20261122-sun8i-emac-ctl-frames-186c03e03399
> 
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289982;
	b=XxSrENiH8Vp1PXPBTBTz1wOxqTN/PesdUecOT8n9Sht6J5Bp3GfDQarV2zkehySJafKG
	 W12nBjN3bSqse/k4cTesaipgp8cfibehuDmMYtXUeh4J8RkYzKr3PLCKglXQafuAJDoC/
	 9H0igyg3WOS5lCr05pSgGVWK/kGaDw8jKMbz2zqe6BxGYbmAsQmzLsJuUEz1J3Y1L2sdY
	 vGdEJvRMC6FGO4z8OO6x2SzaCmncCYAVNpykCVNTcvTJduWFhAsSlDkYBvE/vZN2+3seM
	 V2/tIUJhBvz5KuzmzvakavgS0OJTa1SbyvDzI67YRgXitK2h+/LlPEkG1hiy+psjZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289982;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=/7cWCBtczSV6WMsNKFbkAcEQKiUr1FuPfh7p7m0B6q8=;
	b=VnjqC7Te/XJERJYslsQFNRJgB0ZXS1lvgWX4qMEj3q8TCOQ7AcntkrwIPnpCr5/3mcOu
	 HhJp09gcCTDWUj8MskFW/vhouS1SvOwjpMUcApo1+fvhoxXaJ3H5iu/RkJOJCz+UVaJLj
	 hMQioHwzjYadbFz3B3TOUXekCuUUXifWt3JZKBkAdzYYffz2eCGUQUSoFRN559N8ZKjsp
	 hr5Kv+MnnGW/F5BirTarUIlBIVSODafHKxSC7laUwE78lTZbCtecQQ6V9Wr4H2F/IDlud
	 vZvdIFnzGZfa3aP0LMIrY/ePzarZZSzIlw1gaZZQqbYX4sqwGvdXzY8Tyc4S4CZypew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=f2FeyhMR;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3A2606A686
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 09:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3A2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=f2FeyhMR
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2FD48A159E;
	Thu, 03 Dec 2026 10:26:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796289977; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/7cWCBtczSV6WMsNKFbkAcEQKiUr1FuPfh7p7m0B6q8=;
	b=f2FeyhMR1ldtod/ZvoMFY4p4IDlJoloZWHujlbzNochFuGY0Zm0i59a60UwY2l4y+2Gqd/
	DwlOQg085d6YUU1UejxVqbB4OvLnALn4gy6BJsHG7Dj4y4jmVo5yKStygQ5sdu3LHz8TGq
	LuME2O2P27XAle5a0TB8xJxa50h9lLLWY8qghJhN1YmET+ZGk+aLjR2Tn4f8vIgkWthnCo
	xrzJlP855TLLDGygPR4UjvIEGcAfHEiuTmp+ofR2IBpystmiQX4s6v/HDNINn34nU6mjoF
	14MCtU2MJ10azdgBOvbhwAuidJEwIdvXM4hIXMBBzWMa+8H3P3Gzp9KCpZYmmg==
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 10:26:13 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de Bruijn
 <willemb@google.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Russell King <linux@armlinux.org.uk>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 thomas.petazzoni@bootlin.com, =?UTF-8?Q?Alexis_Lothor=C3=A9?=
 <alexis.lothore@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
In-Reply-To: <1fcee81f-af10-4428-9317-e5585d0fe519@bootlin.com>
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
 <8447f007330b046b0e074e0a9950b931@tipi-net.de>
 <1fcee81f-af10-4428-9317-e5585d0fe519@bootlin.com>
Message-ID: <90abce2c3bbabca2b8d222cde292cd45@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On 3.12.2026 10:05, Maxime Chevallier wrote:

> [...]

>>> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c 
>>> b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>>> index 613199da57c1..5a660d22b219 100644
>>> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>>> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>>> @@ -562,6 +562,12 @@ static void 
>>> sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
>>>          else if (mode < 128)
>>>              v |= EMAC_RX_TH_128;
>>>      }
>>> +
>>> +    v &= ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
>>> +    v |= EMAC_RX_FIFO_FLOW_CTL |
>> 
>> This bit is now always set. Is that fine with TX pause off?
> 
> yes it's fine, I've tested that. As long as TX_FLOW_CTL_EN is clear
> in TX_FLOW_CTL, we don't emit pause frames so we're all good :)

Thanks for the clarification!

> [...]

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Regards
Nicolai



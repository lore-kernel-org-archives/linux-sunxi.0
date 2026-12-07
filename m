Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.79.152.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604113;
	b=glIJV1nNVcesA/MUwaNAxpBUACpSn9+wuTMBqO9TxHs3oI47/OwbT+kOtu5I+o3Nq4D5
	 JIao/m/owVOqWwoOLvEnSmu/kGGPPC6/0UN/Yz/h6yUwzk4Xn8kz0CTDr1aHMShN/Y3mD
	 ArUonHudoDtaS0RKr/TK87zaB8EcgHURcSKty3SuR7/3uiGy2hrlcThK6D948iW+08dxM
	 QvFZ1KDjsbMGObOVWGwHxF/CQkY3PT8OTTHIPDGkJzgfEeWOKesqpMFdf0uP6tWx3Owh6
	 PJClg8bCPCC1zSBtWX0DSgaYSwBKdB8z3gt2EeRo5QePLiX5nDCYcDVU/msFY54kZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604113;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CRM114-Version:
	 X-CRM114-CacheID:X-CRM114-Status:X-CRM114-Notice;
	bh=0rmZ+0aVW67varGGWoWG0RCrQDScVY92RiYXIngBH1k=;
	b=x8XrPKsIsQlZzkIB0xXDMo5MWz8Sd0kDqMLChEk39nKOOvZ7tWtzsNXOVV/wxANSimok
	 byc59eDWc5sxAJ6wwBrhDmhG3dfnZiNdGWb8tiKMegKmY2dVRh0rYuNuQQXREiDrAUPig
	 W+KC0Cc9NaHWmKm2x7xObx12yD88UdKv3f5fkThcZQfWLemhrIU1htMAhe0X45ePgfkw+
	 FIGtwkTs3/r67RkFn93pBAhjFoP6FI6XPZUx6cvUtccuhn1NoFF1PgKz4g//7XRruDJLe
	 +akj0jgspzGBcA6N1EkMh2VLq2qQhLoDS0ZArQQP/yErE7UeRS1O+HQjkpEpACftkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mleia.com;
	spf=none smtp.mailfrom=mleia.com;
	dkim=pass header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=UyVp76eX;
	dkim=pass header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=UyVp76eX;
	arc=none smtp.remote-ip=178.79.152.223
Received: from mail.mleia.com (mleia.com [178.79.152.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC94606A31F
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 00:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mleia.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mleia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=UyVp76eX;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=UyVp76eX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604110; bh=lrxug+wv4NUr7qmKRBeRWrXsqggVRQUYHyLAzNTA9/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UyVp76eXjvCMP3c7/B9a7s8pN+7MTItSuTo7/jyh83PibXfWXcekifeHOOaqTh8qR
	 N3yQ9WpF2UsnuomNNLHJq4rq9hxvCaSy4xLjg8IRRhtVnQWh/pU4/jdspswYQshZqk
	 ROXe95B8uT7dYsqy3yJhQdFeXhfwCtdGs8W+6BBdO0eKx4SB4yi/U1Urft/2ah9wUy
	 QFEQJlI3HXosXdAzFFGWhdJGcFjOqy1ildbosmmMWM8FbIBBRM7BjYdP4kXczhWNBu
	 1Q+J64xgs6hyLM1fwas86fSmF82imcDDCuRu5kG7EJ1Xq3IcK98mQH0JVrwqSk0YdB
	 Rmc7AnMY1AG0g==
Received: from mail.mleia.com (localhost [127.0.0.1])
	by mail.mleia.com (Postfix) with ESMTP id C659C417118;
	Mon,  7 Dec 2026 00:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604110; bh=lrxug+wv4NUr7qmKRBeRWrXsqggVRQUYHyLAzNTA9/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UyVp76eXjvCMP3c7/B9a7s8pN+7MTItSuTo7/jyh83PibXfWXcekifeHOOaqTh8qR
	 N3yQ9WpF2UsnuomNNLHJq4rq9hxvCaSy4xLjg8IRRhtVnQWh/pU4/jdspswYQshZqk
	 ROXe95B8uT7dYsqy3yJhQdFeXhfwCtdGs8W+6BBdO0eKx4SB4yi/U1Urft/2ah9wUy
	 QFEQJlI3HXosXdAzFFGWhdJGcFjOqy1ildbosmmMWM8FbIBBRM7BjYdP4kXczhWNBu
	 1Q+J64xgs6hyLM1fwas86fSmF82imcDDCuRu5kG7EJ1Xq3IcK98mQH0JVrwqSk0YdB
	 Rmc7AnMY1AG0g==
Message-ID: <9bafd781-0be6-48c9-935c-bba06214139f@mleia.com>
Date: Mon, 7 Dec 2026 02:41:48 +0200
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
Subject: Re: [PATCH] net: ethernet: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Paolo Abeni <pabeni@redhat.com>, bui duc phuc <phucduc.bui@gmail.com>,
 Li Youhong <liyouhong@kylinos.cn>, Frank Li <Frank.Li@nxp.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Jakub Kicinski <kuba@kernel.org>, Rosen Penev <rosenp@gmail.com>,
 Marek Vasut <marex@nabladev.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Takashi Sakamoto <o-takashi@sakamocchi.jp>,
 Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-stm32@st-md-mailman.stormreply.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Marcin Wojtas <marcin.s.wojtas@gmail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Simon Horman <horms@kernel.org>
References: <20261206222830.341855-1-enelsonmoore@gmail.com>
From: Vladimir Zapolskiy <vz@mleia.com>
In-Reply-To: <20261206222830.341855-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.8.0 (BSD) ) MR-49551924 
X-CRM114-CacheID: sfid-20261207_004150_848630_DB113712 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message. 

On 12/7/26 00:27, Ethan Nelson-Moore wrote:
> Many Ethernet-related files in contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file path from the
> header of one file, which is bad form, and fix a small formatting issue.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/net/ethernet/allwinner/sun4i-emac.c         | 5 +----
>   drivers/net/ethernet/allwinner/sun4i-emac.h         | 5 +----
>   drivers/net/ethernet/freescale/fec_mpc52xx.c        | 6 +-----
>   drivers/net/ethernet/freescale/fec_mpc52xx.h        | 8 ++------
>   drivers/net/ethernet/freescale/fec_mpc52xx_phy.c    | 5 +----
>   drivers/net/ethernet/freescale/xgmac_mdio.c         | 5 +----
>   drivers/net/ethernet/marvell/mvmdio.c               | 5 +----
>   drivers/net/ethernet/marvell/mvneta.c               | 5 +----
>   drivers/net/ethernet/marvell/mvneta_bm.c            | 5 +----
>   drivers/net/ethernet/marvell/mvneta_bm.h            | 5 +----
>   drivers/net/ethernet/moxa/moxart_ether.c            | 5 +----
>   drivers/net/ethernet/moxa/moxart_ether.h            | 5 +----
>   drivers/net/ethernet/stmicro/stmmac/dwmac-generic.c | 5 +----
>   drivers/net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c | 5 +----

Acked-by: Vladimir Zapolskiy <vz@mleia.com> # NXP LPC18xx

>   include/linux/davinci_emac.h                        | 7 +++----
>   15 files changed, 18 insertions(+), 63 deletions(-)
> 

-- 
Best wishes,
Vladimir

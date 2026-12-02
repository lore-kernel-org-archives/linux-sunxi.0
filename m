Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184161;
	b=1Qz/K77+PJb9eYkj0X3H/s5GdBFBFDkti//P3qi4SNCOip0FzGzCmp4bo2h27eod0RvW
	 j6rtikbB6CN3tRCr9e8t/Qvs+DEcVOVbRI2v9CoZVPXO7zpj3QeHiPkQy3wuEXq9XEelI
	 c4MVqfDqRQI0MUVQ6yTX9e8p8HHpplgDIPZzzAs74Rv/2eWNiEnYH67t6uh/okDTbvTIe
	 2gK3EWTUDPsPlbNKIh0xUkYgWRhBAxKTLE5ZdBmELlymmISFaaIyUmJa6ugArD9VUcSmL
	 GbvurZB4mIxiDXIyFlguKjfLnNoLU8j+K5hc0lVY8ncSuhOVe3Jz6xZiyILZzmKQ2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4cmPYuJUirBNHR1mgH/ZkDLVTYnFNl749PlvGCjXSIc=;
	b=bEFoAMe0GrZ5LMvMYeR4HhrGt9+fOrOc+O3Apt+6T3PY7u5RRDCVQAnnBNeDRWTVD+qv
	 FdLW3FCwFAwWOOaenVpG9zQxHCz5wTFRwLnsiBCXzacfmLq66jGbi3RcBhJ0vhyGAOJTW
	 42Tued51lBxPyP8QdCti3mYW9luiRWlrQRMCjbbob2KiCd3N/ep3NUsUekdnnZHYwOGgt
	 ff2AB3Y9z2qXYpaJQOyGEt0QhNECQKJHR96N6A+AI6120qlUBVI459EUdCxdSdKURLwFm
	 V216Ylw0R8EmWDjR2VNn5tDZJQCyk8zfzUJskGVXR9DGb0e0RkjcfMmEjlc+juVnMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VhiF0Ts2;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC1B606A31A
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 04:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VhiF0Ts2
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211604468aso163113766d6.3
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 20:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796184160; x=1796788960; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4cmPYuJUirBNHR1mgH/ZkDLVTYnFNl749PlvGCjXSIc=;
        b=VhiF0Ts2vF950QrBBVvltIsN051PU8XQmUM/CpMiooHPysf6W+qFxsLsjFpjGs1rlw
         FrSNyXiEtcEZKii402NW2E9nexEiEj9AcKrW8eB0X334jVBCSVMB2DYN8ti1SGAyOGeW
         +nSWYLIzhOMQDUNrgsUgjwyq+OBQNc764VkVhVSVR8rHO3ZNjBkTu9nK1knRwhix3VU+
         XacksUDEZVUGaXAK2HnG1ei+EViOa1v9q32bZiJaPiPh7uRUYPchzTfxgQ4AN5wJsjde
         AMI3YP0sfk7OB59j2LeMezRmpl5U04RrpZ3+xy3s4NRoY4qLLghOFmzSWXjQ1pM1E+BZ
         n6kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184160; x=1796788960;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cmPYuJUirBNHR1mgH/ZkDLVTYnFNl749PlvGCjXSIc=;
        b=ARLZlG9fbosrNEcaeN96rCREW2RM/tXHY6ZxLP+UhBwLIE4v81mF0PvNg/RV+X/APB
         HjNLfz8haGrGNkTWCctXItJxaN+Gc3IXkm3xYYr+emXr/+7FR71+dcTnwnDqTtus7co2
         8WmBczjefHDf9AS2iNCODPXfEfD35VlOAoz3ROnwY3aDMUeUH6akK8KgQF8lwYLqM7aG
         PFavfm1VhuQaj5byzdivPG03Q6MEQ4EcRBlZDYArqlxan9rmmZqdZD5WG7E9sCBwRTTu
         E1zDicK8cL7WQetreM4j7lNL/27odSiQEhhOjgcPyudo7RGhMYtTuPgyMwZiEn6ZU69h
         GjEg==
X-Forwarded-Encrypted: i=1; AL+hErGRfMCMqVtzBo/p3UB7Uc6Qs5YmHsl6IGNQd1LihJP7wEOneC9Ui4ok5qu1OI83I1P1Mm06Him08CifYg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+OqawQqRdUnqAiSlfEzFjnmORdHvMiYedtF9oRonCANhofDSLm
	+CS/Te/jH89xOT4152XtPDAh35Eq1pqxM5zRCjGrlbHa22nULfcsmuVqfvHkZ8jK6wPzeW4jx4I
	CbaB7svj1bw==
X-Received: from qvnq6.prod.google.com ([2002:a0c:fa06:0:b0:91c:c6b9:8fb0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae1:0:b0:921:55b1:8b37
 with SMTP id 6a1803df08f44-92155b19119mr624535266d6.11.1796184159174; Tue, 01
 Dec 2026 20:02:39 -0800 (PST)
Date: Tue, 01 Dec 2026 23:02:38 -0500
In-Reply-To: <20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com>
Message-ID: <willemb.218976a7774bf@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: stmmac: support ethtool rx-all on sun8i
From: willemb@google.com
To: James Hilliard <james.hilliard1@gmail.com>, netdev@vger.kernel.org, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.

> Add the common stmmac receive and feature-handling paths, then
> enable them for sun8i. This feature was previously posted alongside the
> checksum fix and is now separate following Maxime's review [0].

> [0]  
> https://lore.kernel.org/r/a91278be-9c14-4769-81f1-38497c38c47b@bootlin.com/

> Assisted-by: Codex:gpt-6.2-astra
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

> ---
> Changes in v2:
> - Drop the RX_CTL1 lock and leave DMA start, stop and mode setup  
> unchanged.
> - Align the EMAC_RX_MD definition in a separate patch, as Andrew  
> requested.
> - Apply rx-all alongside the other receive filters, independently of RX  
> checksum reporting.
> - Link to v1:  
> https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com

> ---
> James Hilliard (3):
>        net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
>        net: stmmac: add common RXALL handling
>        net: stmmac: dwmac-sun8i: support ethtool rx-all

>   drivers/net/ethernet/stmicro/stmmac/common.h      |  2 +
>   drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 22 ++++++++--
>   drivers/net/ethernet/stmicro/stmmac/hwif.h        |  2 +
>   drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 52  
> ++++++++++++++++-------
>   4 files changed, 59 insertions(+), 19 deletions(-)
> ---
> base-commit: 612848d37e68b858e15815175f1c5e609e09d719
> base-tree:  
> git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
> change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
> prerequisite-change-id:  
> 20261119-submit-sun8i-rx-features-v1-9177e8328598:v3
> prerequisite-patch-id: cfcd83b1605af3856aff1188ef7bdbdbfc19cce0

> Best regards,
> --
> James Hilliard <james.hilliard1@gmail.com>


Does not apply cleanly. Please rebase this series on current net-next and  
repost.

pw-bot: cr

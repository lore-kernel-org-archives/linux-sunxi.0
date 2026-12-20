Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735553;
	b=AbecXJNphTbXkSPjo1jbAwnHL5xCi4SYLXi1ZWgZ73s5yh+9hEWD5hbD5eAiUcUH4j3k
	 OYxkyUmakrBs5+2xwNrLFJFYwMbNgKwz21Y2dHCqZrOUGZ4slDicocfXY7CuBeAtomauo
	 +nqAv4peyCFsk40/dDU/Y2KJP9Bdwz2Dc1kGrfkOK9rl2AeFlDSK5ZsWBZrABpp82mw1K
	 1fHE7VNb0bfRkNA41jVQEHVltmfAZmlySDsprrygNROJVVcOsU5dmtjI0oXKIRqni9QNv
	 Ukm+dntvUNZFpP4x2ps31p811elR015fMVlSN4pgKMKZd7/0bnp6DrWvVKGztnESnpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
	b=OviZ2p2odOtfTqLqxsAwkfWRBO239i0jXgLoL57Ik8WKKX28yBrCXG4o8M5pL3okQgtB
	 4yt37dyDgVmIiDUKj2qbfMugcuKZQorKpIp1k9NohDhF9hzIH1ijnGvootJ1/9eKD03ir
	 KwYTQXyw96O1C3XtAUqMjrY4Zm9nP/0O4PeLxhAFbCqx3Ne/R5gif+ffn80uKuWzWnsp4
	 78G/3dRFjTRvPdeAgWV71gncmqoFEmImDucwSynLylhf0hs7O2+Sg6B3umH57Ok2XhdTt
	 r2Z580yO1ztx1lpnl70ybgptcVfZLLAceVYavLYE9dYISC0yhnTNa+4oj6CnJpcQMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOqmPO7E;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF78606A337
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF78606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOqmPO7E
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-84a248254f4so1730865a34.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735552; x=1798340352; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
        b=SOqmPO7EDQ8e4JLOCIPOLGvs71jTVQY28M74DS+xyCLFz+Sh1ILMnwW6bd/Sr5s9tL
         SxqnmhpdYAcq0h1QHngvQ6vNaZvdUkGrb45sUbRNiAAv8X/PAhndJkQNXU3uxJdm6LLO
         je9wdUsR0inSRz28AWA3abf9net0uDG+sfswKfiSxOyzsKpK5Iv7HD9pR9ttB5vj/bQ2
         1p7dQau8OC4yTGk5hsm98OhZD2sLTmjeRxBuXXoj+Kshi356QlnoCgWut56zikf7ExKw
         rZdhCOgiLDE+00t9LwDaxPN96AVbnPzXtJXLzOYE61SwnuIuHP/Bhk1krHX1rMLlzR2Q
         v3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735552; x=1798340352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
        b=nk3mSGY8YmsMDjQojYh7daRAtMH65ZNOfxUY9qp71hmM/yA9SV6Heo4NzuijlGGXxJ
         lo6BM1TW+crSPVhwVTVOn5BsUh1anytixe8pmMFP8fD2ijaIgZRvJYREvAmsu8IFqlYG
         lxE2rr+Jtm9zCqZ19+BwwCy+SBAznTAZNmrVH3cDuWi+AN0fcK1THWWwauqrAl9z9+O3
         jdy79C35sF5KpV/R1jaKeeST57tm8/T+WBqxM9jAYADfbE1OTpX5KC+iYOcxWGKsIfm8
         H94QE7tO7ZpwP8byGxKEC31Ur5zl0I0zPKb00zwl3FwYBEvWAvM1NGHin2tCFHHFmPhH
         cjJQ==
X-Forwarded-Encrypted: i=1; AL+hErHefWM5xn7S0L8HMT8x3Qjcd8yHkwViOcqUMV3dqNjmtMmJZgffaGEVf7+1oM5ymoUWnM3pv2JwQfpTTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHdDjTSmklRwXzD9xCF987gqgdKTGx2zvwLbPjh2ozPsdlVjlsw
	F5MVrkzxAOC9J/YEkAnvhZIZy1M5iArCRjk41okU5nMaiR8KlHoTS8ZA4mPifV+nB2w=
X-Gm-Gg: AZFdTZcQ625zLqKRXo66IE8L7o2UYtyH62WaJt/KWmQ2sg1C1py1ks4noqgtCrlliwC
	isQvw+TVty3SK8gm9eFgIUqMlrX8cOlwITLtdcNFAL1fUZ7x1I1XtFd/jzB1OGxVkEczhX/EIiB
	kGgOin2ptO5rdSMwzkFrmD9hEk1UZ38mIOO/gaAURE6yQMXB8TQlxuN2aDOWfKG6K3KFGDLKyK9
	v2PI3Qoi1HnvLTRv6fy67lgR6+uhQGt+l9D+8XCguuALVqa+MXRomsqhYwK3lj3kWEpXQvdPrDk
	xPqgSiRZTVWKNnx5WIz2M9oPVOIt/gaJqUb42lmdvrGkYGBuU+3FhMJalp+rGYLoVDMEKHX9Kry
	jPuPUIBXHeVAxWVYj0vGOhXH2bJA4abAIDvPWkLUnDnBcTcaK1Hx1x3MV1YxL94UffB6L2d5oTp
	DCzODQHR90cjbrpFfHLjZ/NoHWLQLcGQdk3qoh+BVEdVlV85yJp3D+0z/s8OX8mmcXFUTnWjpyp
	yOA/EeUoBW0Kw1SNLR7zuXYXF0VPXR3v7XyBClbUFRHh7EW7/vEotz/Vt/N1H400dv3pn9K9IqI
	5eS2K5+DwDF7kTFYcRH8zGOP7gNDzDIvYXZKQqfjm5wvaCtaFQdxwT9N5ieVnJtkS4T4tUZe8pz
	KWOfpo822nCh+zoETyTOEeYzupsdye3da2h3TOXGOhzZ5czySBkKlhWKi/NRc4duttTY5qubU9f
	I0NoV09Pux/tQqp6qFgfngPNRm3/QddP0IyuSHydOd32e2xgts6s86AmWFN4JLvqeo9XC/Kft3z
	rveqhkMRxqgsRvCtHFlnFdv
X-Received: by 2002:a05:6820:83d6:10b0:723:bc03:53f7 with SMTP id 006d021491bc7-72ec9f8e055mr1508610eaf.67.1797735551691;
        Sat, 19 Dec 2026 18:59:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:58 -0700
Subject: [PATCH net-next v7 3/7] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-3-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 91188b72d71f..bb20caa8ed17 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -196,7 +196,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0


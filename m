Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735550;
	b=Fs2ikNZAzTe5IehkC9EKUUiJ9OpeWzZd4BTId4LJgvjbtVwaa3nmFNybLb6C8FqPf17F
	 FZHDW1PRNKRjED5kqs/3akoylg/x3aV/fSEnXEV3j17NsVPe/pSgSFLBQ0VkjEhTUbcMJ
	 okGa+4mxSfp/AZ2Tf0rQFoPjQRiTT68Fjob4Y2SZrzm3UF7h6xjXY1oZWTX7Rixb21yAG
	 shV+HCSqDK0DtgP5blmWTjKN7PqyCuOKRR+iBOb6/ou+gljMoaF11b3YRhbqtD+q+Ghwp
	 wqVJPQXN9tWHwMWkLPR9jz0IC1+y+INvqhtCi+KauTKmiihR23Y293E9F+DW/vodAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
	b=5mi7eqg3Savr6hKP5e3O9MtebQlO5QBxZ6qLHUEYVJ1eYlQTUaQbL00oOXNJ8ny58KFF
	 ek4uv5JXdPF9cAqh4m1CuAlnCljzZZi4un8H61DBlneDntWDLHnAuyVtm8c8evIeymgB7
	 u2VkcnUMxAakuI9isGWb1fE2HfDrqwa5uULZsPUtCtYt/YSi5CtyIiKd3W0nuf2nDwWU7
	 GxBdb9sWYdSd/lIR2KpN7AowInNyc0mekuBshuB8bl9/xQ7GmUEKSnS+tCu6E6qlQM2ps
	 J5b1Cack8B0M+ULjPSuBJsnNSxSbnx9/9xWsL0VSkO9v1xttej5uVcqcZmVfW8bYxFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysp4vETg;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027F5606A333
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027F5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysp4vETg
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86473d9d91eso1413116a34.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735549; x=1798340349; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
        b=ysp4vETgaLCLxSxz/CYjqA3NRDkmqcfYek7bwZK/Ag0/q7A9bowoou44rAd4lPXmXZ
         NhOewloUTFkSN0cfrjqRv8tK6JSAz27pQ5R8BMzu0StWPiobksQ/s5mmtwd91hf9bAT7
         RQURW9o+g0uv6OI0ZsIAB4fNiaMsGp9pGwYGOiNrppa5bL/8fBg5IgByoHID/oB1Adnb
         hOAEf2yhcZp1Hc8V+k1k8hhlEfn1XktdNQym+nOxojr5vHWFpbhHdoFoWpcY3xG1m7Sz
         sQy1QGngomDtnLAu8lz2qB/FKWpkelHeASpsRs1pE8HHxFew3Pw7KWuptDcO1cfHh9YU
         qSqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735549; x=1798340349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
        b=kFFOa7rXeTzFRHt5Z44zwj6B9PAW1O6CdViG6vLecLUxp7LjJjt7leJhx3osA5Gzve
         xSJm3iu/NgaDwWxbKUjTeK0RNiwjL6hk2XFr4X4tieV2+kPNe23wK1o7BYQ2JKAJcDr9
         z0IhQpXGrpasaiJTA1pUCzWkbYa7N8SQ4c4y92UEy7Hva4VDzL8dPvD4NyBvvDWxPSTR
         eBkWABSTMZxQIyo4br9moiiDTy+H5bUMH0bl8wyoPJN/w8Mvr0gWjT6bX8UrfPpI9R/2
         qVmcmbt522Y3VEWru2coYhQ6VSqP9cx3IZo6zE9vFHxLMSRJTgDrC9ZltqLmiU5onvP3
         dyNw==
X-Forwarded-Encrypted: i=1; AL+hErEdjB6hDU4U8KwvWIaRaUM5euHXzXjyixtXdW24uw4oK6Wc1+DPVe64E9vY5dem2SaNS8exX5ndUYUWXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEd9EBtW872Cx3/yyLNip6EIJSFd2sAXfpwSEzXaqsKiBoPj9q/
	drRhPWm2xxSduQKAPA1JmzfcfWZ4WnBwBUHclcQuV3NBQB+WFNJQ++cJ
X-Gm-Gg: AZFdTZes13Vj5msiz1hI4n7YL/KquPcqZcY1iNrM1WAtVL+0CvYaQxVG/ScjCeWZLyc
	C1faF/4w9RpEu1D47Fu6PUgRBtGJEwMTPmlWB1cD0D2qLFDzO//RqRVGpkKp5RbRi0g7pkOAFDj
	oYlAtCS4i9SHamnXU+ys+tvpRFDnn9Fc5/fNpJ/qKU+oaodKYi9rQLZXLFWfCPWrDgbupZS9vzj
	l6NrrgNU0bfH5QtZuE4b0lOnhjPd//6zsvWsNYBqyREUMuqO5tYpiu1/CPrbMfrzRnejDAkWdZ9
	NQ/9xj3rtH2reUbsdErgWE5DxEGpoRi9GEKC2g9aUQs4vQk2TG5cMfs13Va3PuzPdvXQ37HuuLZ
	dPM7alMaTYiQe9KOclyjGcM0LGQ6T1nTQzo7mbBXgmOPdxw0X4Iw4+KwmPCBk8p1THJsNhQhcyU
	WycEDxld6Du13D38CiK5GDXZqrCxaBfs79Iep3h/Z1A+EtEOmSnxOgtm3dVqtVGxPIYu/IT4AX2
	dSAhWTcWURnl1eTPU1RAj1FVACh8WkoJooOGGQ/iY9pM2gRjiJ+aXqPokUgtaGRQv1u9JdP+Jlz
	TKALe/omRS9tHhScYj9gLCHUEg1dJfZh9O1ALHxHPe1N5QCSaHRpCbkco55KFemCSAC9o33b43d
	BV6ePkJtJiGqI4s36bIYHzSI5LrkLVIMDU5+BGkGRo429AoUbt5/oUMvui4rWMJy/aTzy8/3f2Z
	4+cTQmOtTSL+4+QncxBljLhbos29ofxXE4IboZ1/kvABqsgDKwIJTxWwkw/IkbXRiCoN0kyK9Xd
	zaGeQlYyqJOFLAgL/YCcE/p
X-Received: by 2002:a05:6830:6412:b0:844:4959:e856 with SMTP id 46e09a7af769-8664e5c6c51mr2550097a34.11.1797735548901;
        Sat, 19 Dec 2026 18:59:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:56 -0700
Subject: [PATCH net-next v7 1/7] net: stmmac: check RX ring space before
 accounting descriptor errors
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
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

When the RX ring is short of refilled buffers, polling can count the
same CRC or length error more than once. Both the page-pool and AF_XDP
paths decode the descriptor, updating the counters, before checking
whether advancing the consumer would catch the refill index. If the
check stops the poll, the next poll decodes the same descriptor again.

Check the next index before decoding the descriptor. Keep it after the
AF_XDP refill attempt, and advance the consumer only after DMA has
returned ownership.

Fixes: 0bb05e6adfa9 ("net: stmmac: Prevent NULL deref when RX memory exhausted")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 951ff618d1a9..fde12a5f0ad7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5768,6 +5768,10 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 			dirty = 0;
 		}
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5776,12 +5780,6 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 		if (unlikely(status & dma_own))
 			break;
 
-		/* Prefetch the next RX descriptor */
-		next_entry = STMMAC_NEXT_ENTRY(rx_q->cur_rx,
-					       priv->dma_conf.dma_rx_size);
-		if (unlikely(next_entry == rx_q->dirty_rx))
-			break;
-
 		rx_q->cur_rx = next_entry;
 
 		np = stmmac_get_rx_desc(priv, rx_q, next_entry);
@@ -5971,6 +5969,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		entry = next_entry;
 		buf = &rx_q->buf_pool[entry];
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5979,11 +5981,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (unlikely(status & dma_own))
 			break;
 
-		next_entry = STMMAC_NEXT_ENTRY(rx_q->cur_rx,
-					       priv->dma_conf.dma_rx_size);
-		if (unlikely(next_entry == rx_q->dirty_rx))
-			break;
-
 		rx_q->cur_rx = next_entry;
 
 		np = stmmac_get_rx_desc(priv, rx_q, next_entry);

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361479;
	b=XCDh33pxQtmoU3JDU9ayfz0xue7+YKOUgJc9+LeUWkf2A9ORGcx4BEQ6HpSCtxWdi+/L
	 dGq4l5L22zrPsHyJ2FHvcXIWZiCwL1EA6Gtey4vtTnoN6ZUqKdO0dAxxB2TYumHFeCyFq
	 c0xRXTPMHF9syE9BFdVjDW8ZcLJCmDcc6bv9a15u4AOS7hnfSdRrYC7LD2EwsRITXFMxN
	 PEXmDv0uSv0oTPlLWKnyXirU1Q6YCnylv8Tj0bTN5Adyq7Q0q9BBDXyjCPeZReTtS9zF5
	 Yn/3sVKvvh+LqZ1B4LKFui0ELwuVRJGU6NjdBV1wmY1CByzleHJUX6MujYyGip0Rqcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
	b=hGHi04LQTgh1H+hZXMO2Wylc2D1BJpHsu8R0tE6ASKfv4QlBvSz7q4QIy59ZdLkfSkwh
	 bVKfbKRfoUlKcN5H7skGUV+UbxyBHCiXkYdIIgkqCGTA/lTAnDJd+nSLhLQlQPhSSNs86
	 6n7tDzz3wVwMjvMB743Mm31ihYz5kLVvWvhm0q6bOwySgjAgXZax2juXp3f71RxJbywbC
	 2gF3rbT9ttMdkLqlDkPIAhGMnj32+z90V7xKh8bxQUOTn1sD6ljp9yyvvvO6Yq1ohGWHZ
	 FfB3vUYV33JfBAJPrwQTXKJOxJWkgirFsqXbmc7Ac/IrVm+sK+y5BqHAfdFPRzFwpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaNeWYJ+;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A605606A327
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A605606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaNeWYJ+
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8652e4a214bso917207a34.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361478; x=1797966278; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
        b=HaNeWYJ+Co06mSDuJjMP/JC7rJf+he/jT6LZmnvuNa5p53A9TYTF40ecEcKEOELCSP
         R+LbCkGdhaFbA87NICsxMXe4bRiQNoPv7bGaBV88fbbvYB4NBba3K66csn8mUG5omWP2
         7gLWpnuWnnBT/4ZNgTVhghtn2FrAwWvQxxSyZ6Ji8Mf8EaRZBQBHaTSMQ/VwGEHOmHt7
         V36uCLBeKFwjqrM8Ue1mTDI8q6qQT5zIGjIGhH/IaWXCbJ9GmniIJ8RyB9PNcP87dhzT
         WP7KSrZsVDfPFSWDArChdc61AwT2DvIAqJxxag8rfgEzqp63HC0RsWBH/00dekX6XpdO
         4SfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361478; x=1797966278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
        b=ysNonVhbGh5RY9PLxFbzPUcUP6cDXPlaycsi5TM1zg6UHI/DBwgOiUTjlsK94sZ8YU
         Y1wXEFPPBzGNguWcuapAR+kBrl2zpxwVum9Z3T+iEZogZnkxCpwW/4OlNlGQXPU3z5Uc
         5eLFjGQYcXbwm1G7deuMzowKWe1kF+hflA3K1JccsvlDviZnTIEZlxkbRSwbHpPEeLC1
         GOuOE5OTc90FvwkTkss0bdTNeQayTeVlShnx7AOUodA0F9f02Fd7jYE7UjG2qsH1fFF6
         60JQtvvEgu0n0L9p2qZ4TQ1s26q69MBmQiV09qqbArIvt8rkwyU4LnKs1LufLqGxcZfb
         FMNw==
X-Forwarded-Encrypted: i=1; AL+hErFINehdL5yq+quyLP0QXD1wzJGoM3s/WJhaLXFPjjAC9mcvKCYFImUHZQ6M9dNoGK6aKOaz/97KFa7rHw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGXaQT9VqcJ6N9x5uCIMKwgy9Hvd7l9xBVyikWKcdmsTgenYz8F
	mDOj1ch6lgVBDfu6VrxsKHu5rq1g2CUtS2ZAR7M5DzSTadrWMYDh7Ilh
X-Gm-Gg: AZFdTZeK3zlR0EIwidoZfAOt19w+0wM8QENqmIEoU3gDAa4GLGm1aifpQEjyM7tJPR+
	Z9OgLn54MO58h/+0+ux31x/oubqwRa7RDZuEO4g2Mc8e1vzqG8Fz1JV1rrUcho7Um4GngPa6GS/
	Jp9Y/x+SmjKR3zHIcEPOzvglPy0vZl4MwioXvU1UM2281MA/b2qbZmpMPvOd+edE5eq5rGJmlCE
	M0xW0fWILzsJrcdiPcMH/Ce3NUL/5gdLjvO+KTwnNe2sVO0objHuWM6aoNMnTKuGg0jpogfmNWW
	oASE/wWzJXbzxwPNqIwhC0ugrJ/dtxEv8rl8CZnMxkbF56aI3UUYYTejCW2dRc5lUqRssUijjhJ
	faUbCAfUWwmJvY6UMyP2LW5bQh5oG/UliZRB+/tpzZiZ24haxqcSV+fj5qGaS/Pb4leVWW1AQdA
	QbyXDBeqoXYSGGUy91H+VyTmFmYMnN6pGLSQl92EpKFYuI4VtTv7T1R0e2R/u6g5nfBppTP1d5M
	bQiB+UzIrInpds5VvXSvrj3E8FEguizbNzrkOh4a/3NGsQTEa5JAEAtHh9hCW8i743WAqNuF6/Z
	csvAzyrHFrWO3CU9IqeyJATxf8KxKnYxM4w56cv7tQ+AiK3L5pJ7r7lW2dK5a8kTZ53z/7DjJ1j
	VgG0vUJPJnnxpeyY5y9CGPOAz0/AFKu8x5sMyl3t+MsA+AA0Gp6ewliaEc2RPKV+VvV6SiJzNWZ
	X8If0bC2k++ZX0tvPqaQ2+bYRoVYrM5b/a+sTBnmUpitfF7AMyRLmubMhCnvnmLwm3V28njh50d
	dIl
X-Received: by 2002:a05:6830:3103:b0:862:b733:c7ae with SMTP id 46e09a7af769-8654bf4d64cmr2255387a34.29.1797361477908;
        Tue, 15 Dec 2026 11:04:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:29 -0700
Subject: [PATCH net-next v6 1/7] net: stmmac: check RX ring space before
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-1-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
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
index 889e3975fe1c..fe9c50fd1df3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5771,6 +5771,10 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 			dirty = 0;
 		}
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5779,12 +5783,6 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -5974,6 +5972,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		entry = next_entry;
 		buf = &rx_q->buf_pool[entry];
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5982,11 +5984,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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


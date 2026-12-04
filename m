Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351883;
	b=VTirrsWsOI4txzUc7aWuuszdE76oSUm7Kfv/mG+RDtKuxbF6IoE0G8S85jo7+BOTIDu4
	 YyeIU78z6OHcuDKOkHGPK+KN/wc3nK3e3vZ5aGfmgogfJHInUEYKd1lzeIQLo3p/IfH8L
	 +Ufn5OMAZ+79xOrpVdnZ/T4fYV2hyinzAQIf9E2njCZjctqbBH5kzkkSXce60F+VRbepo
	 Hndm+N9hW/QBvjhwJEXKYj6DSOMljlBLZnei+CguIDMsni0/KT/myRIB9Ii5j1R+roF3n
	 ErkcBQ6GeTC5NWb2M9mOPZVKidqi56qNJrxSk89A5ccDTsMVXNYq5ZLcJ3UA3xdDOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
	b=v6ononzv0U+YSbkoZ9x+eqjJQ1A2SRm2sARzthushMqHio5TSLc0pDQTM9tK0+qaRUVj
	 rXbIqO/ux1gqboyNnBXUv0lZcGCBxUaUVAskfdfjeo+5qzhozUdZe5teARCPqxja9dUub
	 4WOkNKcSklmhXR8MiGorCBnK3CJ1IkUlgJksleOHrvvr7jZtpyPymvsH+50YqGWEDP3fl
	 vj53gsax5QPuoCGMJviwZhj6kcDN5jKLdyMk8SUgXHcr057T+8JjHzboSryH8f+RaoDAZ
	 5abWIKl95NOjMNZdcofYoEblCDMxyG9oFWMTgiRRBoEImzDp5kuhdVi0XL9T8ZPOqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cMBEzu/V";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D0606A681
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 02:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3D0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMBEzu/V
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b98b2e47so261109a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 18:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351882; x=1796956682; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
        b=cMBEzu/V1ia5L+779fHtk9bt+Vxw701bB502FPO5iyc2dZUjvLfeMfAiv4Ifdoyp00
         1KowiMgMIrTha5kMFJ1jwnWNujNHXficqURRJP+ODSmNQj/xF+Da9cRqRYPI5AEgtoOP
         PB6KWGccsibpo86ImzDehhpQ/FDehsMtw7MhlC3VC+WRlqspB0d1hbGmKQ2bB/AWK1Vd
         +ydhtUygUb6/AUnzi6pExD9WSZqdRwEt6yYKXcAotGRcFF8Ya0tU0CuOuUN7uScg0MyT
         BuiBYm9pBRaZ7v+jH28awr+1FylMuqIxWHe4Mmy95X3XA5wd5jKOIRyd2zLrWr15N56Z
         trFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351882; x=1796956682;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
        b=2AjKs6Nuq/f4ILfKSuO2rDzaD1OruGOYb5SODV6/fYGiVw3hRTGPggCN+xC83g97Qb
         x7R35rLRp2K4wlOtPQHGIRaK9cb4LrMk089/lYlvegCl/OF4x+yI2O2frg3RsH8oFeyH
         Z3gNo1wrUwEZWW2PnKB/KMd/zPPLnITh3NGuRqVOC7uQwxWUVxU5HooPQAkF5pMHkSjo
         EjE+eXtcUFfrD85NzSvzomCwuaMVuKMXleiWb+9fA5M59DsdOYfVEseN1d3tduDcojTc
         LNOHxJuHXptzL/Ig3VOKzD23J48WWVCQ69mVrI8ID/H6E+HvYRUEDXfh2sc3P+NrFENS
         piig==
X-Forwarded-Encrypted: i=1; AL+hErHzWk05itQMskpD6vbyZ6euMakaVns8ODj5Liz9v7vpQElBQcK9Kgr1O+A2ozy+5Rzjgn8ZGspTae1ylg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8yvgz8/ah/gqlXdNbl6aIklWkMnRcSOFxQ+/FinFTjQ9H6EDF8
	OACt1EyuXKYh6GQ0YKe8cc0XJun/vqZAUdoBItvo7BlLvi9LWALJ2KYG+z1BYSMJw54=
X-Gm-Gg: AZFdTZfOmbSQ0RmfDdBdQ6ICBeJi4fyzBQxtQzfKunMzlopbDYJEsY4EKmZzbOIBn0B
	RaI9ApR6oQDM98GI5mZZzICK8HfceillQWnBm3Qvg5Rx8yC/BBl4x6hF3YvC1wKQ3nUkFr0vGFK
	kjSKbsok+BCWEmKuuzdTfhW+7UiAENK3QNojGAsvjh8ea5tvokaLZ3oL+ujzYiE6Uo1Hfm2dok/
	QEF/aTJiyI9fHOTt9xd9Eb8WJ7qUGWZhySS8pLdEUwNPGDNbjWvL0ffbUXo936COee88KMW1nOs
	VP5ytjFmeG6CIkkf+z4+M+3dtCQQiVZtGxlYEWAj5BCbkBWgVDC/naGZV+b3AQgyjfR9Gtqgmmt
	IMRFe9I+OziH76tt+d1OkQn9Smym90wXkfN7O8mqaZHyDks6Smh+NbVF5M7vXvjxQIpqdLKB9t0
	fL8/ez5FzlRUCjAvJXz3bt1jd5hN0hUT0PzK46olwuiWoDylYwIQg5uyFZe18A8twTolZl5kCdJ
	aGuNjuGFMmAJbjoMKds0joAjJ6WRUQTNcmFvdL+EM0Pf5zYRXL6o8R1+bWLherZF6DmuHYaD0Db
	i8gB0Vq6pWS9qZ9m+Mzv68EimMI7ujUw6JWobwh4p5vbfB/p3UsiRCsQFMZ5TIZByaJ+2/ACy4R
	OPz4f5U4eyA0P0erMNtrZQu+yavhMaZXbMDFsO/VLdr2pZjIhs6nOw98PHSZ8mijyqqRJC/Vkcp
	irbS2z5RnaK7wwz8bOPIziqbuoyjcNZDCZWOQEMOIxKjjro2oiLIgCA7Q=
X-Received: by 2002:a05:6830:349a:b0:862:bc33:da97 with SMTP id 46e09a7af769-863f891c591mr761626a34.4.1796351881773;
        Thu, 03 Dec 2026 18:38:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:38:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:47 -0700
Subject: [PATCH net-next v4 4/5] net: stmmac: add common RXALL handling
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-4-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow a MAC to distinguish complete frames with wire errors from
descriptors that must always be discarded. When rx-all is enabled,
deliver the former without trusting their checksum or counting them
as good packets. Keep counting the errors in either mode.

Apply the same policy to page-pool and zero-copy RX. Advertise rx-all
only when the MAC supplies the receive-mode callback; leave it off by
default.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 52 ++++++++++++++++-------
 3 files changed, 40 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 08de79107c50..91025ebd1afb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -372,6 +372,8 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	/* Complete frame with a wire error, deliverable only with RXALL. */
+	rx_error_frame = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6849b58ba2f8..5f910df7f765 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -354,6 +354,8 @@ struct stmmac_ops {
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	/* Program the MAC receive mode for NETIF_F_RXALL. */
+	void (*set_rx_all)(struct stmmac_priv *priv, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 99252fb83675..842d6d7f82a4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5652,10 +5652,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb_record_rx_queue(skb, queue);
 	napi_gro_receive(&ch->rxtx_napi, skb);
 
-	u64_stats_update_begin(&rxq_stats->napi_syncp);
-	u64_stats_inc(&rxq_stats->napi.rx_packets);
-	u64_stats_add(&rxq_stats->napi.rx_bytes, len);
-	u64_stats_update_end(&rxq_stats->napi_syncp);
+	if (likely(!(status & rx_error_frame))) {
+		u64_stats_update_begin(&rxq_stats->napi_syncp);
+		u64_stats_inc(&rxq_stats->napi.rx_packets);
+		u64_stats_add(&rxq_stats->napi.rx_bytes, len);
+		u64_stats_update_end(&rxq_stats->napi_syncp);
+	}
 }
 
 static bool stmmac_rx_refill_zc(struct stmmac_priv *priv, u32 queue, u32 budget)
@@ -5713,6 +5715,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
 	return (struct stmmac_xdp_buff *)xdp;
 }
 
+static bool stmmac_rx_discard(struct stmmac_priv *priv, int status, u32 *rx_errors)
+{
+	if (likely(!(status & (discard_frame | rx_error_frame))))
+		return false;
+
+	if (status & discard_frame) {
+		if (!priv->hwts_rx_en)
+			(*rx_errors)++;
+		return true;
+	}
+
+	(*rx_errors)++;
+	return !(READ_ONCE(priv->dev->features) & NETIF_F_RXALL);
+}
+
 static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
@@ -5803,11 +5820,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
-		if (unlikely(!error && (status & discard_frame))) {
-			error = 1;
-			if (!priv->hwts_rx_en)
-				rx_errors++;
-		}
+		if (!error)
+			error = stmmac_rx_discard(priv, status, &rx_errors);
 
 		if (unlikely(error)) {
 			xsk_buff_free(buf->xdp);
@@ -6001,11 +6015,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
-		if (unlikely(!error && (status & discard_frame))) {
-			error = 1;
-			if (!priv->hwts_rx_en)
-				rx_errors++;
-		}
+		if (!error)
+			error = stmmac_rx_discard(priv, status, &rx_errors);
 
 		/* We do not support SG in XDP mode */
 		if (unlikely(!error && (status & rx_not_ls) &&
@@ -6167,8 +6178,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
 		skb_record_rx_queue(skb, queue);
 		napi_gro_receive(&ch->rx_napi, skb);
-		rx_packets++;
-		rx_bytes += len;
+		if (likely(!(status & rx_error_frame))) {
+			rx_packets++;
+			rx_bytes += len;
+		}
 next:
 		in_progress = false;
 		skb = NULL;
@@ -6468,6 +6481,11 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev) &&
+	    priv->hw->mac->set_rx_all)
+		priv->hw->mac->set_rx_all(priv, features & NETIF_F_RXALL);
+
 	if (features & NETIF_F_HW_VLAN_CTAG_RX)
 		priv->hw->hw_vlan_en = true;
 	else
@@ -8282,6 +8300,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


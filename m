Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670845;
	b=4mmPJ3PWVituGMiICUpJqxl3+DV0GDtLj1d+BUcWzMoMsBTi7XNqFE1MuFuWtE4Fd7CK
	 jw/eQRxHeIsZsw3/ltSxESE0/+56+atmG8xUhu/s3s0kW6GUWJ6RMWZ/WsNvcAKpLCszc
	 /IOr3rrWrmvBlandLBrAKrYWjZ3mQ4d8xLIved+oba4GKaQFbobEWuYlohcd4N2AUwi9j
	 yDu2YxYTeupT/66No1uyMrg79WNMz+eWbfbeZgFOpYvrHast6ipGKbNbr5fmf4u+cK967
	 JVysrG7zPU1G3+XqshnmFWSCejQ78qc0fXTE/cp3REFvLyCt0KdAwI5cdNcICeMAqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=18Kw6YJ96sgsMx9N/Oo097IkhYYCv4syTAAGJvAwZ2E=;
	b=JqJvA0p1R7NLTzLMHgo37D9eWSxoLE/AZ5jy6OwyCpm8CZ+fXHs8GPZxn4piLdOdOmXo
	 DxzMCgVnsprcUSrO7on3naWcLMucRTFipdabTA8V51wLoDYo8pbQsjNAGMpzf+l+hRST2
	 gKdlnHqFnXa0hNCwMUQdI1QltU5XQLGBIstc7enzpEyNwMofe5iH5B2IDoi0Ho1PKRVY8
	 42bHBDX4Nhc5wIBwlDbwSB49yvexh+9Q+4lDFSo0kwqezQn7ix9ON2bv88OpNhRv+t82Z
	 WMwwXDE64/r+U12RD+SexzFcnF7xyiCGQd275Di3WXd3HvFqDajQdhdlefb3VHxO2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUCCLJC0;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E504606A336
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E504606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUCCLJC0
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57e468d51b1so1580009b6e.3
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670844; x=1797275644; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18Kw6YJ96sgsMx9N/Oo097IkhYYCv4syTAAGJvAwZ2E=;
        b=fUCCLJC0rgtPmBxiKP+TrWWRBMkQNazCtSS4u6CRpsvUjdKyc+iw0Q5UrXnB9Qukpg
         wg8NBk9ftCvjVkD58twI7j5zfYcHVLYctoA0TcEMJQOBkmF42x+ItEiGNshb3yuQjiWN
         sUE/WXIAPBL9ABUEVjIxxUr6z47ImN3IqsgvrqAwTJQ62VE/zQdqk6UcFsaRuA/kxrg1
         ufoTIfpHVOh92beF/EgLvG7iQraXkHjm4odZhh3m/UOVe1LbE/GlTQQMJTv3Vm6AIxIH
         PbYzBajDDAv7uQyxwguovt87Ifzkxds5Is2kCyUHd7OzWGdlx+1gYxP0jhAXAU3+GmuM
         ua0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670844; x=1797275644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18Kw6YJ96sgsMx9N/Oo097IkhYYCv4syTAAGJvAwZ2E=;
        b=TsAipiBXCcgqM1DZPKm8S9S3HjzeZQXZMNXaz3R3KJ8xOMWMZF7o2pRtYo2Ctf7n+f
         nCNgG5TXIr3hPk+qMzzLMGfU2uy9Pym+Q1tV2zJBMX0b8tt/lFI2bMEZ3QOXGdPaC4F7
         aBAj7eu8byvHvqsi19wL6cJsKdm/e5y/ueGlSjWwX+2IhHVMh0m5M6tiO/GoL74aTyP8
         cFCR3As/ljkk67RlQBu0ofw7We5QzxE99cPJBqryDBZp+Vw65Z8U1orMIFEa8KJgVE4j
         W21CNObdRT8DywR6iRbfHRkWUav9g/ChvSc1cwaasrYxJPMs1X0+4cEkeakXjpRwCus2
         IuHA==
X-Forwarded-Encrypted: i=1; AL+hErFAlnCB/lO/i0FPAUbPjGH/OgFHZggDBY5MEqjczEKgitLA1lDDoPfiqfJl7JVp4mh5EF/0JLKtPzSlOA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LgYjAKzl0J76JS7PRov6gIO9ZXAL58hPgWlZqIsrBOGoG/3dr
	CcjC5ipXT7O6CL8QGjPDWy2vnMw7TsB8NgiIKJfGs998nx1mvlH2LzRQ
X-Gm-Gg: AZFdTZfzkVhuZYvCLzRL9XTZ2Khz48iYVx+pPwOa3kXa2qLTEDCxNaleBdqfEQ0MhUs
	z8fvCVnZKRlpjyw5MfRfY61/4jPTB03QKgojcnKZbuKLGfMH4Usu6Jq2J599++kJlQ97ZwVMIG3
	IaqBGG2FyLMqXJaclcH/p5Q+xkEg1203EDLw7LMDdlMzlETzX+lRdosJnFmdXe0osSt+sjxDexm
	EP0v65G/YeXvvI6hqKqTOlcsSoL0XACUD9/uhj7GdUNk9O50JyJ8/FKTxctREfhd5hkK95Qu9t9
	ZMLXL9caXJmishZ3OmceTjZgCHB8mMqS8/HE53I7CM89BTw7YcpPoSbJVydLA2JLsQShqLzLZWA
	Dtr273AUvmZk3vx8FD1QYrFCMlL6NvQNIuwZ3oBeLf+iktVbS9lfW1Q+OczmD7qyKlzKUVLpUD3
	r7XjfMx1dMdCFI+0pT9vLJONk7dZeFuHte75uqnsu9lWGw0H/BHdVmmDyLOJ36netzERyAPfsG/
	W4wj4A2GgYNgfKW4jWpCsXRcmBT4XCRejkPX60NlynwsZaDj4W93uqkbFIWWEKzamZoP0uigX8G
	pKtiyfMq2o++RvmFYRe5YYyM8uWsE9bXPO/B0uM9MkPcyehp7/rr1wAyQfv10q6VCfW74PLF4L1
	QxESUNYdg9/23ZpDEsu1RYvGssx+dNC50pPOYP2lbPXxM264dpp042kUiQQS5QyX8cuuEH7WIkm
	/owbUSTRWvooQ/EGXlqdnx9+IY+ppi2l5EWyMZ90cvMD9ZlesK7lzhs54=
X-Received: by 2002:a05:6808:30a1:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-57f207123ccmr12104076b6e.28.1796670844114;
        Mon, 07 Dec 2026 11:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:29 -0700
Subject: [PATCH net-next v5 5/6] net: stmmac: add common RXALL handling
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
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-5-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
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
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  6 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 54 +++++++++++++++--------
 3 files changed, 44 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 3ccd84fad2f9..e6b630713a47 100644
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
index 7ee5a25e36ba..1698cba1bd8a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -354,6 +354,10 @@ struct stmmac_ops {
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	/* Change NETIF_F_RXALL on a running MAC, serialized with other
+	 * register updates. core_init() restores dev->features on startup.
+	 */
+	void (*set_rx_all)(struct mac_device_info *hw, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
@@ -451,6 +455,8 @@ struct stmmac_ops {
 	stmmac_do_callback(__priv, mac, host_mtl_irq_status, __priv, __args)
 #define stmmac_set_filter(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_filter, __args)
+#define stmmac_set_rx_all(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, set_rx_all, __args)
 #define stmmac_flow_ctrl(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, flow_ctrl, __args)
 #define stmmac_pmt(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index ae25a3f64fed..3760e77da34f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5641,7 +5641,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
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
@@ -6157,7 +6168,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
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
@@ -6474,6 +6487,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8284,6 +8300,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


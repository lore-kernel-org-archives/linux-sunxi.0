Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361485;
	b=qY/YKu0E5b/j0JsStPz3/F6gMmdfitHK6N69seDp8kgNfa07YxqDoVoekrG6r1XmDH+/
	 mIOnC7VmNCeVkJBGHBrpJPo/S5XA+cIutD6AJjhEFgT9/Ph/XiFXUgxnhNlpWHDvn/Ih9
	 veTA0+uxpr4AkBGyH3W122N2NcYnEwMdbJitj6bVcY6nvfARHp5M6JRU9pXb0T6MLH+7u
	 BDuaAIDYPAu1WHTcc4OfZubkmPdixHGmXyPFmHRmDSz5DL2Rc2WUb5iOIdMNOY/ChIgOb
	 pdkW3sK6ziL0LulVTu+wg/avN25NaLFdYc8oWJrMyV7iRfSNO1Haaup2xi4R4xpSfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
	b=iYFyM/vL9s1GoVwoFsdBevAzJQa4ZDOis+4KwLlQs4XUlJYH8rU49z2u1DVqD31SkWZp
	 bdKXB6qaCUfeHRI4EfH9e+StjP2gR8yvkYTSw0+1E5XJnC0VD2RaVwxa6pQLzeUAvkkx7
	 iTIvo5EiY3oXIg7wm0FoqWg+oa+GaTqm9lMo0vp1X5Er42rLG/SA2PrnC9pt70xQV6L6P
	 IeH047LF7qFUU2+IrIJ3dbLblP/1eMC0R0VNSyLys8h/E2dxI1N7Fi+IezddtPDZccUtW
	 IUe9hNL+T+jesC50O1Qj3M4MtD6HhEusivOSsRxPopmG6flNQWqjfhDEs335bkyXNNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FD0m2GHE;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD27606A324
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD27606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FD0m2GHE
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70b875f6f13so709531eaf.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361484; x=1797966284; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
        b=FD0m2GHEOZ2aZY1DYI4N+45+M1Gh5L7XTYvSOCI9z6aiO342gJplwqssD3SwNL6J6U
         uug1TFhJHTuMTwbQFLLIYf0+T6XBndfKT2NdzP8DEHRyvICJoXJel/M3SSOgyX2FB/Lg
         9+Djk+OGbjRNvmcsdWWZ09imdxHhaGJOojZ3A47E94PdKYkn6FV8j3i5sFt3QPbD6Cr7
         QDb4u5y7rHWwjNerxN54/6zugBd24mNp8jz943V411jL6OhqYLBJY/Lh+xOmX4adpg6C
         EJTwJNXbCH+3u3RewvI1/dMX33VnNaL0F3UL3wEgWZrroAv7lq3ASQxnhITgTAGzNk2g
         ukNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361484; x=1797966284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
        b=Q2v3+28ukFqn+mUGeMsIIl7fTBl/mH2tDlpaLszkjGEZsZXi8jLJJ5/XkHrXa/Tb8f
         +YzxU1+MwS2Ntyz1cl/NRMvTz98G2CQzMbdEXGL98S2ihV0qwaPzqpx+U9FODLyOOir4
         InHTP5jHDl/utHxgBzQYETS6QS0PuvSxyZIO9BAC5ubhwPCOobMWM1e0kZX6L5Vqermf
         nyaEbpoDVnajBilDMZkhzP9p/ypnzOpFh6RXYiKLoKANVKDgaMB8NafmRY6Ycj0h0QsK
         UEzWJGbYXW2iDXCoTRju/3wPmmha1Yu25HaKQWQCzxc5UbLu+4Yasgi1OfPbS0/vRW5g
         /STg==
X-Forwarded-Encrypted: i=1; AL+hErFpNUM6maaXQjdL4IBWH0Tc/Q6aVLJdX1NqfXUbdOnvbpefx8zcqYhGsE4lNYfRV3EqG+bwXKErRmus7A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNcROw9IxQLhHh7CdyCHAUjHWTPLv+OpEMLZczoujmWIQLcTwi
	YTBovZ0hEI1JrLFQtccEIaHe+aPcxb+Lyelbg3gmzAY4CN5uxsenCAVc
X-Gm-Gg: AZFdTZeST8Tm3akPNqA3uVcNdE2Ju7XDc6wDjiqbdttDA2Y+hm1hU0KYumsSmuxjw1+
	CN9xbke6cx74Cf0gC3Fg+hqbcerOJ2JUhbOhqOF3JVOCcj2Lupcm9tgbgXOtTwZ53OMSbIhC8Jg
	V2uAiTjIyW1jKELAvAqxd1sU4QSaipPCBmO4GetXhAk/1tNVTBUEgdZCROhzCl6ldSbxbigHis4
	fDWIS7HNVQ3sirfa9GFjZPMh2OQTarmBbqkee87G/Xo/kdLtAzKm1oapxbAIE5kCw6GbWuMF/Rs
	utJTvgLdjLSQHj7bA09v7ChKXQ8b3aZ/XdagYjKj/0V7oAsgU1udhmZUdDRbLtaW0KFGgs70Y+T
	hWpKrUBQJqTyz5mELQ4ilCAtrE0Phjxeah8oC13bF3QlayHD4lklJKrp69vCv0MYJX6tb0Majl9
	tjVrKlasLZl8l14E/tHpDwd5Ig5AhwlYVwcA8gwAV5MXMs2lbv64GQSDbkOI/v4F2YMb5jUqoOX
	5pOkMLl+UO34DzkEKn1hC9k7TyMblk4i4NGBteJObcJNt//CLn9QMVtngs+Bwr4FciVbm2BW8Ot
	kWKOLILzzW9VF8efCwaTaqbB1nI+AdcIXFPCuKddR28OcUm694HsR0/pVBVIJViIcRRbDbkmsuC
	6qesWQ/TkvPAu8zEptXyWmJPHWx77IdXhK80kAuT2cT4wmHzMgfsR0lX0YmUwuGtEAQVDv+zurn
	Foc43UiJR0n2vc74SsO93DQJV/IrO/e7dNr3O2iTb6+4TskCq4gLD3JT7mbf9lo0muhMu4jX9Wg
	OtD
X-Received: by 2002:a05:6820:c3ca:b0:71b:d05d:6a3a with SMTP id 006d021491bc7-71f5c9e1338mr38657eaf.1.1797361484005;
        Tue, 15 Dec 2026 11:04:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:34 -0700
Subject: [PATCH net-next v6 6/7] net: stmmac: add common RXALL handling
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-6-784f50f01fcb@gmail.com>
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
index 66de29f9d590..fa17ede76917 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5643,7 +5643,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5654,10 +5654,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5715,6 +5717,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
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
@@ -6000,11 +6014,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6156,7 +6167,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6166,8 +6177,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6482,6 +6495,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8267,6 +8283,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


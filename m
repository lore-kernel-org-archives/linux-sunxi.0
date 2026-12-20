Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735557;
	b=LsMY6YBac7BxLkjVpowvxVIsPIIezeU1rY+ZDhwHCBxlJ1uF9BdH+DejPZlQAfagMR/m
	 CFsT3jIBhGtG5Oc663VNq7FaktvIEKsY3GRPv6fXWVC3ppZS/9UhE+y3LliUo5nGcdtsY
	 T/HiAbsONCP7ZYeYXkcK85S2MUfBg3AmjoazbXeYiMKcxobYJPbgytdNZVnabpaXRr9LZ
	 BA4KpH+XW6YgM6HFwNE0z9RvtOoRPpSC9FFt2XDsKDv/e0leZ9ZXDtLE1ZFoNsFFPwjci
	 JXSa8wCssdq+9AhEqfbYpdhgg9Xmaw7oe5YoN6wcthLgvH4EB7AsQTPbP392NKoHiLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
	b=FG03+4k2C+gAYqgzkayruu4YCIw3psGEoNAO1fAO+4w2RMRJRMeTmcDt+P+nThlsok6s
	 bEMwyex6cz6stm6ovrHAddmPruWKU6DjiwejZcwV0/7tlaYyKHj0F0MTDykv0oGwRlb03
	 TFePKnXQlJgQIIS3K3ZyXr6CDz+R+rZ6ZtmOKXOrkAze1dChbIpL7dbLoKkN9nVyA2Mn9
	 N8cdlcKmrblKJb6XIEU44MHuc+SoF6Yvl9zr5jZOE4Jugq+ut55yg+6tAubV8o+Wa8/CR
	 VtUVcI1LETP7VqJWCUbqirH6KycDcwbuZ6HYzOuZYCsVIiS5FbmcbLkDRx9IBo4bsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aH3b4noZ;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A214F606A681
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A214F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aH3b4noZ
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86649c37069so731202a34.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735555; x=1798340355; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
        b=aH3b4noZXp2/45P0GxiMUdqi+tMs+lZbdE6Kygc3RdbCOiwuoTkeSmehLhGOLyAPww
         cObnwdHK2RC9Brzqp2EC2LHnI3JFZ6+b14UiQs1SF9Oquz7gVKbv2mLzDsiuugDOk7U0
         MRJ5Kdmw01uhMP1Wu8GAdDMEcI2oB4dIjHlc5s62CF8asrybYRRhHOK3OBOK/WTZC6qK
         qMgccD8NG82H5wYRozpeOPktGnKIKOCsxkqWMhLY2FOXXDzjhgHhJCnrTO+SAKwA6bTT
         2EKlwzXBqG/IT2V54XHWqgcitnW0UlVQPxWZQtQCYfU5YEwlg2G0W0vvoFCWYwkaB/4R
         ByCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735555; x=1798340355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
        b=qgh4AlP5nyTiCuCg3JetPVqk0r2HVlSbVqtVLdSlcyzP9nu7pFNI2Be2SPMuP8dToX
         WxYYUJhopSFYBSJMxbPFvLnxv9s1QR00p0v6yQ6JW6FfjhC/tCDZGPrESPfgeG1XnAlW
         9852VAV7zt6sPOTCKA0hI6Z02gJAjqZhubImkjLxsHI588xoajzi2mlBfu3PLeTDmD8a
         yoAZH5kEuGrZxTEGByeLojfS9AH3gkbntICQmSVKl9aYlGrVAH/jJPOdAaHAeG56kqQs
         wfaipKjpU5hcfWKef5j0tXxiXOx0KrbWpEm1DlV61bCHwqrk8EQ7h6dJuQhWrrSFpDEE
         uR3w==
X-Forwarded-Encrypted: i=1; AL+hErEvc9LRmyHDd7Y0KFBOI2go3tcqZgxHNb5cs2YaWp462XObzL2aosaKR5LPUz4n5njhesTjUzo1zeIY7A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPIiMrru8X5DTUN/3OI8Unc7jMIh+DwEhj0D42i/RUB5+62Qrl
	1hz5Q5XBBbZg5GyfOKm9gsNvj56weX9PIc6nrWpiW9wnTrgAhCozGOe2
X-Gm-Gg: AZFdTZeslAqTETRxmpGhfZDS+g9bo55xE4oJEZnuX0bIfilMbpC+eTAIX8/8FtmafmY
	8kL7YKN/B4rnPjkICgZjm28iDb3+2ni3TMCYfkOGGop9R9H5TKQT9RLYRvegg/VBe32sezC0/nD
	n4qjhewb91JXpsYXJiUOwwEseK2cIOHuILKBJpeVcCsw+T+TG9mTZhidQ+Pc8XL8x7aHS5DOnl7
	Bo+hLpz1zxskGraz48tciyJL01uKfsgAylV1LnJaQb3Q7li0v0n2sL/641XJcvF8npgw0KEp3ce
	bPcEFlY55mXAl1mvSMKa2rVkCBHtmZy4akab3S+WT2JxoG2jeBrUirvdG2Cp8VJ/G9zkxXbjkOc
	XmbqycYqSneop0iS+kPPLBMuAJI1PZ/6nRl3YXzzPg69SyDGc94pOSv00nulPyNz7he9Yd8uzQ9
	VsHYw0CyzjV9UGEgOlHe1xwmMV8wbV5hMFhbuMSoc9agRQdfFq0ku2AE9QPwvW8QwCxjW6io/5q
	qtNjcDG+h8nXFfryB32E0uYcFpp9FnMUWS6ec69eZx38UWbzcspyJUMYL1nOD18C6hDo/pLge0Y
	/E0njBffdwJbEhPyux4HE4osYs1OPDduAvB1sIsF/IXnk6ug8U4c5SWRk0RI5tqpYsvz5vdvAve
	sPrW/ktBcLs3d0aJgqPd/osSR3wrjxCcBaMhae5C09Ce9kUvcBZLWRYuDB1JeQjc4p8SuynTHus
	vBLo7VpXWovB+Jt+M/j+I0hOy70kUNyn8Y47tVAb/1wpdfELrMRp6sqI+gjn5KCm8RdQnBQCOON
	3M=
X-Received: by 2002:a05:6830:2684:b0:81d:c548:292f with SMTP id 46e09a7af769-8664ba81cccmr3024451a34.12.1797735555512;
        Sat, 19 Dec 2026 18:59:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:01 -0700
Subject: [PATCH net-next v7 6/7] net: stmmac: add common RXALL handling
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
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
index 443f45b1a925..2e0444a6e89a 100644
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
index bae4ea8f637a..bc2663ac5588 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -360,6 +360,10 @@ struct stmmac_ops {
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
 			   struct netdev_hw_addr_list *uc,
 			   struct netdev_hw_addr_list *mc);
+	/* Change NETIF_F_RXALL on a running MAC, serialized with other
+	 * register updates. core_init() restores dev->features on startup.
+	 */
+	void (*set_rx_all)(struct mac_device_info *hw, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
@@ -457,6 +461,8 @@ struct stmmac_ops {
 	stmmac_do_callback(__priv, mac, host_mtl_irq_status, __priv, __args)
 #define stmmac_set_filter(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_filter, __args)
+#define stmmac_set_rx_all(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, set_rx_all, __args)
 #define stmmac_flow_ctrl(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, flow_ctrl, __args)
 #define stmmac_pmt(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d36b0fae8025..5506cc2b9718 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5640,7 +5640,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5651,10 +5651,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5720,6 +5722,21 @@ static int stmmac_get_rx_status(struct stmmac_priv *priv, struct dma_desc *p)
 	return stmmac_rx_status(priv, &priv->xstats, p);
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
@@ -5808,11 +5825,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6005,11 +6019,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6161,7 +6172,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6171,8 +6182,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6494,6 +6507,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8276,6 +8292,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


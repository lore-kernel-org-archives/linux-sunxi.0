Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192768;
	b=4aVrkdkfenKShTMUDmbJBKBpM41aRBKaHtoEeh9C2e42alWjvgUcPzCEV9DNLbsXv3FZ
	 2+PaFAD4yUrjWk1wvtOaOueQfAxjR/ohkiPjQ/WBsASgnNHG2NcP5hUyv7gN49w6+IxdT
	 +oFurAzMaEYZkocBMKYAwJZtfs5SE/fWxgzs8f4ioJO4lH01CfAdEaBUt6bEZLl4VBM/Z
	 NolsON4HXSzL9tthqNN3iZx9s10S3h+WwK3IAyz33J5psWBpVSc0rjELZ78FIbdtci+lz
	 mGHjfiVU1npLA0ko8hBg3iU7FbsJqknAO5lGOxV5frLvqhpJTDFHT0QiTG3tDQWRBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
	b=gDG/tjWDnBUuvX1EDhN0laFEn6fuxxDMZKV0zOF6T29WcSNvnofW0F9YT3mOgph/qY46
	 7wtCaDAECuBoDvOYOkUN2HIgwEBaoS6Ae53PcVex1ewF3A/Dns5f3TlMwZvlOHm7D5FFB
	 qEo2iUyy/4yOHodOY3AWpxxTFIEtEKj3Xy/eGPM8wjI/WtDsDPi9f/gwLpI7R68Vo9geE
	 ZnCTKSnw5wRq8MzKyl/yRUUJrY27F/IWx3bLVALXF4qKq+YqADg9fYKSuEkkpJ6rGHfF0
	 ZGyAyLJj4Y+tpdzqCW7zEQq5UbQ0i86hurk0AbIf3W/5gQFoFus4zK0tc86gKFnA5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtPczJJV;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7225606A329
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 06:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7225606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtPczJJV
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4d3dc583029so2308115fac.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 22:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192767; x=1796797567; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
        b=gtPczJJVBW6+Z+8zuzlJXlMmvGA+yvNljFpI1vH4zGmSC/v6u08hHhaFMAPztNOycW
         EyLHzLiMbdr0ldeXxiVan7JPOo4J31slgmyUGeoQtTNXUuEF91iRobd2bpK9Bq8Rp89p
         KudzHu9BKLq8BteltWaDuCuvWPLvPosKVkt4+fpacJFI/pigl0pCWkbOCFIgNdRJ0YMF
         MQM+zkD5nBiugGmhgzDCsHTpD+Bu8W3X4p8YYzOPKN7ySH3LtSuXM8SgWfV4l6Mck1py
         m66UipDh68zY0FhXwHFaBYZoHIYYXOSNApKIHz/+L0l+sm0WmJ3/b96pCTD4AgEaBjlK
         IoeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192767; x=1796797567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
        b=SNXG3N8ASqACr+EegmS9l5DxdW0dcRyM4hSk8JUZNNd12TLPccnNJLikNrttesDHgv
         FOp3mt+epL9zYZufhq8+mPMNTKEjKnkEqVWnBHx1h0DQrPGmBc56Y+seChiV7hQL5oKa
         ePDF3G6/V03gBOrzGb2yTHNpLIpxLdZa4p47pS6jCqP4EVPYgAnc+hbeg9f+wzQSUz5l
         OO1pnlzw7TYvcZ3fK7u26zLCigDtWNUA4iFpwQ9G8FkGYcVL4VwuAnO1qvn5r3wYur00
         /ybbzk6IgVfg6FyRPFOv9QEiJLH3RES3VttNNSlYjALDJ2Raiq9zzHiAWxKa/vgLeM2j
         8OeQ==
X-Forwarded-Encrypted: i=1; AL+hErEHPfcRc6yJKtmEErXNDtTr3ZeyTX5+ULZtTeemS1LqtzyXs+MLbWHG3xNyyvnOvliT//bLD0buBF6iaQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8AFo6b7hek4pDOeJoS1Qk2iIXsywM/PGiMmunPdXcWagE5Aobb
	/NPjO41YHXZ+Xs2eR5+qLkQiIzmtNhd0vQ3jL3z5Ckt2oOu38Xkfpm8g
X-Gm-Gg: AZFdTZfnk+zcRe2nV2oSatZfNpH0H+HYPpZmay6HtdgDM03YSZ9iZ5pFSFbFRfaQ8av
	KgUuS9gKHRzjOf9bSI6CNftMUCPwl31ITzuLOnQwi1ugG6WGe2Rz9Lk68/t3Ns9LUjpkuGfJyUz
	oOQg6WrKHhN+8KSqZxnT5t/93iMovcWKYoZ5OYXal9ua2J+PsDBeJF2RI8ERMdiGD282h5hCjmX
	dLoeLf0OicJCj/TvlR0cQBBL2TX8rCVQSnGaFPt8bl0NW7X8UeQgw0GSBU1+oDCc1YXbkwBatjV
	5tYEq8OsCL8AxoeAkX1rFAHoTfgF4Z1TE7sakOKvU8byrEVNV1b8SEwOSt9R4OSCJcEHcWJUrrU
	cU2bYFxNROTewB/GrfHYR6+IjJ/Gj+VJsyBz3k+pDfA0Y5NWJzqdA+3Awtwb1+0pH1zGAmVv7xB
	Cmh01NJ5IlWH/ahqwXAQcWeItPusMOkOYFSxND9kKXFY/kv8ZuXkMj7LkLlQvv6Ji6//4fB3Siv
	ah2+ojhMbUo/077n4ussHUWIRBrtf/4BmKxCTi1cLh5/Zk0W6e8jtqEITu+U0u510ue1Gmqmp5w
	65NvLpVyjMFPoVYGbVmt+eGYwycKZOnO1NC0S3Rf+nbFaocLtCIN95mUmiaSywNPbaf+Eii+M8Y
	AKQRy5FE5M2PUhvF5pimCYbhV7Xggd4NV8eOmiBSlVwjNT9E5PUklyfp39eV+Wqo4fwJ+nOeDDj
	W2e9wErfmRLwhMWNpPf+9FH+6Fjdd2LCNBzgxjkbbCuPL/oqj0IjrnCg==
X-Received: by 2002:a05:6871:5d18:b0:4d3:7b1a:88ce with SMTP id 586e51a60fabf-4d37b1a9334mr12575696fac.54.1796192766704;
        Tue, 01 Dec 2026 22:26:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:44 -0700
Subject: [PATCH net-next v3 3/4] net: stmmac: add common RXALL handling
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
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-3-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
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
index 706feb7bcbed..ab959ee3a5dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -360,6 +360,8 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	/* Complete frame with a wire error, deliverable only with RXALL. */
+	rx_error_frame = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 9ea76de030e4..81c8ac3756a7 100644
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
index 70157efc2255..8102a72c52c5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5646,10 +5646,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5707,6 +5709,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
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
@@ -5797,11 +5814,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -5995,11 +6009,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6161,8 +6172,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6462,6 +6475,11 @@ static int stmmac_set_features(struct net_device *netdev,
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
@@ -8276,6 +8294,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0


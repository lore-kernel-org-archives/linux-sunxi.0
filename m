Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351885;
	b=dqWqtYKyzliznrHCVK9yKQJj6HQ63rfmBoq0ZdR0dn94sgI6HPWbiB1Jgm2fTFGgh8gi
	 QgHRlnFMMbTYMIHc2csxR0IiQB9en1Yv440zap8IyljMdNsmRrBz6dQnZyCSCQNfzasXB
	 H/nxcA17Gm3/5ILpMvOzaKLUOdNEp3Q7u7FNoT6GsgAshPhQk/9diPLLDhScSipvGdbI+
	 XnnH1PmyHc44mjLW5p/bNY+ZqDUdjiNjXaEWsX/OVeP/DKgJ6p6lM4SWhcxP2VOUiLmB7
	 8ThgZYxpoNh3/xe+JGfecg7GDVmoAJ4h+AmZnlGhzrMShHOnaQAbqSaVOTJGZ1e2NvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
	b=ZmvHnYLxxUGga72mNAWMU8jeb1N5POJ/EdIN/aOy7abcYfZEe+XYZ9gb0sPhsSDMQXHE
	 Uz/kQSizOs2f4MJcVsjeHpDaOscsBq/mp6VLG82Gl2YIFIUExWDgvfoZ/u6Da/JzFkBlX
	 3XazSrZHKCXs21B5b0ZV4NyjSTdYnnzxglYCB3YoU8QsMpmHV5EzSogRM+Z+uWnSVCAAG
	 JKuYBFD9ka8200TkjsDfvs9rJ5MS5GPmhvm2tZTEkol/GpTsd5XQrt3UKqeSRgeye0Vo4
	 Q3J93IP46PpYDZ4w7yxKbvfk4JJibwqIHro9YMAgs9llxrZ59/MxEiaUuI9q7fyUoVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNA627Ve;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C853606A33C
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 02:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C853606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNA627Ve
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b30ed75a1so254861eaf.0
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 18:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351883; x=1796956683; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
        b=qNA627Ve4DhALH3MmWG+rg541jVz5TJyIUSETpE9qsIomA2wkJCuqevoj/KPYgPRQi
         qaASTCWlpZLZKY6fldC5d8YIpmPZECYO6UdUBBNEXKuTcZW1KWYaWUruXIH6b9aRuIyd
         j6h+fmiLAELT8xz0v+JrHDRPmHPqUlDRFP5VknpKVQrBTDtARADAFOPtLMoq/4j3TT6K
         EFlC3WSD3b1y8gDFvcS8Nz5DdyGY1+82dnu+/vIJlLIifB/9A5AmmFgCk7AclTLdCmjy
         +gYpvaTLrR0QDUAw2AOU4bd0a4Hasv10qMXSfAaEbQK3Sqi4eqCtFZWNTgWRx6IBAGYd
         jExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351883; x=1796956683;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
        b=zZioVeYDtEjIuyU++AVkaZwGea6fo+HxwlIwjL/kBL2fSiUJK1x5n0i/EQGOAOOCTW
         bx/oHbpPnnD6sAy7yKG/2eGAe4s8XXo5ZYEo7eQiJT9Ox7BKpR7zH9dW6PZ81qOnGOpm
         Pr1f2j1dMx7WvD6GJgeSzi4QpO9lM4sZ2nKa3Qx+qXO2QdDNPHhB8a2Pe4xBxzWOy9JI
         muzlHnvzDGRWhczIYX3OGlseN8ducl45NPFtjVBUJ3DrVhPMe7zWGnzN72NfdKggngSW
         FtTwmZlhOKHDyFFehoD1l5VSsJzO2YHVyQ4zjINBj9ZkKUT8U+RxLjitxl17IKTOu2sH
         35jg==
X-Forwarded-Encrypted: i=1; AL+hErEhkzJhiBPG6HwPXcLHop3Z78eHQ8Qmm0XKK7FTkZB9eriyxQK71xGg/KbQ75pvMNWBgg2egQ7h+6cUWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/T381pEjVcYJ1lXIDMbyt3X9OUndx0jRvGamf6+NY+jRE4iA7Q
	nIzLypxdaca1ofTTbztXcQNucLBd8rYaPO936UE8d+v25/EYNc35mhVP
X-Gm-Gg: AZFdTZdwDzIc7vOgG4aGGPyrtiXW4Y1GBLwuLde1zSpYk2B43f78Fahab0RimZKRTj7
	n7qXJoxYhMH+xxBp2APKOPY4jd9PcB3BC2YdYIWUfm1wiI+zLHVPI6KkkAbIb469mjSPG0jtNSE
	WBcINeqAvq/hKxFh2gk1a0ky9HeHbwGeZnnxoI7SmB4+dl4gEJGLWAeBpWRcGJyUidyv5zARjS7
	ZsELPcMThw8esXqUDyvgDEMJ8tnn0ZaNtQFlRVkSV52qvP/dy7o6NTgE+c4XVI7M3h1+x/Nid7w
	cSJ14UX5cpURGtV5uHfjVdAcKrE2IBbIjz3lWrxvFrkWOxhJPj7RXGrTEk5Ds1dj70RvB+Bvlbf
	a5nswVx6T8GTk277dQTeuTCk4K4RBEyAtVqBPVFrZ7ZljZmCat3Fw67I+cM4yVMvIyASIWcbAKY
	GhUQWhSS1jr6iRUC5MCk60us3ZeaGMoDYro9J8zgCllg/A/NtYa+w5Z8uTb77HpNGC2VR2P4fEB
	zgiH4eA1EhNnjfQtwJ0bv4rN072j18yYa5eV2FLaJUQpKEBAV+2+cwoxmXB7mak9z/xTkeMNhbF
	yPFfYWFZi41Y196s+IZLBDPchyOYly7OoUDaH2gmEnpckl1JskVVFOt/CGg4xzUoETFJTbDYJAu
	HbHcQmNCw81XgpHh+JV/nNtTX530sLKOkj9HoHL4TT9zOFNssaYlc4DkmT2zQyUwwxq07GyxwEH
	y5YgO08TgcJqNKg6QjBaIFmfBYefn8xY0X227UQQrs/O4ZMEmBo9a/Bw3RrpKXSN2cX3Sm8FjrY
	zED
X-Received: by 2002:a05:6820:1ca9:b0:6da:3a3b:5270 with SMTP id 006d021491bc7-71bf21ac25amr617250eaf.61.1796351883455;
        Thu, 03 Dec 2026 18:38:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:38:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:48 -0700
Subject: [PATCH net-next v4 5/5] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-5-af22aec6ae13@gmail.com>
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

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization and
update just that bit under the RX_CTL1 lock when the setting changes
on a running interface. Keep error forwarding enabled in both modes so
checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index ada927fe943f..51209d8cfbe8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -194,6 +194,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -653,7 +654,16 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct stmmac_priv *priv, bool enable)
+{
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_RUNT_FRM,
+				   enable ? EMAC_RX_RUNT_FRM : 0);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -1067,6 +1077,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1140,7 +1151,7 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		return rx_error_frame | csum_none;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0


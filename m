Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351881;
	b=arKR7jJo6XW1CXZiB8nEazEJPnuBRgIjKamOxxN3vWCGlkxdghbm7eB/xSS3lVKAOMsZ
	 W8WV1xFTCUytoUc/MPqHCE4FnBAUhLNLxUYkj/TdCrPTOBz18887jLszo5G/nCGdg4OLB
	 EJLNNWDsj1kfzL574fJTJV7bUrb7KYP70KRKA/Gi43vcSb6LfryVWVrMb8wJ7JwNJZpGM
	 jzwp6M+4nqvidQL8a8jpefZO0EnkCA2e+8NV7QyWtxJFc595PvcbH5V63gO5udu3lNzKk
	 6ggO2vUZxiRV19iuBRqLy+4isknrHPLGdaTjEq2szXm5dSDCDP+jdCFJhkj/26DDGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vcl/r/LSFtGqKNTR369PWTYnYRkQ7s0hipEtCVlYrng=;
	b=k1/j69uLbrBgXtq0P9EJT+yWd+o9afTHpPlrfiCXMLEtnJIdkQ9nEH016ADEAjI+Jzek
	 9PzQjQksB6apDU3brzxo3fkBeooJJWjlWHrCwZ1axO1EDMPaOKbQCd+XHFWHPcDKb4VGb
	 /zLnSPhiUIfyJS9hz1BHW2t3PKWC/T0yfr8mQdK02/Xtr4yw2WSk901p2mYgHkDnsmi7h
	 hV5IgA6f7/MhggNa+5NCZD5CnAIPxQ6qPbTUAr/b8IL454QJkp+xJk0dGTWUUjY6D3fqU
	 QYxdJISdl09WVCHcCTDS2d5+krYkMRpT4UsQpgBcJpC2ycU3FNXkabrPVMwNJ1zA5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRtk5yav;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2828606A337
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 02:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2828606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRtk5yav
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8451a619da7so362043a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 18:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351880; x=1796956680; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vcl/r/LSFtGqKNTR369PWTYnYRkQ7s0hipEtCVlYrng=;
        b=aRtk5yav0EoRQp961x0ImmhTU7+vOJSS/m8yhW2J/GJW+uyK8452q4VzJjU78OwLAr
         i1a/gUfO/D8vs+cgaRhsQVBMi3Qe38kTP9kd5ykrIIoWWUMoS0N5ly21h62FMtqSzQxM
         15gCV45/7o7kRndxKiAdqj/ikTsE++9+1vUfdDbClR2rD7pxlQ35fMarNCCf+/zbzWQA
         RZ89NfCVZK8K8BAhO6VWlYCv/M/kZgqqw81F95N/J+LWcZ+V+wv+m2eBxw4DKCaZXq5k
         9X/9MC0jcy/bSMnK+l14m03V5nhbQALTrO6skSOUeLX/TMpxQdBoUNhzLx32vm80cPC8
         vVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351880; x=1796956680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vcl/r/LSFtGqKNTR369PWTYnYRkQ7s0hipEtCVlYrng=;
        b=PInbJHfOxFcDPNRRH3o8EZAgbZoOduQdcxMwHeano1uwSHzinM2pKMlLnwyyIajl2e
         2bVAVSVM0XkIxDRuaOrAvV2yMZH7gJecRJhSSVq/32XXdEGlUHKIn3pp7rPVNzw4XE0y
         pL+skWbMuDtySIoBze8B9ns4YN6nTTH1Tf0DUeB5oan86xh6+9Fd1k1TgpYUbM1Bc+0Q
         YiZ6bGPf2ACKNzi1bYoU3S+brc8FtBtJpbyMkniflhgjJfvaWEp9DsRhineMtCP0nu3v
         ZGWh0+odDLEZS49+VTgq9hwLv+tbJEwHXbe/a1veG9No3Ktbr6BI9wNd3VUGt5U94MtL
         jzLg==
X-Forwarded-Encrypted: i=1; AL+hErH8pAxI/s55bFed3C+DpgTu8ZZ4XPzUie8pAPNYSzvOS4GCerjx8XxJ+LuhV+dfSPv6+ROp4aPCm0u9Hw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Z5woB0Vm3jYxvHFp1Verg6z6E+quEtl1NmBgOfUhUAtB/ABSG
	DX2qtSLQdgt0gVv6BA/eeNoWViKJ7bSZWWzhvCzeyHUjoNmew0oqwSco
X-Gm-Gg: AZFdTZfXrOfAMvh7j9z+yYOgFqd8AgFH8iY18iUZaG8Wku4UlsvJAmMm8VZznQICNey
	CRY4tyZSBxuFIUYSeJqXt7AQLye5e0NG65unJLzLSpZ3rXE4YOuUnS8dTopC5bXosBIVi1X/mJ0
	iV8Q2spD+LRuv2S/05KIyy2sk8HYpvTp8j1G8pixwMvjif1uvj4XHlkVpSqpjG8N3JNWyuSjvrS
	Oyp0hoEV2y+L9i5VmMDqaUrccJfGpwS0m3OQ7vK0JLxdiwoBaLqWrxN97xNRX22ScRaTwZYuxjr
	cZpxVsSG1NnancTQ5r2Gway+NbbFkfdIs3EWIqW/Ohx7/vwPckb/WNrrkZP8VRQjviKQcOqmoSQ
	ypVA1hjSctzHYnaX6wQ3leDqLZv0H6eCqYNk0XucWfhzasKw2lqAtJ8pwB3+bxHLvKswwl4TQ7A
	VNFPb7ztkfjbsP+ZJ+vviL6IGVXhcmOCzztdEyp8UBLq/T2Je+LAtcfvi3JspyCAjwQEkoDdfV5
	Rjxui+0rbJW7F2wXWN0VkBeQnjkkgsP/f21KdlzvjEmJHnJm6BeSC4kKmp9G42APm4iQ5DLMN94
	JeXLafAWo3P1aJXqVc1BKcGJcqydtMi0OCdpTV93riXn4TFNu7oeYVa8WDuBY8U6QI6K5cnZ29c
	NjK8PZYXExZf0EpMxV2EncyTM6vi0p2NgnEhshiwMoEl3Vuht9Cckn42uNezfFgCOX+cqdKyaaN
	jBtHaaUAgXtvqbhWKMfkBjWLRyjbZYWRLPL8+uJhiKE3XmzOdDa2bEvjw=
X-Received: by 2002:a05:6830:438b:b0:828:d647:3324 with SMTP id 46e09a7af769-863f89ab61cmr876127a34.13.1796351879855;
        Thu, 03 Dec 2026 18:37:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:46 -0700
Subject: [PATCH net-next v4 3/5] net: stmmac: dwmac-sun8i: serialize
 RX_CTL1 updates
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-3-af22aec6ae13@gmail.com>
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

A link-up event can race with RX queue reconfiguration on sun8i. If
phylink reads RX_CTL1 before the queue stops RX DMA and writes its
pause settings afterward, it restores the old DMA enable bit. The
opposite ordering can lose the new pause thresholds.

Use the per-MAC register lock for live changes to RX_CTL1. The DMA
start, stop and mode callbacks and the phylink flow-control callback
now update only their own fields under that lock. Reset and core
initialization write the whole register before these users run.

Fixes: 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when the RX FIFO fills")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h       |  6 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 75 ++++++++++------------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |  4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |  4 +-
 7 files changed, 46 insertions(+), 53 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 95d272e87524..08de79107c50 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -655,10 +655,8 @@ struct mac_device_info {
 	bool additional_32_addr;
 	bool additional_64_addr;
 
-	/* This spinlock protects read-modify-write of the interrupt
-	 * mask/enable registers.
-	 */
-	spinlock_t irq_ctrl_lock;
+	/* Serializes updates to shared MAC control registers. */
+	spinlock_t reg_lock;
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 8377dc798537..ada927fe943f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -21,16 +21,12 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/regmap.h>
+#include <linux/spinlock.h>
 #include <linux/stmmac.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
 
-/* General notes on dwmac-sun8i:
- * Locking: no locking is necessary in this file because all necessary locking
- *		is done in the "stmmac files"
- */
-
 /* struct emac_variant - Describe dwmac-sun8i hardware variant
  * @syscon_field		reg_field for the syscon's gmac register
  * @soc_has_internal_phy:	Does the MAC embed an internal PHY
@@ -449,25 +445,28 @@ static void sun8i_dwmac_dma_stop_tx(struct stmmac_priv *priv,
 	writel(v, ioaddr + EMAC_TX_CTL1);
 }
 
-static void sun8i_dwmac_dma_start_rx(struct stmmac_priv *priv,
-				     void __iomem *ioaddr, u32 chan)
+static void sun8i_dwmac_update_rx_ctl1(struct mac_device_info *hw, u32 clear,
+				       u32 set)
 {
+	unsigned long flags;
 	u32 v;
 
-	v = readl(ioaddr + EMAC_RX_CTL1);
-	v |= EMAC_RX_DMA_START;
-	v |= EMAC_RX_DMA_EN;
-	writel(v, ioaddr + EMAC_RX_CTL1);
+	spin_lock_irqsave(&hw->reg_lock, flags);
+	v = readl(hw->pcsr + EMAC_RX_CTL1);
+	writel((v & ~clear) | set, hw->pcsr + EMAC_RX_CTL1);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
+}
+
+static void sun8i_dwmac_dma_start_rx(struct stmmac_priv *priv,
+				     void __iomem *ioaddr, u32 chan)
+{
+	sun8i_dwmac_update_rx_ctl1(priv->hw, 0, EMAC_RX_DMA_START | EMAC_RX_DMA_EN);
 }
 
 static void sun8i_dwmac_dma_stop_rx(struct stmmac_priv *priv,
 				    void __iomem *ioaddr, u32 chan)
 {
-	u32 v;
-
-	v = readl(ioaddr + EMAC_RX_CTL1);
-	v &= ~EMAC_RX_DMA_EN;
-	writel(v, ioaddr + EMAC_RX_CTL1);
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_DMA_EN, 0);
 }
 
 static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
@@ -546,24 +545,23 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
 					      void __iomem *ioaddr, int mode,
 					      u32 channel, int fifosz, u8 qmode)
 {
-	u32 v;
+	u32 threshold;
 
-	v = readl(ioaddr + EMAC_RX_CTL1);
 	if (mode == SF_DMA_MODE) {
-		v |= EMAC_RX_MD;
-	} else {
-		v &= ~EMAC_RX_MD;
-		v &= ~EMAC_RX_TH_MASK;
-		if (mode < 32)
-			v |= EMAC_RX_TH_32;
-		else if (mode < 64)
-			v |= EMAC_RX_TH_64;
-		else if (mode < 96)
-			v |= EMAC_RX_TH_96;
-		else if (mode < 128)
-			v |= EMAC_RX_TH_128;
+		sun8i_dwmac_update_rx_ctl1(priv->hw, 0, EMAC_RX_MD);
+		return;
 	}
-	writel(v, ioaddr + EMAC_RX_CTL1);
+
+	if (mode < 32 || mode >= 128)
+		threshold = EMAC_RX_TH_32;
+	else if (mode < 64)
+		threshold = EMAC_RX_TH_64;
+	else if (mode < 96)
+		threshold = EMAC_RX_TH_96;
+	else
+		threshold = EMAC_RX_TH_128;
+
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_MD | EMAC_RX_TH_MASK, threshold);
 }
 
 static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
@@ -771,16 +769,13 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
 		v &= ~EMAC_RX_FLOW_CTL_EN;
 	writel(v, ioaddr + EMAC_RX_CTL0);
 
-	v = readl(ioaddr + EMAC_RX_CTL1);
-	v &= ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
-	       EMAC_RX_FLOW_CTL_TH_DEACT);
+	v = 0;
 	if (fc & FLOW_TX)
-		v |= EMAC_RX_FIFO_FLOW_CTL |
-		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
-				EMAC_RX_FLOW_CTL_TH_2K) |
-		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
-				EMAC_RX_FLOW_CTL_TH_4K);
-	writel(v, ioaddr + EMAC_RX_CTL1);
+		v = EMAC_RX_FIFO_FLOW_CTL |
+		    FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
+		    FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);
+	sun8i_dwmac_update_rx_ctl1(hw, EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
+				   EMAC_RX_FLOW_CTL_TH_DEACT, v);
 
 	v = readl(ioaddr + EMAC_TX_FLOW_CTL);
 	v &= ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
index 66337cfd9824..78eada27ef97 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
@@ -70,11 +70,11 @@ static void dwmac1000_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) | disable;
 	value &= ~enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static int dwmac1000_rx_ipc_enable(struct mac_device_info *hw)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
index efbe2ec4c213..8a30856b3a79 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
@@ -71,11 +71,11 @@ static void dwmac4_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) & ~disable;
 	value |= enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static void dwmac4_update_caps(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..ac8546b0778e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -36,11 +36,11 @@ static void dwxgmac2_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) & ~disable;
 	value |= enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static void dwxgmac2_update_caps(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..df7ce8051ff5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -341,7 +341,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 		needs_setup = false;
 	}
 
-	spin_lock_init(&mac->irq_ctrl_lock);
+	spin_lock_init(&mac->reg_lock);
 
 	/* Fallback to generic HW */
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
index b6b5ef7c8fc4..8b1ad7e1445d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
@@ -73,7 +73,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&priv->hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&priv->hw->reg_lock, flags);
 	value = readl(ioaddr + reg->int_en_reg);
 
 	if (pmac_enable) {
@@ -88,7 +88,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
 	}
 
 	writel(value, ioaddr + reg->int_en_reg);
-	spin_unlock_irqrestore(&priv->hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&priv->hw->reg_lock, flags);
 }
 
 static void stmmac_fpe_send_mpacket(struct ethtool_mmsv *mmsv,

-- 
2.53.0


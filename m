Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735555;
	b=yo5el33NP1Oq3rqXhvPI8WyF3JmjTYpfGFOjcBNpYoSH5irZjMkU4mwTMqPY2fWq9FHa
	 DCt6MNOz3AippKe9wU9wC66apkJD0RHXzdLkrcj3EiSOCgXrksbdj9fHX6+FyKQZbfjZ3
	 NcNU9Ar6BMKlqvt2fe279YoEHAxuWee6elYwbUSMA/DOrQXtDRWA1Yf170076AYWHqd9M
	 RYib6tFGggriP1UNWLd6rngJzdJtLN9g5P/Dr88ZA+vfJT2a2waGN7T+zOm/gI561WHY6
	 NDAGVnne+c2ASz80ggIQttjB1AvTHS42P6OJZ6ezRJLNQHAEq/x71ltPHe1ATF084Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
	b=TULYKQzX5NZmm5Lq/RgnnwNicXzmY3HdVjNWHkXbRdY2Tm7hgmu6w4bNGeJFNYB74468
	 yWPfHtFVQiNCnnWppBHvOqXv7k8UWEgD140b1JudDUsW3rG3t1L6KNlVMrf5WJ/1kUHVL
	 b3cpHpJoT+fRMuzvrORGtvUQW+nI3jwEedAPvMcNusIlnqw3C4BlQdiaSvYKXlTVV8C5n
	 05Ug2SacbwXM8E1vXqBu9ptfLfUyXt4GAw6SEl+WuyuZaN/EPVQycyIf29hg3P5aDVf0k
	 WctAofdvaNPKNKGm9kpT5ZKauaXyCt2/PVQEAD0o54gK5WPAJ8F+uErX9GjbxCh17mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcXZ6zAJ;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7644D606A338
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7644D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcXZ6zAJ
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866530caba5so350772a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735554; x=1798340354; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
        b=HcXZ6zAJgFNwz8OMovm5qwnhdTXvqPbyO2tzNISLLYrcWBC0KQZ8hAVhsULuj9teyl
         WMSIo+NqtKGRX8UBbjv4vH7npBAyaN6LsGnhUoiyGmSqOZTP/uyycpmVbGAomF9da0pl
         rsIz8AkZGrC+bM6EgIK25D+dhc8hq9F1g0/1sG8iuQ7dE9h/geW156TSDABxLvhGlZj6
         ixa5tH71F/7tYazFx4HS+aWj9UYf84Epu0dq156Dce+QZ/WNiCvBHIjf39Q0jMxe+bUw
         JaD3F1hIT6UG43DRbMvcfcAbuS1nLgaHMaBJ/b4vTMSTAeD+AUojiQVS92nwKpisDSDe
         uWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735554; x=1798340354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
        b=f7dWmIEzg2P0JgHy1PkIP3BmcdUM0zd+yOMIYAwG5KaAEYAdra1Eh1WHvtDGqa8bCG
         aq/W7pVXWah0wON4hrauwB8kv3Lni1N+XyX/y2LZ+DzS99npbqL4j3hG+UCJygbsNfe4
         y+D+we/NF0pbdAdh8jFqLHxga0EcuXFKMllIz8gjD6OfdO7aeGWe602EdE7dyHS4X6FY
         NZrkatwsHTM5TEbhCcvsreRQC8fEeQS4lTZS9dew7deWaG/wKD1MhxOqkScyrYYguTqw
         KoOMUTumqSiO0pA1hpMrGx5tgvFQXTOnZ/44mRQtyYEjR9rYhQLhXPSjdxjwHCkUZbSU
         eQFA==
X-Forwarded-Encrypted: i=1; AL+hErHr0mu6JfVISBEsLQC0sAc1OOpwp7hU6KFqZEQ54XtDnkTLwsAtEDyPmJXY0fsQ+V48fuN4x6MA6vtWvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEjULX2GelTyMMTDM8A2PAlF1j0r51goj0QmJ1LGW4zBcIfT3JP
	v7ljezX/5i6iSVyc9TSbSnA0HYpSdkINMxbX9ISToqmRrjTA/Nf5ugfs
X-Gm-Gg: AZFdTZcjZL7IO31ubbRpQ0e/nGqj21s9ijAx0813bcBhEFe4HfgWQnAl3Bw+rM2BPRV
	QH5TSVjZIr1npjVU6dGaVlFyYJDNz19JgXzx/AGd7kTZjPN6u1otMqi3Cz7Mt4JrlRm5E/aT+zR
	WndJS6DY8GDVyF3eL7KXRTBV5yHpOrXn4In3w2cekkzbZoua/atSE88qpsfEUc/LRpZ5a2BVsoY
	4BHcwmSpw2lRluwInlZhQeye4I2PzbZsKi8IdNwT97dRj4KNQjD0VZjncvyW3GHATOTmjce+BDz
	CESJw+nxhhubqwOHnrNFjH0ulCt0TFYuhUhwkd4bXmUmEVHzwl5P1JRy4opJw/WCgraUPQEeqMI
	qIM7t8EZAobojTzQALTTFtOK3Ojbik2K+gpMA961AVIGpjxLbECVt/nLIdwfeKDJEmLuN10U3rK
	HH9g9b/LdsYCkOJUIAxIYnfAxwlchy4GQK1rT+mS3OXzxYwIircZFjQlZ8ZReJYhMfLWwC4KrSm
	WwUq1neoYsft8s5YNTbmHW9XfsjlPIuABQVtbfOO84Ljo1gkZ9j+hg4KE2cx9GpkTiDRPW8Uvep
	Ez+YvS9O7Is7HZxLJyyarGG3YG8Oe6DNfnqfsBDhyoJjx5ai141df2s2oQC/zj3bYJfUAK2TneH
	j86nW2vSP47PpCVcNLAduRZ+ytS4m+v7FGVyhsZsUINhB09m8+onYIKhW+jSVWHTSV3B61jFfOb
	nnNQ44QEyCooWr8S5sEtlc4kgsGLKtfrsgitWse2zIREZZ6PjKMNOBmtC63B7adlvqm989WNtwo
	CE=
X-Received: by 2002:a05:6830:230f:b0:866:3709:c57 with SMTP id 46e09a7af769-8664e53584dmr2245991a34.4.1797735554394;
        Sat, 19 Dec 2026 18:59:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:00 -0700
Subject: [PATCH net-next v7 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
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

Attaching or detaching an XDP program during link-up can undo the
negotiated RX pause setting. The XDP path stops and restarts the MAC
without stopping phylink. If set_mac() reads RX_CTL0 before flow_ctrl()
updates the pause bit and writes it back afterwards, the old setting
survives even after the MAC is re-enabled.

Serialize the RX_CTL0 updates with the per-MAC spinlock. Keep the
TX and RX enable writes together and rename irq_ctrl_lock to reg_lock
to reflect its wider use.

Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h         |  6 ++----
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 12 +++++++-----
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c    |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c  |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.c           |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c     |  4 ++--
 7 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index cc59293fae40..443f45b1a925 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -653,10 +653,8 @@ struct mac_device_info {
 	bool additional_32_addr;
 	bool additional_64_addr;
 
-	/* This spinlock protects read-modify-write of the interrupt
-	 * mask/enable registers.
-	 */
-	spinlock_t irq_ctrl_lock;
+	/* Protects interrupt enables and sun8i RX/TX control RMWs. */
+	spinlock_t reg_lock;
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 26e49841a446..f01cbf56a537 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -20,16 +20,12 @@
 #include <linux/platform_device.h>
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
@@ -666,8 +662,10 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 t, r;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	t = readl(ioaddr + EMAC_TX_CTL0);
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
@@ -679,6 +677,7 @@ static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 	}
 	writel(t, ioaddr + EMAC_TX_CTL0);
 	writel(r, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 /* Set MAC address at slot reg_n
@@ -771,14 +770,17 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
 				  unsigned int pause_time, u8 tx_cnt)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 v;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	v = readl(ioaddr + EMAC_RX_CTL0);
 	if (fc & FLOW_RX)
 		v |= EMAC_RX_FLOW_CTL_EN;
 	else
 		v &= ~EMAC_RX_FLOW_CTL_EN;
 	writel(v, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 
 	v = readl(ioaddr + EMAC_TX_FLOW_CTL);
 	v &= ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
index 1630f1072e55..96bbbf9abff0 100644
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
index 263d6da15c00..c4bda9efe5df 100644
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
index e0d7c444e11b..72f0d8b69aed 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670844;
	b=PnpgH1qXA+ocQRSGvD4QgEKLjCfidoHA5P9j/NIaX+wgTK21dsxkcfxKOhqhKwLQERKl
	 wHCe5aGJ7cqVqQOED0yeXYEcf7lRi8dBPitO/8qGI7gINIg8LMbLvZ7niLjuU4zTlARst
	 m5Xx6zdL+wWxCL4PdbfT01Gv6fMzKB1h97LgaaTd5+s9XDlBmxJt+zroCmqDLJhVR2TGZ
	 xBnZlE3JeCdJp3ssz7DYUcF3PraKx0z1piKwY+GGLtrF+n0Onkx9QrMiizZM7plXAMafN
	 W2vmiqkLamSTI/r57Sp8nbCtnSGkcr1IFfhXtStaxVbhb0GLc1OaXIWdd87/eHjf2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6Hpr5XlhcgNtYuBnNESU8ljoa8DyUR3Bj3E44cSANLI=;
	b=gKjptQzEAawtwQBS9CjIqfTn294inppcXUhktaEF8S7GswgrDanpapXou3Gde92F8m7J
	 +sicYu6HPHDvCMwvhxun/jR3Jjfj4FbtgQA1ZVaiMbwqoI6LDQMDPwRn0uo2c6BYHq9NE
	 MEW3SHzfEf6FVt7psQwbsT2utzGS/vzpUfYc2KTxz+CZILg+Vl1+6FXMF/3w7+7QNuKYh
	 k8eFPkUXEg62d+oFMBhTCfdL6e6/mlJgyV4C1es5S+inQBS4pJrxMq83duP9UYFw2u2VR
	 sDSWg/ElSx8NA4FrVE5z3SWeonHnOQO1h5pFvr2++2RxcJ8mvHjunNlyvnPc2diTxvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLe3Quoi;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAA3606A33B
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAAA3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLe3Quoi
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-51f2e9e6987so96743b6e.1
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670843; x=1797275643; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Hpr5XlhcgNtYuBnNESU8ljoa8DyUR3Bj3E44cSANLI=;
        b=lLe3Quoipu/Te+wZIN/b8/f0F5JauqBixHXuZsNFhWK5P5o1nvSomoviS/6b9Yj2k3
         j9s48F+iX+M9x0KH2kSMUdhJCyq0RbRK9yB5oG1Fc94KQvb8V/Jn8hodFEVCqakaAsU1
         XvYntekATqddwiTPPXJJdEgmFAG9xzmIC0HrKaZRwmwDLNRs8ghRLyebo9SUr/4H1w1r
         2n8V7AjSA7sqJUlp0eJ3pPqXC6DsmC7XLSInMW/L7L0qDXG4JR8TCaPXpR+m4vg2vlkT
         9EXi5ZucOl+8B/swla8ui6nsEU5dbZFkFwZVAcQj6YNzWYw86N3v9fY8ytNYNC052QXA
         OTbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670843; x=1797275643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Hpr5XlhcgNtYuBnNESU8ljoa8DyUR3Bj3E44cSANLI=;
        b=SQH15yKyNopZHuOKz4XSQ6jnr5kzh4EGXMuLZqAsF64h3b75AI+IaoScC3O0HevDgD
         cv4XFjQHhtmTs9D2Ok+rx5m5wsfTsnAcgLzHAm/NNL+6mHXL+uEei6fYhhSSfqxbAYnJ
         0k3grBoKpHtKd6aRcc30DctUUBQNswzyciu6O155lct7tm10uSdrn1WNLdj9i2hmr1NR
         4Et+F+zV4uIO86MWigbRlc2+/EP8yIjW9GXe1tpYskmGSHNR0Mc3lffvpfJZASKOa3fr
         KI0y9Hf0bQap/IbqgVDqpXXZT3WpjIHTtWU6CtK73fMXVnl6UBFgfIL7m2XK5LjbV6Ny
         yX8A==
X-Forwarded-Encrypted: i=1; AL+hErGFv1g7ToSNBThlE8PcikFcD0cifAUlBsd6LCmOCt4pxj2nv4Z9Q//5JIOSQ3s9NZbT1lqdFhMasTjXkA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+CaQzTfOatQDaHsnfplD8Fms9rigJ8DhVqtx2ZPObKNnS70B2A
	H5L5I0/3hPM6Frt5q7YeXr4onRT3PJTFQxKxWgApIqMGvn8K9uWj4IzS
X-Gm-Gg: AZFdTZestLU8RJfrkOvp/jpBPYcpFU+Pj9Ouy1x1OlaCRtSdxUOtrR/jpe4JYvJBRhp
	pI8cG3CRwEOt7GDx/1MLfjM1wubvbGN+XZRYvKb2pHrCGdGWHustN4wnz1rPHudaZiFvUFJRI5q
	XNNAaNup5gYjir/ufCk24t98V7SdtIiSKOKxRlptBBby+8BF440QhyR/SMLvLpiAu/7nd7fDCZX
	BemU4fH6LCUcJpvxok1/+J/8pJZ3fYTb5eggFCd0UY7yGBmFWJ0I3Hl+ha2GsKiFCNwGCmcK1qu
	TybX/xrLXyGPp6KGSD+h+2BjFXZSEVV1cqNI8bz2TKOts/zy1C72lcTVkH0mwy1pu8nm5lzq9UG
	JAO11u/++/b6DNyxLJYfsogMwk+gT+QlXPJqm52Zr7jNrbhPonvtDeoBEhg+ALBum72nH3qOg9Y
	6Ndzrxz7wNGTFZr42VJCykyP4z5w5jWoHmjWwffqYbNgIafpCpXhAQeH1XYTWTUb/fJkxSs9cfK
	YJthQAqk1QIRwJHzmj4/jKPdcMAd3T2JmXvezGZpc9b/tCfiGR3kv2++dy++oQBgdgjuEmn+2Yg
	Z/2dga0VpkzO21aujNS2xgojOmy/Qb7RVl+IMKgTbaeVQ7NMSEkPEud9XPWmK5gAMC/i1Rn5nCK
	TZ0K05RgzvGoN9AD6XUjV7P6lf9r30b9Dc1BLGKjDFl4DHdCIcvoqWzoZd1fsAhyUWHyvYxypK0
	+TmUoRf7hknnu3AlZdgwS7/gGv83M50+OEtsbqDYKOHXayyvV0cPnvqZw=
X-Received: by 2002:a05:6808:c123:b0:573:9bd:3ff8 with SMTP id 5614622812f47-57f7ac81099mr355495b6e.33.1796670842662;
        Mon, 07 Dec 2026 11:14:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:28 -0700
Subject: [PATCH net-next v5 4/6] net: stmmac: dwmac-sun8i: serialize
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
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-4-218cf8d99913@gmail.com>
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

A link-up event can race with RX queue reconfiguration on sun8i. If
phylink reads RX_CTL1 before the queue stops RX DMA and writes its
pause settings afterward, it restores the old DMA enable bit. The
opposite ordering can lose the new pause thresholds. RX_CTL0 has the
same problem: starting or stopping the MAC for XDP reconfiguration can
overwrite a change to RX pause, or the flow-control callback can
restore a stale receiver enable bit.

Use the same per-MAC lock for all live read-modify-writes to RX_CTL0
and RX_CTL1. Rename irq_ctrl_lock to reg_lock to reflect its wider use.
Keep the TX and RX enable writes together when starting or stopping
the MAC. Reset and core initialization can still write RX_CTL1
directly before the live users run.

Fixes: 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when the RX FIFO fills")
Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h       |  6 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 81 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |  4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |  4 +-
 7 files changed, 52 insertions(+), 53 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index add63eea97fa..3ccd84fad2f9 100644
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
index 0851cfb9cda0..5fac7284eb14 100644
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
@@ -448,25 +444,28 @@ static void sun8i_dwmac_dma_stop_tx(struct stmmac_priv *priv,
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
@@ -545,24 +544,23 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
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
@@ -660,8 +658,10 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 t, r;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	t = readl(ioaddr + EMAC_TX_CTL0);
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
@@ -673,6 +673,7 @@ static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 	}
 	writel(t, ioaddr + EMAC_TX_CTL0);
 	writel(r, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 /* Set MAC address at slot reg_n
@@ -762,25 +763,25 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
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
index 88804321dd0c..21c01b59e589 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361483;
	b=eVqa2081NxmBlq+cxIcEP5a6xdoOVzlaHucV5TNVGmK0B02kycV+tAiOgwSsmLLdWkH+
	 3f/d8wXqvQkeTZ8rs24YKAJX4xPNj8KK3GhxYQrSF1HrmTkt1sRVYBZuAiTiVTIt4+LBz
	 u/0CqxDEaiVHdK+aBqs1ZgO05MI1msbsBLCu13RzXexvoDycEN8X/pF3R5tA3LUfnlhr9
	 ybE6NzxxgaSQijITjFfDlxgCJYvpz78URsi3FQ4pjVKVC9g9c3e60aAp5EhVlEYJ7t+Qf
	 cM+Z+TTh8SsJqcC95rS2PuHPQZmI6fNouBEcmi75RR7WpsfGG0OKPgrzuaDWJ4uhm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DJgkPB3B3Qr1V028wWpvVq//1gQGrx55KoyEIipQH+4=;
	b=apXp3tdICEirdOuNK/+YP+rUIQ1VyNBXykMup/AlxFTdmk3rOYc8IwOaWOUmkxWnvtoR
	 jPBN6n2YForKA1JTzjzVZ2IPnAe6cKnC42irQrq/m9zeTBDx/P88ozKN3Wh0xIjFDX423
	 TigKWxpLLCQ2M457jsT4fOMnsBphF3t2BjARzOABg/+DRg0KC3oBkMjs1VUFiuhC39xno
	 hwpSGL9o6hP8kJUptnhu5Dn1QnswV3k/XiGB33ZjknAEU7L0n3bxEu+uoHAjpFGRwmkwy
	 QtG6vkX/Dge+azIl2GOuuMQYrQLZsoCQdOOppel/O8AUnfuwgnmPuQX+NlRlDnJIfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmltqxrK;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C4B606A334
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C4B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmltqxrK
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71e022635e7so389628eaf.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361481; x=1797966281; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DJgkPB3B3Qr1V028wWpvVq//1gQGrx55KoyEIipQH+4=;
        b=lmltqxrKzX1L5+JgWeKFlgHoKKs4/4DD7beovYfYjITWMJ1mmmsO9PxPXpsNa87Y5Y
         uoBOyX/dDYdhYCQBQor6Hqp8gvzV37tB5PIbEmYxm46CYh/hfcDcGiYd0pxAQVWD4ksK
         VjMfrAF1Sq9dmEg+50aaK6Z8KUUBI29yC3717fMp76aCneGpEg5Bd6RMc/ZMgfZIsVSW
         wnQo6iXh6HOYEf79tlH6pK5bOXRRH/q+NAfAF5wbW4trgXfn9pnoOidXLT7t11ZTvbE+
         TvRCtByKm0CqvZoYPH+pVGwT31xKJQrqaK99q43L0ERLAh+NupoE4vwJOF7duQid74eY
         MNOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361481; x=1797966281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJgkPB3B3Qr1V028wWpvVq//1gQGrx55KoyEIipQH+4=;
        b=VsPMUbgYd1gX+VbGG/1Ai6n8GzzXNUs39hpa6KvG6x6/beNojEYSjJWydq33Wvtsse
         aLM0WAlxLhZxTJDWTa5Hmb/iHNP8YoRUfxkPWF1EPbxu0taJYYiHr5M2Fu6bwFCRHke1
         1f5IuddzHPGiu5zzHgImkTjWErn/KpEJhPUyY/2i27rAwW3929acM+0g/s9g44/RYlzl
         wveiPqdMs61uloXRHb7iKJN7VYAKOxqIhylxaLohD3xfwMwTsUBnB1F8+iyWaH0njiUc
         IP7XbmzNQc/FMI3ldHe4snGA2PaFA5llLgggCUUdWeD6Ub83fgVPV7eNwGSdVJONZvyE
         +TYQ==
X-Forwarded-Encrypted: i=1; AL+hErG8LmmsJ4j0jVmNvCnZm07IwMcFywxMfnA+USBV+hwfWg/4iaKoh8qZ2pU76GfDKL9ibtJesp09AzTZAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0DP7kenNONKxrLQNj0E0Q5HowYnyaXfCY8ZUox2QNoglG/vn3
	3WNT7TrrMKa2hkFPNFyNnljoxQthQiZ8RNP9TyHQr29rZg5CXcD0kY0M
X-Gm-Gg: AZFdTZcbtM4WhXjww3zQrlR8r7qjbsMaisy84+SxHv5SrYSNZPKoWkXwBgwpDKpHHBE
	v3t7azc+cFoGz3Q8XHvfP0KiQ2WdDt+E7+aq0p6icefHguXJNNLkCpMMwcMR49NbUQaho7ttAQe
	Yp8EAE/ZVZR1s+kxCgm4O1oEOgVZaovDblnQrmlM4z79NCz3w5F+UmWCXdc+bk/7q26iIpFeikN
	6WBEe0uJPj7m7RvqzecYtusGJjVHbkeEbUohNipoEjLagdECvqM/TAanxdekc77jLaA4ewhLi/Q
	lEK+W9yzrTm9pxbjLrA2qcSEFV6oW0noM2uBlkVXODuhLVXXKM/AgeJJHZ6blNVHbVwCUUVUqjF
	ROnXbqttkr0/0vYnIbDqvePyxyYiDzcfkD3l6ZcBk6kQpUOCgWvZHBsogbbU+ttgrB0QNgREXYg
	FWSJGQyhlUzKYd925aTktSwcWoQ5hKjf5QdLYlZqLvWjbvMmw7SGFnj0qX3gWREeIeYPKua6/fF
	6qGdP5VgBGrTRZ5+ZQ4GJk3ndVcYdH5pr8LZlL0LI8HGdQxE/Of11TE5mYkpxRKG4Smt4Wt/2JP
	G//zfYagTWcihZZKXhJ/Gh33vBKojdem6fObXPyAQIWQDTt7p0NAL4Jsf4lNjP3Y5LcuIycwaIM
	4tko1sPWFA/9EDtN9Fo0m1qdckacbz7MrK5A8N4VGM46Nd241XlMzPWFCM9mZQDUpgO2I52wCGc
	PhznAjVa7SDy4YdGATsInP5Y64N6Xuxe8Qi8GKx27B+WzlO7MTyF9Og7kDNsQZhz7Yq4EfBwJDK
	PgC27fQ4T/g1t4NfnIuYVJcXA==
X-Received: by 2002:a4a:d1ea:0:b0:71b:df4:1b35 with SMTP id 006d021491bc7-71f671c3d28mr17232eaf.49.1797361481360;
        Tue, 15 Dec 2026 11:04:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:32 -0700
Subject: [PATCH net-next v6 4/7] net: stmmac: pass the MAC context to
 set_mac()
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-4-784f50f01fcb@gmail.com>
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

On sun8i, starting and stopping the MAC changes the same receive
control register as the phylink flow-control callback. The set_mac()
callback gets only an MMIO address, so it cannot use the per-MAC lock
to serialize their register updates.

Pass the MAC context to set_mac() as for irq_modify(). Each backend
gets the same register base from hw->pcsr.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h        |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c   |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c    |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c     |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h          |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c   | 16 ++++++++--------
 7 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 95d272e87524..add63eea97fa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -676,13 +676,13 @@ void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 			 unsigned int high, unsigned int low);
 void stmmac_get_mac_addr(void __iomem *ioaddr, unsigned char *addr,
 			 unsigned int high, unsigned int low);
-void stmmac_set_mac(void __iomem *ioaddr, bool enable);
+void stmmac_set_mac(struct mac_device_info *hw, bool enable);
 
 void stmmac_dwmac4_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 				unsigned int high, unsigned int low);
 void stmmac_dwmac4_get_mac_addr(void __iomem *ioaddr, unsigned char *addr,
 				unsigned int high, unsigned int low);
-void stmmac_dwmac4_set_mac(void __iomem *ioaddr, bool enable);
+void stmmac_dwmac4_set_mac(struct mac_device_info *hw, bool enable);
 
 void dwmac_dma_flush_tx_fifo(void __iomem *ioaddr);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index c5b65b76abd0..6ca028400395 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -663,8 +663,9 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
 }
 
-static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
+static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 t, r;
 
 	t = readl(ioaddr + EMAC_TX_CTL0);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
index 02aa1a3dd1e2..8563ac77bcc2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
@@ -215,8 +215,9 @@ void stmmac_dwmac4_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 }
 
 /* Enable disable MAC RX/TX */
-void stmmac_dwmac4_set_mac(void __iomem *ioaddr, bool enable)
+void stmmac_dwmac4_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 value = readl(ioaddr + GMAC_CONFIG);
 	u32 old_val = value;
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c b/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
index a0383f9486c2..7d957fae6820 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
@@ -264,8 +264,9 @@ void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 EXPORT_SYMBOL_GPL(stmmac_set_mac_addr);
 
 /* Enable disable MAC RX/TX */
-void stmmac_set_mac(void __iomem *ioaddr, bool enable)
+void stmmac_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 old_val, value;
 
 	old_val = readl(ioaddr + MAC_CTRL_REG);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d458bb177bba..0afbd893e010 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -49,8 +49,9 @@ static void dwxgmac2_update_caps(struct stmmac_priv *priv)
 		priv->hw->link.caps &= ~(MAC_10 | MAC_100);
 }
 
-static void dwxgmac2_set_mac(void __iomem *ioaddr, bool enable)
+static void dwxgmac2_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 tx = readl(ioaddr + XGMAC_TX_CONFIG);
 	u32 rx = readl(ioaddr + XGMAC_RX_CONFIG);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6849b58ba2f8..7ee5a25e36ba 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -318,7 +318,7 @@ struct stmmac_ops {
 	/* Change the interrupt enable setting. Enable takes precedence. */
 	void (*irq_modify)(struct mac_device_info *hw, u32 disable, u32 enable);
 	/* Enable the MAC RX/TX */
-	void (*set_mac)(void __iomem *ioaddr, bool enable);
+	void (*set_mac)(struct mac_device_info *hw, bool enable);
 	/* Enable and verify that the IPC module is supported */
 	int (*rx_ipc)(struct mac_device_info *hw);
 	/* Enable RX Queues */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index fbd7890ceecf..66de29f9d590 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1090,7 +1090,7 @@ static void stmmac_mac_link_down(struct phylink_config *config,
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
 
@@ -1190,7 +1190,7 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 				   phy_modes(interface), speed, ERR_PTR(ret));
 	}
 
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, true);
 
@@ -3806,7 +3806,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Set the HW DMA mode and the COE */
 	stmmac_dma_operation_mode(priv);
@@ -4312,7 +4312,7 @@ static int __stmmac_open(struct net_device *dev,
 	stmmac_release_ptp(priv);
 ptp_error:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	return ret;
 }
@@ -7370,7 +7370,7 @@ void stmmac_xdp_release(struct net_device *dev)
 	free_dma_desc_resources(priv, &priv->dma_conf);
 
 	/* Disable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	/* set trans_start so we don't get spurious
 	 * watchdogs during reset
@@ -7444,7 +7444,7 @@ int stmmac_xdp_open(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Start Rx & Tx DMA Channels */
 	stmmac_start_all_dma(priv);
@@ -8521,7 +8521,7 @@ int stmmac_suspend(struct device *dev)
 		stmmac_pmt(priv, priv->hw, priv->wolopts);
 		priv->irq_wake = 1;
 	} else {
-		stmmac_mac_set(priv, priv->ioaddr, false);
+		stmmac_mac_set(priv, priv->hw, false);
 		pinctrl_pm_select_sleep_state(priv->device);
 	}
 
@@ -8685,7 +8685,7 @@ int stmmac_resume(struct device *dev)
 
 error_stop_dma:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 error_unlock:
 	stmmac_legacy_serdes_power_down(priv);
 	mutex_unlock(&priv->lock);

-- 
2.53.0


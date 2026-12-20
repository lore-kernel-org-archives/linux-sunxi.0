Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735555;
	b=MzbUhyDXk8/tI3dKXSrC6Da+fnL2jvbcjZ3IRAodpMuh/8nilwXW96x4HDhvo0xVxSoh
	 sdEePuhrkO4nXWPDcYR34to+Fd+QRdHV6e3JQ3zThlrKzYL8NO++ByG8KpoDcBDWFtdm+
	 M4FvBYVT95Du+J/VnsV9cfxczrOufrYv+If8ObaJm1r3iYYee18D5HMeD6V9LK0GqHOTO
	 CKGKKpkQY4WRJ1j6E2TyYlJZfAmjtww5HhJ9i4Ov1rRxTeaYY+kOPEHuY7UK97oUwnCHY
	 Pj8fGmheyLP69XsiSvpfot0x1cHZ7dXX6n2JIOWJzDzM2xsqHQwXLKPBfDWGVxdT1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vo3uyBqJjc5eNHJ/bynpCCWBcGMRAfm6i17Bz27krlg=;
	b=fi6lRZyWJHv1H0bU9hZNzIyD3SEa5YufXxX8zN/5gV6DjcQJzbWD/myfCH8qIoUxTaqK
	 RXemnONFeiN7Q+jtEB0at97vH2MZdvh9NSJpSuwZH9AtmtwTa3ixP5Pe8u3549hZ8Lk24
	 EDx9LWyFmDYTnHoxK3IGHnsEZvg4lYtMn73W9bMw7+44u1natiiJqr7oDaA+EftGsN1qo
	 yO3wBkVGwZ+GnsVsKO1dR5vc6wYGrdF/CsV60rEB2ZTcsitY8lYSH/Cyt69KrjBR+llR+
	 2SRrrPIl1NoUXbg86Q7TZuthifZPAZUSrja/lPK26XQDMkQEgFvSE7AukCRiTtRVKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYjv7f2Q;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7CA606A685
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7CA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYjv7f2Q
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8633b750a12so1959765a34.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735553; x=1798340353; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vo3uyBqJjc5eNHJ/bynpCCWBcGMRAfm6i17Bz27krlg=;
        b=WYjv7f2QBnY9sjCO8d4yr66diGeQSTxrhGfIXbMhdEc4c21+GsNIrTiR0KkPqDjJCS
         FnKnh7zNwHUrZRRbpt7p0ylxvJaIg+/VEiteFamfhTy2ly8EL5R6ZuWrAWIR7+gPncs0
         LvC4qgJhqoW4hmzKBAyYi2ujNuLYIAGOw2FvNt0wFM36MDbcD8tlG+nuxceK1TpbYhWb
         1q03S+WePjdH7LPOL4DIMaqdX1aRZtu/ZiRirudoIjY3rp+XO1So+awuYn1eeKoPc5yH
         Z7K2hIIpnDqFbV0MIitNNNbWYsaS6d5I/96Fvul8rNUMPVZztv2gz8rvE0gFid4gKwKu
         M9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735553; x=1798340353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo3uyBqJjc5eNHJ/bynpCCWBcGMRAfm6i17Bz27krlg=;
        b=sM0tI6APhN/SdH1S6ieiBAuRzTxfQ1Q4AGoe1lPYDNokIPptXLpXeMAB6RVkpyuJFj
         fs2dGM1ZITKHx+dvTxEPao5QgMGkGtRJ3jadPF0wxv3jp1n0ADmEyVZ1kgCOvPN5G1h9
         fsV+59AtkZ1+1h0NNAmwSTi494rcRJf2rgPGzt610n20HA2/ma+Ekm2vC8x+9gMSYVeH
         faOpN8VIHH7TNE5lLxGKyqS8Khh0Mzb8pyThBu/A/mUtlVnhmZLIVt0UOXRcHUkGA8j0
         45UAeedAWurgmvmpZUQoPozwlb0Oz1KzKuv5BjWJ6aCRm5rxTCNukCqM8IR6fv50ftwa
         +Q/g==
X-Forwarded-Encrypted: i=1; AL+hErFaCdUVoXRB4tg2k73hlJ0fbOtyKzci/ojxahz9npVTdHAwJ5OFD1xvgETGbmpe8tYRr0oRy/g/716lJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF52+v4dDdz2qwrNKGIcbA5lZyOThAqnv5j9u1MAEs3b7TsF+RN
	XCOiCCAzb2Wf/5N9T0R0CqNS1Xs1j/YooGNOek8pK5A8Wr1faQiOIjOT
X-Gm-Gg: AZFdTZePEobWSwoWgn5yniYBNCGNAStrr06DUPiqk2i2b0k8DjiBhtHqF/nSku5I8Ak
	a6DoHo4SnUb/htB6uv8k7yDyiEM4h3nw2NVFhyxpCa1jCvS/6lFb706jYwmfkeohiDL1/bWcPn2
	ur5yGOfjPkZfXw/8D7QM+bnAqUKJdd4LyB7UZVEY4xtjxkCBsqCMRXNPpvPDpK06dwZjTvQkZeu
	0IRcIFsfDQixLsEECNhhoefkZDXfkhs/z3sEKzirMBnc5vcP64r1HXGxn/htsa9O4rGbInEkbL8
	Y1e2WIp6KyN3LaPHx2ZyflgVLed0iYwrHo6FZtr2WY6DVzzT/j4b53bKlYYEGJR+Ya9pCsEEkcq
	1aBOc9E65QnH5sFDFfd9oNZaZOBr6m/j3Rxv8CZp6z/hUJdfhE3j4f2KFAp3zAnWIYBB3hAfm3L
	RZNvC4Ff6wX7xO2z8rSmNj16NKeM6w7Gc7U+FMkfcX6wwrxeQZndPCkIu00rrpZigxXAailERIo
	EQeWx6iu9341gRkRsxU5xji777Kc3rbToCVJ50NOGv47HzEG6c/2xoGhBclayad+hSjkEXL3Wmk
	xa0jn5UrKvL+Ww2hoEJINSrpNdsszpI9DwvrtB3xM6MWkg68IBKwjBwCfTATWdd8+yO8oh+djaV
	UuIfyESfCqoM4KqivjrtFqgKa2q9k+dOKF7lSBz3j6+YMEdcp/IdhoJVn7fbAyiAmp0a/0Gh8Oh
	R5dvuEQ0EqpNpq138qvL+OVZ+Aaew6vtxVBv5QTU/yt0L9EDgcs9Ro3lI22eernlXCm6zM45fKR
	A3wlqOjphpG1yi47MIDO+a9
X-Received: by 2002:a05:6820:1509:b0:72b:f555:bab2 with SMTP id 006d021491bc7-72ebce4b173mr2296041eaf.4.1797735552962;
        Sat, 19 Dec 2026 18:59:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:59 -0700
Subject: [PATCH net-next v7 4/7] net: stmmac: pass the MAC context to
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-4-7caa457267d8@gmail.com>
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
index 17cc0dc7e79d..cc59293fae40 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -674,13 +674,13 @@ void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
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
index bb20caa8ed17..26e49841a446 100644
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
index 43d9df4fcf78..e0d7c444e11b 100644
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
index f9a3494236a7..bae4ea8f637a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -320,7 +320,7 @@ struct stmmac_ops {
 	/* Change the interrupt enable setting. Enable takes precedence. */
 	void (*irq_modify)(struct mac_device_info *hw, u32 disable, u32 enable);
 	/* Enable the MAC RX/TX */
-	void (*set_mac)(void __iomem *ioaddr, bool enable);
+	void (*set_mac)(struct mac_device_info *hw, bool enable);
 	/* Enable and verify that the IPC module is supported */
 	int (*rx_ipc)(struct mac_device_info *hw);
 	/* Override the descriptor format's RX status decoder if needed */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7efead8d9ec8..d36b0fae8025 100644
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
 
@@ -3804,7 +3804,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Set the HW DMA mode and the COE */
 	stmmac_dma_operation_mode(priv);
@@ -4309,7 +4309,7 @@ static int __stmmac_open(struct net_device *dev,
 	stmmac_release_ptp(priv);
 ptp_error:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	return ret;
 }
@@ -7382,7 +7382,7 @@ void stmmac_xdp_release(struct net_device *dev)
 	free_dma_desc_resources(priv, &priv->dma_conf);
 
 	/* Disable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	/* set trans_start so we don't get spurious
 	 * watchdogs during reset
@@ -7456,7 +7456,7 @@ int stmmac_xdp_open(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Start Rx & Tx DMA Channels */
 	stmmac_start_all_dma(priv);
@@ -8532,7 +8532,7 @@ int stmmac_suspend(struct device *dev)
 		stmmac_pmt(priv, priv->hw, priv->wolopts);
 		priv->irq_wake = 1;
 	} else {
-		stmmac_mac_set(priv, priv->ioaddr, false);
+		stmmac_mac_set(priv, priv->hw, false);
 		pinctrl_pm_select_sleep_state(priv->device);
 	}
 
@@ -8693,7 +8693,7 @@ int stmmac_resume(struct device *dev)
 
 error_stop_dma:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 error_unlock:
 	stmmac_legacy_serdes_power_down(priv);
 	mutex_unlock(&priv->lock);

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670842;
	b=pWmY0M0kTwyU1ol1KyS95mS7Q1LY+5nNkxiNz359EvEkzKZwRSmzz0XKDmw1EmmFHbIG
	 98QkIrpYOrGMouKl+c2xAiI0LczZa1abNQ4M67VXK4PWj4B/xJOYIlmfsHKvK6N/96e1m
	 kjoc79CorDqNedh09x/1d0wLct37r2rmFAYGDRXtkI+Kcntm/b4DfiqGSqc85TGghAbR3
	 Wip2mxbT2J7cxB86tjm7QPdXB8GV4xtZlXg9p7fjVNJ+g8ZGMDhGeJ/jFkNA/HsD7ihTi
	 7/iR7F2S8KogJPDaemOUtJpwDrh0mcfxp1ycdihcj3aMnmKdUq/SCBymcJTxE0bzPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KzakFsy7v9QxLcTBgSEYYNRZV/57bhPopYY4L1D5rYM=;
	b=mEqVdmydCMh3uJKxU+C849X9oY3B8Kaste99rD3oKFWwWawm7Om3KHTnAxY0B9Dx0JJw
	 zNdl7I558P9uzeevX5PRV0GdlkuoDM+BZCO8UXlsCRr4Nys9GHaFCX5h0w8zNuZ56eRlu
	 e9GwVGPQpZsDlAkSP1ZBq2I3Mpa2dsZ3z61t2MuOPyrF0qbckyzqwy3sbsrLuDTAmtKcZ
	 PSAsRmbD0O7b3/e1QDPmfIxTc8UGe4mbIjm4iC+lVV4tUPK9BP9zFuRiDISHT71Cuf5Go
	 0vb5mBsPQto/t1RPlEa33Ew+jTlJ4fM1Q95Mj0ahxgG2G/3dZhfueo+8aGInVsRB09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbgEpWcW;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2370A606A330
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2370A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbgEpWcW
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-5722bc8ddc5so1205206b6e.2
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670841; x=1797275641; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KzakFsy7v9QxLcTBgSEYYNRZV/57bhPopYY4L1D5rYM=;
        b=NbgEpWcWuOWdTflBejusZHc/eFW7pj9KN4hDhLMVfALcQCJNOXzTxyQCNOgc45N9/J
         d1TPdvtD3R15vPm1KO6unmzH4dwo3sxW/d2a/adHC5mR3jYaw/9F6P2eemauSv9OH/aG
         rlLaR//Z5zl7uTg8JMBU/IXMxHZyd8m2nzgjV3TILW46EE48W65fLhnEiLRSqVXjoPcD
         Mva9l28yiYBoZcvxxfxfEHuDnS+VIQjULtT9njNAZi7mF9AdvkfhMac/TewkhSf5aHLF
         0DFZ1CP24hJzZiEe+GNgMo5awdO+u427B+BSKtOGSvQBdic9ohpBUkVv7GHbFjEkvbtH
         4BTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670841; x=1797275641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzakFsy7v9QxLcTBgSEYYNRZV/57bhPopYY4L1D5rYM=;
        b=VM0VTYRXQuWblQUu2bY51qcoCUvkljmAbW4g1WswpWJ7BTvkjw5RmKZZYs0zxJd3iP
         5QruYeQeRoupdoMApJdK9S91wbRyZFvCCB1OI3kVRhucSuBxT3RMpczpV5VhByduYKsq
         +bqtYTN9V5tFCM7whYKz53BfP4d5JoOtbdZtJFXde06LbthzKELdHamJP3KqIZkiJCBN
         cBg9jPs1QAWTYNI1czDHBf1faA5RvtkvgxZFg57hhCejc7O2lFjeS2ZMK4bUzkBMbptV
         DyHfyd+sKI37fXIIAPQYOExMTFD+tikvhtZTF3rKDmbLvgJv+lk9xe489cHoTVIV/eD5
         dMvA==
X-Forwarded-Encrypted: i=1; AL+hErEm4aPqmqaC/PotMOCuLr0g+lCbczDhXQ9ThF7xhCSsm59ecSQXpuGgdC/AK9SzkbeUxVivV94xrSzTmA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+/4ZCQ1bRMRvAXm6JghyQvYCo3K6IOMRdr8OBXcvLh+QRANZpz
	Sl8Kq63SYRGDUF92SNu+ZPCvt/jH7U1ODbmIVSYkXaxEaiTE/rSSx3I1
X-Gm-Gg: AZFdTZcE0hzujMazeAUd2BuRIkU0cy9wVJyeSAFBcDbvI9tW64+Qpk1WY/gabffrYKl
	5J1c2yWLjN4w0hqkj5HAPt6pr7FGcV6wjjZ2ftXQTstJ0Af7pKMphSj76UDnLmd+PlPwAHN8V3K
	uPH4CsgtBOtpjyy/Tvc1xSAeTo2ytHBbU//QnulIZ4Bl4eImBuqQRRRcFX0kwq6omXdyixesiOc
	KfBwY2/HzOD/5EAD6uJ2ynPTJLaOuTtBER6cm4T7CzBxt+OK6ORJTcCD25hPmMxEUOW4Zkn7l1R
	KrlmMtra4ETp6PxmHWPqB9Lauus++sw8hu8hlul8L0bq6SMwg73iE3q7TBbxtURcz6CXkLowGAH
	0wilqNN0FneuF9wT8eQBJIRQ04SjFBZmTS5VHmtzloC/eUf4vw+PZCCwRuJQ+TGxwjxDPVwYmsq
	KmUY5ZVju/ELKyXwSA3N0bbZgA3reZeLUWbVTznrBa8TVQh+OKbUCuedVALr0KCTfl+X1SvI9rO
	gtTZ74iLOGF/MoZhoP6mCQMR0mxwueic4cCl+JymeOVqq4wdN3Al6EgPMT9JFRHjWUzWg4SVgIX
	zJTwMcFedGX/mTBoCPD7wPE3kTkFQ5rlzodbX0sHAWBMHE0pqxs5XLNkTPI8n4KdzAIL+9R088a
	LUkaJrxCWkj+FmYjL6SiixnxOod9xPpXzFlGC8zcm2g+PIBpt5b4p4vFWSUDILuWIesCSMWZo/C
	wFX3vyTetDspda1tuvs4Br0qWHZqAKoKAid4NwC6U4X7t4XKKw0sGG4u4=
X-Received: by 2002:a05:6808:1a22:b0:4d6:90f3:74a3 with SMTP id 5614622812f47-57f208567b5mr9685750b6e.46.1796670841106;
        Mon, 07 Dec 2026 11:14:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:27 -0700
Subject: [PATCH net-next v5 3/6] net: stmmac: pass the MAC context to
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
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-3-218cf8d99913@gmail.com>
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
index f9c39c0f3bfb..0851cfb9cda0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -657,8 +657,9 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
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
index d5bcbd6dfadf..88804321dd0c 100644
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
index 421c6a8c15ab..ae25a3f64fed 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1091,7 +1091,7 @@ static void stmmac_mac_link_down(struct phylink_config *config,
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
 
@@ -1191,7 +1191,7 @@ static void stmmac_mac_link_up(struct phylink_config *config,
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
@@ -4310,7 +4310,7 @@ static int __stmmac_open(struct net_device *dev,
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
@@ -8538,7 +8538,7 @@ int stmmac_suspend(struct device *dev)
 		stmmac_pmt(priv, priv->hw, priv->wolopts);
 		priv->irq_wake = 1;
 	} else {
-		stmmac_mac_set(priv, priv->ioaddr, false);
+		stmmac_mac_set(priv, priv->hw, false);
 		pinctrl_pm_select_sleep_state(priv->device);
 	}
 
@@ -8702,7 +8702,7 @@ int stmmac_resume(struct device *dev)
 
 error_stop_dma:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 error_unlock:
 	stmmac_legacy_serdes_power_down(priv);
 	mutex_unlock(&priv->lock);

-- 
2.53.0


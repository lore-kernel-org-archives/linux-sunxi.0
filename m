Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269905;
	b=i78EzltYZ8i8VAjq8kOaM4Z80yb/A3joxMgYqAIMP+pkTtlc6bCX8WECreblZO888Swd
	 mCH1d6hi6zpMfv6PahAhpoaFDKaHpD9REC+iGlzBwjBmv6aMqC/VaawTpvuf3x64orAbM
	 ZOxTkV8lzN5f4tUnTpzcRY2xEAgRO6eVwa/nVIxBL14KLpdnlwNkkZdJqqHtCyGz1bSiZ
	 VA2D+7kIEpNbsz2AkFf4Ky+LEwWqatorUChmVydgBzbAlaW/qyn74QKG/SCSBYeZUIY66
	 xeGcpr3ui4mZ2ScjVicDpNFrivBmbXlIkpahwoRcMb5dFPnh5aX8hDXYHVRrO1CZLAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/9H0t38gFpinyUqIuavP4EsD35MVjLXpz7lh6lvn3kE=;
	b=vReg5+e1fB2XtI1C0D5ymwDfL6KPHAF4PmjiE1WfxyzqumtgTxZZTSu5edS3qky+36O7
	 I+Y9IC/Hu4ql9ChLpk+FkUMB5fEIjQVz/xzU21RJysqb7HYsnHZvGE+6hrRu5yfqiYFYc
	 qdL75NyQpYB1DVaHoSHS9Z3LNb0SBQO2E3yOm8EvW6mqqPOaxk1rbRyS6n2s9QY8C9Pym
	 hUHvN7+E1RARUC+pCp921bjaU2Y9TapmF5oscwn+EimtsBXmGIxbQzQd2LXDq0+le1MPj
	 nI14Cdc5BPbrEZhka1k/1SoO+2vL6VjH69N7szFyDxS2E1OAGLEwLu5lWVp34kkXOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzDZNPh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E8B606A339;
	Mon, 14 Dec 2026 17:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzDZNPh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADF01F00936;
	Mon, 14 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269905;
	bh=/9H0t38gFpinyUqIuavP4EsD35MVjLXpz7lh6lvn3kE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MzDZNPh81LTrWf6MfNlxCnW5cKewm5sAGP/gGKhPOpCA+/D0l+SxoWA2hFfqCVKAn
	 g73/QwXzvjAKBJ8ryDI0WGJ55/EgnaJfcYjZznzb6mfnlsAWbV4c8qSEliL2Kno1MH
	 x3OpTAhqmrZx8gAGdERcA2zm2LHH+fCfUr6wqPUvxaByfVbYUVZb/BBjdNJkFd5lfI
	 pMhygPctrfN5KbrXB60IajD51512SnQQ+Gd/z0cdqDPzUDYHF/Z0mfRm7BglmtC1iX
	 NVFATbJ+Jq3Pt1oiWDV86hgAoj6bArkA+8KAqfb4xpe8nrUslzGScbKmfg9I55zFIz
	 amyOVH5Ysu9Fg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net 1/6] net: stmmac: Disable TX checksum offload in forced threshold DMA mode
Date: Tue, 15 Dec 2026 01:38:09 +0800
Message-ID: <20261214173815.1457826-2-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214173815.1457826-1-wens@kernel.org>
References: <20261214173815.1457826-1-wens@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In stmmac_hw_init(), clearing priv->plat->tx_coe when
priv->plat->force_thresh_dma_mode is set currently lives inside the
`if (priv->hw_cap_support)` branch. On MAC cores without a hardware DMA
capability register (such as dwmac-sun8i), platform code sets
priv->plat->tx_coe = true and stmmac_get_hw_feature() returns an error
(-EINVAL when .get_hw_feature is not implemented, or -EOPNOTSUPP when
the register reads zero), so stmmac_get_hw_features() returns 0 and TX
checksum offload remains enabled even though hardware cannot compute TX
checksums in threshold DMA mode. Booting an Allwinner H618 board with
snps,force_thresh_dma_mode broke all outbound TCP/UDP traffic (including
SSH) due to invalid TX checksums while ICMP still worked.

Move the force_thresh_dma_mode check outside the
`if (priv->hw_cap_support)` block so TX checksum offload is always
disabled in forced threshold DMA mode regardless of whether the core
exposes a hardware DMA capability register.

Triggered at runtime while testing snps,force_thresh_dma_mode on
Allwinner H618 (Orange Pi Zero 3, dwmac-sun8i); drafted with
Antigravity (AI coding assistant) under the author's direction and
review, compile-tested with W=1 C=1 on arm and arm64, and
hardware-tested on Allwinner H616.

Fixes: a8df35d45800 ("stmmac: hardware TX COE doesn't work when force_thresh_dma_mode is set")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..c40a4484c6c2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7604,11 +7604,7 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
 					ilog2(priv->hw->multicast_filter_bins);
 		}
 
-		/* TXCOE doesn't work in thresh DMA mode */
-		if (priv->plat->force_thresh_dma_mode)
-			priv->plat->tx_coe = false;
-		else
-			priv->plat->tx_coe = priv->dma_cap.tx_coe;
+		priv->plat->tx_coe = priv->dma_cap.tx_coe;
 
 		/* In case of GMAC4 rx_coe is from HW cap register. */
 		priv->plat->rx_coe = priv->dma_cap.rx_coe;
@@ -7623,6 +7619,10 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
 		dev_info(priv->device, "No HW DMA feature register supported\n");
 	}
 
+	/* TXCOE doesn't work in thresh DMA mode */
+	if (priv->plat->force_thresh_dma_mode)
+		priv->plat->tx_coe = false;
+
 	if (priv->plat->rx_coe) {
 		priv->hw->rx_csum = priv->plat->rx_coe;
 		dev_info(priv->device, "RX Checksum Offload Engine supported\n");
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045726;
	b=u8F2SGKL7UztoiKcsZO+wi8ydN562RoeAAe6hRxgSPgwxoNM6yBUAYPGvbbSp+ADNFRg
	 z2MH26BTpq52/kAye2po1sDqpah0+EuoNC9mfq+szwGsQFElS/1+V4Ja/kDFW/76dEbCR
	 e2SLIIP1Q3CO6IXtj2AEiz1sIGAztNwrQlpZ55T5lSkG8f77p0W6qv9WdfNbNMWem32of
	 JRq4tkCExyBbPWhLNz4XTh/PS4ilkfapNBmQh+fldCGoLoKISBILrRVVAykEgJnltPxOI
	 tWDi125ehlqE0eswZ2YYHl5sie4T7C687fXRdESF/Gxfm4Bfob4NwAT+tgnfGfxbWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J5bkPrRXm62aghPtwYUbxaIDJhygCL4ziJ9P5+9KWJw=;
	b=Eqj7egn1AnWb4gcV/pyNbRjbGoAfnLjF5V+yndj70OTS/ZK/+ML+yadMYsVuYeh8KIr1
	 ++NUIX7NzldwtKND+qBL7LmHp+QsSZovTDtEWAufjd3wp5PodE2NZPRWy5STja9nE+zI+
	 OGZrJc35+R6Zdn7D3+QIvhgco3p1ZQaHFFEandxHJXRD60okoD6fU2xjBJ+M1/1vudhpW
	 tG0lAqYBlyGObJOGaosM0P2nCuhEdsJvTNP5OU7V3fDugSkSjw+K+UWHIf6wa+S9OCAa9
	 bC3NRLjfxctN21K8A92pvUqqZVO44cjKQ7ersR7BcDCowkA5mIoHrQ7S1Pya7Npi25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTvlQCXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C591606A333;
	Wed, 23 Dec 2026 17:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTvlQCXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D6C1F000DA;
	Wed, 23 Dec 2026 17:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045725;
	bh=J5bkPrRXm62aghPtwYUbxaIDJhygCL4ziJ9P5+9KWJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KTvlQCXpV7xEETM5O3ZW+fliP55uWMGrslSWI2Ut6qiUmmlTQQLvfoJId6/QIAIGN
	 Zxq0zW2JKOh4JWduWCuFBqJSLNIDdHok+PtjWhHAVdAgsdmeQrMWSKF0cHHwbwJrbu
	 4zzWpt+5jYa1zx/QemC6xvr4ARVqKIi+lfX5BYYNcVQGXH08SLkDcqVRW82gNLGBoo
	 od+sbZbVSKXa5StR6PpbZd/oiQqIz9/n6FX5ZFOU8dg/kbk31tSsQrgCTo5J4FDnKQ
	 Kuo/1WiXFO5smoiG9qjd2lL/RRdpr324a/gyJHQhGJDHXu1E5BqqwlDrjL+A1BMCaw
	 twYiOIOXZvtJQ==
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
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net v2 1/4] net: stmmac: Disable TX checksum offload in forced threshold DMA mode
Date: Thu, 24 Dec 2026 01:08:31 +0800
Message-ID: <20261223170835.89622-2-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
References: <20261223170835.89622-1-wens@kernel.org>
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
Allwinner H618 (dwmac-sun8i); hardware-tested on Allwinner A20/H3/H616/
H618.

Fixes: a8df35d45800 ("stmmac: hardware TX COE doesn't work when force_thresh_dma_mode is set")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..7389fb581273 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7652,11 +7652,7 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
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
@@ -7671,6 +7667,10 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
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


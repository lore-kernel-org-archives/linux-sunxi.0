Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045733;
	b=WvOek23YMUFpRI9PVWA4W2I7ToslB2J6X1K+5dlrpMmwMei1NDeHi6dzZxyNTEJiiqFC
	 B5smkEjK0e2751VJ/6Nr1iEw14XNt7Y6j33adkNOZNfrkyPho/KyY0zhrByUECamjrYri
	 iSsb3F1rQcKYhOSH//JhLc0xp31TDTKypjhTDRNMn9xKee4WFL3CkhVOpbdS+NRu/+0It
	 aW1up+5YrgM2hd0mrvNFoGXmQBBOKjJnGRgruQHFVeM+Kcg8OXHvC9Z9VJoV1Rg9F3uEk
	 Tr9jQLAMQ33q6q04diPBQ8d5LfDEj9ewxoJ5GJHtNvH0xhjhfp+8BSvtVOtoDJg1WUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+CTnwkvliGFwyf/UH2yJ90RRLFGNOrrHrrTbe0kj3Vs=;
	b=t0LasxMs+/wLkAOrJyeEpnrhVcHGX9/zv9ujmczSSMF4cvituM3hMabMR8Z6/c34YWxr
	 SeEB/Jzv/oBrIXdYRywBV4b7DBivaxfTGjInNT8A/GmX5XtEKUsovHnvfPQ4Oo5H+j/Ro
	 CGd5HUoQEBShMijTETihQA8trcczQ+Qez1Aau60bRH2h3eKadvVzmMt4ZaF0oyMrbgGHJ
	 V4RUZWahz0jLv7cT9WkHfVOImppU6N1A6YToQEEdsOrLIwWOUebOVES9W3thICUrYu65a
	 xwfKcC1Q5ZvrmYEV44HJBlOSPJpXaOkmq73nnBqSsXPqk3iliez9z3a93T1Ep1iOmug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+aJZlNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3279D606A333;
	Wed, 23 Dec 2026 17:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+aJZlNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6561F000E8;
	Wed, 23 Dec 2026 17:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045732;
	bh=+CTnwkvliGFwyf/UH2yJ90RRLFGNOrrHrrTbe0kj3Vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+aJZlNHqzscmBYkwOueva8dzHDltdzwAfPh1I5XCPUri95qUs1FuZ76hI0FLYO8N
	 2dtqJONdjUQ67MXnklqpuATCTzEgJo8zlkIUtJJMpDpC3VJQ+XVOzan2KdXQYLt/CL
	 2jT+eATkK2p6HdQTvMcnN7htiSN5oqr9Egd2PXRHHg1GDMQwlCD7e6gQKkyFHKYlg5
	 aj9gnUy+b4jpiJTRcEKxtuh7r+ONIgYCu4ZOg9tcxHCJ4Am/Li+FclJ2k+WD3F7jY8
	 4j+dfykZ8Z4fSTBiUMcDDAeO5w44+31GBxLsIkT+yy1bdcB6wIZlnhDzwx13ynIzZ3
	 9BaKqaLo1puEA==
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
Subject: [PATCH net v2 3/4] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
Date: Thu, 24 Dec 2026 01:08:33 +0800
Message-ID: <20261223170835.89622-4-wens@kernel.org>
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

In sun8i_dwmac_dma_operation_mode_rx() and
sun8i_dwmac_dma_operation_mode_tx(), the strict `<` threshold checks
shift exact boundary values (32/64/96 RX, 64/128/192 TX) up by one step
and leave values at or above the maximum threshold (128 RX / 256 TX)
programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

Use `<=` with a final `else` branch for the maximum threshold, matching
dwmac1000_dma.c.

Threshold mode is only used when snps,force_thresh_dma_mode is set in
Devicetree (no in-tree Allwinner Devicetree sets it, so no in-tree board
is affected). For forced-threshold users with the default tc = 64, TX
now programs 64 bytes instead of 128 and RX programs 64 bytes instead of
96.

Discovered by an AI code review agent while working on jumbo frame TX
threshold mode on Allwinner H616, reproduced via ethtool -d register
readback, and hardware-tested on Allwinner H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details:
- Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
  snps,force_thresh_dma_mode before this fix (ethtool -d):
  - Default tc = 64 shifted up to EMAC_TX_CTL1 = 0x40000100 (128 B) and
    EMAC_RX_CTL1 = 0x41D00020 (96 B).
  - tc = 96 shifted up to EMAC_RX_CTL1 = 0x41D00030 (128 B).
  - tc = 128..512 fell off all `<` branches and wrapped EMAC_RX_CTL1 to
    0x41D00000 (64 B).
- After this fix on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
  Pi Zero 3): swept module parameter tc across 32, 64, 96, 128, 192,
  256, and 512 and verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30,
  clamped at 0x30) and EMAC_TX_CTL1[10:8] (0x000/0x100/0x200/0x300,
  clamping at 256 without wraparound) via ethtool -d.
---
 .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 90d0b3822cbd..5936b6af4482 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -553,13 +553,13 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
 	} else {
 		v &= ~EMAC_RX_MD;
 		v &= ~EMAC_RX_TH_MASK;
-		if (mode < 32)
+		if (mode <= 32)
 			v |= EMAC_RX_TH_32;
-		else if (mode < 64)
+		else if (mode <= 64)
 			v |= EMAC_RX_TH_64;
-		else if (mode < 96)
+		else if (mode <= 96)
 			v |= EMAC_RX_TH_96;
-		else if (mode < 128)
+		else
 			v |= EMAC_RX_TH_128;
 	}
 
@@ -589,13 +589,13 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
 	} else {
 		v &= ~EMAC_TX_MD;
 		v &= ~EMAC_TX_TH_MASK;
-		if (mode < 64)
+		if (mode <= 64)
 			v |= EMAC_TX_TH_64;
-		else if (mode < 128)
+		else if (mode <= 128)
 			v |= EMAC_TX_TH_128;
-		else if (mode < 192)
+		else if (mode <= 192)
 			v |= EMAC_TX_TH_192;
-		else if (mode < 256)
+		else
 			v |= EMAC_TX_TH_256;
 	}
 	writel(v, ioaddr + EMAC_TX_CTL1);
-- 
2.53.0


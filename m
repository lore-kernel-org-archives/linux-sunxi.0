Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269912;
	b=mw0gmXzwqifr8iNTZYb6EmQzTF/EYrP30XG1zJUxu5zKEnP3lAIMYsmg+g7LTBKp6c3q
	 prM80NPHtr2ynxwRx+R0+ql2E0muVo5+RUhpEMxnKj2iX1PD8C5DMHJFtfqn0G3v2zhvZ
	 gt+RbwnoxKS1DKmXbQoq99UCXMNg2VaEw9mZbPy0AZfAlRFBsibDPVoRzdvQSD/iLVMAM
	 +OkVp8cPR+HmgbSRXsyNkbIe7t+SmFkvF/fTFr+zRyIkLmjrqq9zostnOpViWA4XXT/2D
	 jugM3bPaMmpBxmgFROlRO0qojrFrTTfOm7HN9Vr+svTSHxHhDqJ55S9oPprawvhKk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DBkWPvpP6s6cINbd0YIVjuGFhdTcliuaUmfnkZT1dPk=;
	b=dySIm2FlTs2BmLQ8IWkXXXTVY26jdBfhjU2/ZnypWeOoHgGFbz93wXKAtvmX0K+7KJTw
	 qkLQkXno2wBnuF935G5OCCqAMz/9XrAjcMnsPMdpPnM3yITYSniY9u5GlhJquiHwY1/9p
	 hC5DAsqdjMwvqGkA8yim4TFvykVbsVI6TXWL71oc1/qTLxlUXsw9rsiwJgpCkwzznBbyh
	 NRGCt/bGr5ScfARIAOX+wrHRCWh26D1KNDGngMYwyCt5GK7werhc0bsNpcjQeeoRoCTsq
	 /InPDYkabE2ejN3kR0dp9qPiGlklfvwqTFgCzGJnrGS8ziCSwYNlyOSGGdpqvllRWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL0hfCYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3155B606A32C;
	Mon, 14 Dec 2026 17:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL0hfCYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E911F01569;
	Mon, 14 Dec 2026 17:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269912;
	bh=DBkWPvpP6s6cINbd0YIVjuGFhdTcliuaUmfnkZT1dPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GL0hfCYj7oMGjSNzEHH5l6qJc6DaEuXImtolAIypXSxnJJKtx645e9ZFsBY5NRms3
	 hhTgh8pWe0R2HcUrqNcl3Mhrlns8WLYk/XXZpixR46UDorXSS9zpI9wlaj9VV9BueN
	 Ac3jbnuqw4n68c4w3rCgGyv0sZQX/FiLo0jC3jB5dWi83wcXe1STq7oBdy0fl4vx13
	 4kDcoy0rjJhbVVun7t/I2zJIsWBohJuoZoLOwqpX5Rt30158FhmrRTo9H9iiocvQWI
	 2+fVR/EKs7gp361nUdfmz8ciQsxGYta1y7NChbAoDL2uBMSTDOaG12caZHtuQ7mmK+
	 fat6GFBxcGCSA==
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
Subject: [PATCH net 3/6] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
Date: Tue, 15 Dec 2026 01:38:11 +0800
Message-ID: <20261214173815.1457826-4-wens@kernel.org>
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

In sun8i_dwmac_dma_operation_mode_rx() and
sun8i_dwmac_dma_operation_mode_tx(), the strict `<` threshold checks
shift exact boundary values (32/64/96 RX, 64/128/192 TX) up by one step
and leave values at or above the maximum threshold (128 RX / 256 TX)
programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

Use `<=` with a final `else` branch for the maximum threshold, matching
dwmac1000_dma.c.

Discovered by a coding agent audit while working on jumbo frame TX
threshold mode on Allwinner H616 and reproduced at runtime via
ethtool -d register readback; drafted with Antigravity (AI coding
assistant) under the author's direction and review, compile-tested with
W=1 C=1 on arm and arm64, and hardware-tested on Allwinner H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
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
index acb7be45255d..8e2bd9738775 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -546,13 +546,13 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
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
 	writel(v, ioaddr + EMAC_RX_CTL1);
@@ -576,13 +576,13 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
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


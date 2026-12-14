Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269922;
	b=lW5zk5nq2ZReV65Jj5UzBlV7JSIzGYEF2qk8+oYpfM+YQqG3zpmh6yYTB1Cw6RrxeCKb
	 w2BUFXkVZhRKliz2i/5+CN/5QAzv58okKmyrlGAUWQXJmznaXHEbpVtKXvMr8muFbgDbZ
	 FqUvK1UEFdnkKVsNlAGhVDusZ0ZbGgSVIlRN7IqIAauRRHgsqTcVkUm73ss0aYBwmiFja
	 Jqf5c/VhjsNEnKe6IilMLWAsPXm8uh7iDxb9v8jCgWLoAa1nIHxiKigpQ/HPFPO34Tygd
	 9WzPjsGjYBm4RleJkzpNuITM0Dx6Um7SGseLncw2G955CAs3nLNH1Y1gPxyt4OsYM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N+JBS9KnqXnuZwHPQcpBElhg6VGCrtZKHnjllikAjFs=;
	b=kMqjGNfPGfR8HtcFE6npUQ6X5d1L02joejHI4WO+gv2C/fR3JNMLq7LltT67UdHxWrb5
	 4xtqzlTxNNR8aLJW453iZ9wdzQ5BJXAg/HfYGHSXPkVAky8e5KWIxPyoR1hMxTcH2hKoq
	 7Huhakc1JR2vK8NctyNH5qqkhmQOf0gjeS+jBjn6GBa5c/WvwrnSK0rCFfzsrbujQSf3j
	 7vL1OqYd5rcIJDBj0BwsAO1plhuZSRF1JwlqrtJik5A993Cv1svhX+TWKdLP5Vkd4Tv8Y
	 jH62PS+dbOWjEXDcDAbyIR+AKrk7eU5zairvgi4gi9mj2ojM2Dc+8EG2meBFUDsyWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SSCN/q8R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4349606A31D;
	Mon, 14 Dec 2026 17:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSCN/q8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619B01F01564;
	Mon, 14 Dec 2026 17:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269922;
	bh=N+JBS9KnqXnuZwHPQcpBElhg6VGCrtZKHnjllikAjFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SSCN/q8R7XZKe5YYHJn6y3xSKEMAaVkr69ct9PYobEaLHn/X06AGWtHbgysJbcq3M
	 m+2eKS9KyheebrMEHPMMgiCydDz93Uulb7A5E3kbAAg7EoDE5FETf4JJiyqxsE/G0b
	 OBMfPGSy1iJEsyd67jkl33nwYVqjDW15Seyo6lFbsr7rZqbfLJoToQmcAf9+xDlUXs
	 w56AO3TqfXyB8KgC7iS8Q4e9DW+rzp6cMnwTeULWzKN4cYJ91NWB1y8L73/+KooIQv
	 m9YSNZMe4grlSB2xS2n31yoBgfbf1P9+F5CNnFrPmLpyWfMd6v4BueCCLCADEyott1
	 T4+qgb4elfkkw==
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
Subject: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow
Date: Tue, 15 Dec 2026 01:38:14 +0800
Message-ID: <20261214173815.1457826-7-wens@kernel.org>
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

In sun8i_dwmac_dma_interrupt(), EMAC_TX_UNDERFLOW_INT returned
tx_hard_error instead of tx_hard_error_bump_tc (unlike dwmac_lib.c).
When operating in TX threshold mode, a TX FIFO underflow therefore
caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
without ever bumping priv->tx_threshold, leaving TX stuck at the initial
64-byte threshold and repeatedly underflowing on multi-descriptor
frames. In addition, EMAC_TX_UNDERFLOW_INT was left masked in
EMAC_INT_EN, so underflows without a coalesced TX completion interrupt
were not serviced promptly.

Enable EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_dma_init() and return
tx_hard_error_bump_tc on EMAC_TX_UNDERFLOW_INT (without masking a
concurrent EMAC_TX_TIMEOUT_INT hard error).

Triggered during jumbo frame TX threshold-mode testing on Allwinner
H616 and identified by a coding agent audit; drafted with Antigravity
(AI coding assistant) under the author's direction and review,
compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
Allwinner H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details:
- Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3) booted
  with snps,force_thresh_dma_mode: verified EMAC_INT_EN = 0x00000111,
  hardware TX underflows stepping q0_tx_threshold from 64 -> 128 ->
  192 -> 256 -> 320 (clamping EMAC_TX_CTL1 = 0x40000300) during 32 MiB
  SHA-256-verified TCP transfers, and zero stmmac_tx_err() calls or TX
  stalls.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 7c9ef7bb759f..a6ef64f0be0a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -324,7 +324,8 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
 static void sun8i_dwmac_dma_init(void __iomem *ioaddr,
 				 struct stmmac_dma_cfg *dma_cfg)
 {
-	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);
+	writel(EMAC_RX_INT | EMAC_TX_INT | EMAC_TX_UNDERFLOW_INT,
+	       ioaddr + EMAC_INT_EN);
 	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
 }
 
@@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
 	if (v & EMAC_TX_BUF_UA_INT)
 		x->tx_process_stopped_irq++;
 
-	if (v & EMAC_TX_TIMEOUT_INT)
-		ret |= tx_hard_error;
-
 	if (v & EMAC_TX_UNDERFLOW_INT) {
-		ret |= tx_hard_error;
+		ret |= tx_hard_error_bump_tc;
 		x->tx_undeflow_irq++;
 	}
 
+	if (v & EMAC_TX_TIMEOUT_INT) {
+		ret &= ~tx_hard_error_bump_tc;
+		ret |= tx_hard_error;
+	}
+
 	if (v & EMAC_TX_EARLY_INT)
 		x->tx_early_irq++;
 
-- 
2.53.0


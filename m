Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045722;
	b=Qck8cVbMG1fuLVn9cmXkNQte2R/775Qmng/6nfnOOVVDfkjmTb7yQLuxr7PzFtLbyHBk
	 wne+/ROlUel8/+pcJEgSclAQ8TpkVw8xQ2AWdd0NhIhJcPv2MBa2nfOLaF0P0GIV1nDte
	 SzjMB3CdQkFU/QJQJmNW9OFBkOESNA5pf79yeUcB5pHsxN8eCAuIqZFUAsOIu1Fh/Z6DD
	 aSlOHWRNFi8ePqOm24xMVxlxjbEwI6M6MOiUckGgwBDedwmCbooT/tG0c+EWOaYxCgWfR
	 OND8+mWwNXzabGNKF0SZNTKoD4JKmTSILnKJ2jp/acObHorS6M/JFubAulxMGlzd9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PvbsBjVn2phHCB549Wnl5aZ+o/RzgZmsHJ/foMB+pUk=;
	b=iaoKwtjNWiXdEHZmes9Jnsm1KD2596M5Sdpdpr03O0ZEDZexzqV9Yz0LE5AcINxb92UG
	 yJd/P6WeYYlwSQGQB94T5BqQcE78vRdOQt2FZqILspKqKl+MwzEIVuMvCqwA1oPubw2Xz
	 YMIz0CNNlfJXCBmZZFjUoSmoe+EwSa26sDIt9rdMAAhaBAT+Tli2BomvNEVcrpa+6peCx
	 qtiencJzKBeD3WjsfEah5qCdHHWwmHwyV3LmF5l9hjdwivMV041rnhFN0ljq9o/rK5wZ7
	 UBWLKylVJowMsL6S3fCf4vVrDax0OF3CvZuKy0SVV+F3vrT4rBARg/FRuX1/Rc7s1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW74Cs4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8735606A31A;
	Wed, 23 Dec 2026 17:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW74Cs4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BA11F000D9;
	Wed, 23 Dec 2026 17:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045722;
	bh=PvbsBjVn2phHCB549Wnl5aZ+o/RzgZmsHJ/foMB+pUk=;
	h=From:To:Cc:Subject:Date;
	b=cW74Cs4IDNko9QvqibTI/I/adP9KDX+4ydRzazXJP4Ti7/4YVle7UIUwe45B4nbCF
	 G7GzvgWqOlUUvLXZObLt/IMyhsJ90Y6l0n5Iryw/36Gqje5XNGI/w3lC5CB+UvYN5G
	 G/bggRfFSWCwDPVji9SW+LIGaNkC3/dWhAT8NaFFeqYRPWdqo02oTKiG9J4Dh0NJQP
	 b9yGAbJehFR3nHYHGNztHMmDNWYCT1cTPV/IxeGDlOh7JYXGdeJVkKe8Sn/KxgaNRi
	 BYBmy+7jio/K7VI/nTwJ5oHaLRayfFnRETZ2y+XLZzqn0+mR8k0tM8Z2vK+wuEzDgk
	 3s1HXfLj5SJOQ==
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
Subject: [PATCH net v2 0/4] net: stmmac: Fix DMA threshold mode and TX underflow handling
Date: Thu, 24 Dec 2026 01:08:30 +0800
Message-ID: <20261223170835.89622-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Hi,

This v2 series fixes four DMA threshold-mode and TX underflow handling
bugs in stmmac and dwmac-sun8i found while developing and testing jumbo
frame and cut-through / threshold DMA support.

Per Maxime's review on v1, Patches 5-6 (the irq_ctrl_lock -> reg_lock
rename, dwmac-sun8i DMA control serialization, and dwmac-sun8i TX
underflow threshold bumping, which depends on the serialization) have
been moved out to a separate net-next series with the lock rename split
into its own patch.

Changes since v1:
- Move v1 Patches 5-6 to a separate net-next series (splitting the lock
  rename from the dwmac-sun8i serialization per Maxime's review).
- Carry Maxime's Reviewed-by tags on Patches 1-3 and tighten commit
  messages across the series.
- Patch 2: Note in the commit body that the following threshold-
  comparison fix is needed alongside the encoding swap for exact tc
  boundary values.
- Patch 3: Note in the commit body that threshold mode requires
  snps,force_thresh_dma_mode (unused in in-tree Allwinner DTs) and that
  the default tc = 64 changes from 128/96 B to 64/64 B.
- Patch 4: On enhanced-descriptor cores, defer
  stmmac_enable_dma_transmission() via a per-queue tx_q->tx_resume flag
  and schedule TX NAPI after updating the threshold, sampling and
  clearing tx_q->tx_resume before the cleaning loop in
  stmmac_tx_clean() so enh_desc_get_tx_status()'s TX FIFO flush
  completes before TX DMA resumes. Drop Maxime's Reviewed-by tag due to
  the code changes.
- Link to v1:
  https://lore.kernel.org/r/20261214173815.1457826-1-wens@kernel.org

Testing summary (on netdev/net main):
- Rockchip RK3328 (ROC-RK3328-CC, arm64, DWMAC1000, 1 Gbps): verified
  default store-and-forward mode and snps,force_thresh_dma_mode (2 live
  TX underflows with zero stalls and zero TCP timeouts).
- Allwinner A20 (Banana Pi M1+, arm32, sun7i-dwmac / DWMAC1000 without
  HW DMA feature register, ring mode, 1 Gbps): verified default SF mode
  and snps,force_thresh_dma_mode (Patch 1 disabling tx-checksumming,
  32 MiB SHA-256 TCP, 2,422 live TX underflows stepping q0_tx_threshold
  128 -> 320, zero stmmac_tx_err() calls or resets).
- Allwinner H3 (Banana Pi M2+, arm32) and H616/H618 (Orange Pi Zero 2 /
  Zero 3, arm64, dwmac-sun8i): verified Patch 1 disabling
  tx-checksumming, Patches 2-3 RX/TX threshold register encoding and
  comparisons across tc = 32..512, and Patch 4 together with the
  follow-up net-next sun8i underflow series.

Thanks
ChenYu

Arun Iyengar (1):
  net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

Chen-Yu Tsai (3):
  net: stmmac: Disable TX checksum offload in forced threshold DMA mode
  net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
  net: stmmac: Resume TX DMA after underflow in
    stmmac_bump_dma_threshold()

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 21 +++++-----
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 49 ++++++++++++++++++++---
 3 files changed, 55 insertions(+), 16 deletions(-)

-- 
2.53.0

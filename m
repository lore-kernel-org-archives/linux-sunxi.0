Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269915;
	b=UlSTodRd+5Em/H5Wr5CuTB4jPU6yHQZutTRBfWhwJOujvv+5Q1arFxcCMjFRc0TkrUV0
	 VBtjpjdu0Nd/ThnbHdf/1/wHpFqnzhLp7/crenximnvKU0ImNqXjVvjhaOS+jjn71Ah0O
	 Ne5qzOhVRncmmOE3aUadgSF/oL22DqD7AAKGsgPycs02M8/PYq26DYwTbev9UFIygISAc
	 9EA4gacLZ0XFrFmKoeXQ9xxNRkyZqbLnEOOlDHc1HDyWtpcBIyqgb63t4IBSfI7HoTON7
	 ufOC1lrZoNyxIKJrI9aa18fR3aD2i1zZNa2NxUbobkQ5xlj1ASMlF+ef9z26OPJgJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=euoDdU0rppNixYMat60bUGwwzZCVb/SXqTAQT/XO4kU=;
	b=OOYpOnG5CYEqQqnN1oDAyUWs3gnysr//Qub3jZaQmgD3/d0v7aBV5njHE5PxDwbBRhiQ
	 xeDXyaDpNygdIdVDfE91sLuOz2cdC0/z6sPRPqiJ83mYOCANjSD9SSgb9RcWJRR7nFbk7
	 gD50m1nm5LvYm/c/zJQA7xwNU0wRPFY9JtVttH8NSyM17anszgb1Zzp1Ch7yHaqPgV0B5
	 ZanD2zbP1M+swkblF4mXPpUj+6MV6PvAKa2sPD5mSxL92AsbJ5RaCK5rpeLyDWACR7Xx8
	 u3s9Xzps+EVGIC43cy41qE/+tEqFNl542dS9n/vM2VX+NZOl9r6YZbIlzCn/OaxfD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsNsasHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D086606A327;
	Mon, 14 Dec 2026 17:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsNsasHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743F11F00936;
	Mon, 14 Dec 2026 17:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269915;
	bh=euoDdU0rppNixYMat60bUGwwzZCVb/SXqTAQT/XO4kU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TsNsasHLNhrMIZirH2BeOxb9x/p7XGmeHil/3lbu8U4pIWJktWY3KO4t4rJT1mbQ7
	 LRhgWq8HIziOeuIznuHrnvF3Cd2X+jCEJHxTLMxU2DYx/knjhEa7liqo2YqoKLNvoc
	 m0BMMDv4ihhsGSYRf0z6v5qyRDOmio0B3ORICx/tk1D0/C0iOD9mYg8pEdASxprCoF
	 KPvVDqMbYpJwXI5lNIrIddWSjSI1TKih3YIGsPo17PHqzlQlUbzdFWHLHJ6PV9Oi6+
	 Pjj22Xu2nDK+Pz5LotVRnJ/ZYH53w+A/r+Pbz7/UHOdmOoKkWHQgk04fw3KrrxQrZH
	 XIr7HzPzT9l/Q==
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
Subject: [PATCH net 4/6] net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()
Date: Tue, 15 Dec 2026 01:38:12 +0800
Message-ID: <20261214173815.1457826-5-wens@kernel.org>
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

Per the Synopsys DWMAC manuals (STM32F4 RM0090, Arria 10 TRM) and the
Allwinner H616 User Manual (v1.0, EMAC_TX_DMA_STA bits 2:0), a TX FIFO
underflow transitions the TX DMA engine into the SUSPEND state. After
clearing the underflow status bit, DMA remains suspended until software
issues a transmit poll demand (DMA_XMT_POLL_DEMAND / EMAC_TX_DMA_START).

When a DMA interrupt handler reports tx_hard_error_bump_tc,
stmmac_dma_interrupt() (and stmmac_msi_intr_tx()) only calls
stmmac_bump_dma_threshold(), which updates the TX threshold register
without issuing a poll demand (and returns early without touching
hardware once priv->tx_threshold exceeds 256). Already-queued TX
descriptors can therefore stay stalled until a new packet is
transmitted or the TX watchdog fires.

Call stmmac_enable_dma_transmission() at the end of
stmmac_bump_dma_threshold() (including when the threshold is already at
its maximum) so TX DMA exits SUSPEND.

Discovered by an AI code review agent inspecting the hardware manuals
and driver code, and reproduced at runtime on Rockchip RK3328 with
snps,force_thresh_dma_mode (where a TX underflow during a finite 32 KiB
TCP burst stalled TX DMA in SUSPEND for 208.5 ms until a TCP RTO fired;
with this fix, TX underflows resumed immediately with zero RTO stalls);
drafted with Antigravity (AI coding assistant) under the author's
direction and review, compile-tested with W=1 C=1 on arm and arm64, and
hardware-tested on Allwinner H616/H618 and Rockchip RK3328.

Fixes: a08070acd43a ("stmmac: fix Transmit Underflow error")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details (with snps,force_thresh_dma_mode):
- Live A/B reproduction on Rockchip RK3328 (ROC-RK3328-CC, DWMAC1000,
  1 Gbps) sending finite 32 KiB TCP bursts to Orange Pi 5 Plus (non-
  stmmac peer) with tcp_early_retrans=0 and DRAM contention:
  - Before this fix (unpatched next-20261211 b9e6e52465c9): 1 hardware
    TX underflow (mmc_tx_underflow_error 10 -> 11 at q0_tx_threshold =
    320) froze TX DMA in SUSPEND, causing a 208.5 ms stall on burst 212
    (total 253.9 ms, TcpExtTCPTimeouts 0 -> 1, TcpRetransSegs 26 -> 33).
  - With this fix: 3 hardware TX underflows (mmc_tx_underflow_error
    1 -> 4, q0_tx_threshold 128 -> 320) across 1200 x 32 KiB bursts
    produced 0 stalls (>50 ms), TcpExtTCPTimeouts = 0, and clean fast
    retransmits (TcpExtTCPFastRetrans 1 -> 4).
- Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3,
  dwmac-sun8i): 32 MiB SHA-256-verified TCP transfers triggered
  hardware TX underflows stepping q0_tx_threshold 64 -> 128 -> 192 ->
  256 -> 320 with zero stmmac_tx_err() calls or TX stalls; ftrace on
  H618 confirmed sun8i_dwmac_enable_dma_transmission() running from
  stmmac_bump_dma_threshold() on both the threshold-bump path and the
  > 256 resume-only path.
- Rockchip RK3328 (ROCK Pi E, DWMAC1000): 32 MiB SHA-256-verified TCP
  transfer triggered a hardware TX underflow (mmc_tx_underflow_error =
  1, q0_tx_threshold 64 -> 128, DMA CSR6 0x00002902 -> 0x00006902) with
  zero stalls or errors.
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c40a4484c6c2..89ea9b443260 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2830,7 +2830,7 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
 	u32 thresh = priv->tx_threshold[chan];
 
 	if (unlikely(thresh == SF_DMA_MODE) || thresh > 256)
-		return;
+		goto resume;
 
 	thresh += 64;
 
@@ -2840,6 +2840,13 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
 		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
 
 	priv->tx_threshold[chan] = thresh;
+
+resume:
+	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
+	 * sun8i EMAC until a transmit poll demand is issued after clearing
+	 * the underflow status bit.
+	 */
+	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
 }
 
 /**
-- 
2.53.0


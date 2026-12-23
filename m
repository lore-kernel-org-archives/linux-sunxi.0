Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045736;
	b=llol5RU9iWGeSWvkRWEglFWUC2tKQsArnuHzGUCqty07zr8RDaOq0eDwFOZQxsTSYt7N
	 uNM90sQwY9asSeIgJ4zE9tyNk4Up3Hwvncb9DIa0IMPoJdVB6GjCjHbhdy0RMGj/54hXb
	 uBu7gUhU1BK4fP21BJpG144RxNsVKI28jLDKTs2pM1FmVHJ9/CrJJhmk+oDb7QaG/zZ9n
	 9JqQnFt5+xV8JQ90lLhSermhsJaxthEr+Zj/uVuqQMdMSTPZCyC9K60Ptg0fcHw5E/XOc
	 PLDBJtosVcCAA2TeFAKm/sksBn2xXr+B0urppmaYrujKn2894oAsP1t4aiDW+czpeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sby4pklCp6CWDy7lIIfcUwBK95O7CWSd7YvNNQuJOvA=;
	b=Z56WtL+0C4ITIWDj3x2eK3c65H2qzeGGAycmzn0DbBRCDTY6ojIc+xaNxomKhTMPNLgm
	 stciOdWR/61/hoGZo3ciSWqu04nX/+NzcZAoX4OCH1l9hHRmgbFTeDNX3boY1Lv0Z9M1m
	 jsyJH7CJQuUZg+Y0eW1sgE3gUQf8wbI9Qjgwb0C1H/pI/tx02AyvPif30f5/TIHmnWZ2c
	 VJ94DlQR4RrOTgJ/DcdPi+agcPyTk2qI/VIUvTVaVeWd8tHv/pmG2SNwNagrk9xIh8ptD
	 4/6uRM6J+insG8I4L4y06UuOlaG3PnQ4k8CWJppfaRlcuXpxxpzdt0GjIJe5PdstAxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSuIxaxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E5A606A31A;
	Wed, 23 Dec 2026 17:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSuIxaxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDF91F000DA;
	Wed, 23 Dec 2026 17:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045735;
	bh=sby4pklCp6CWDy7lIIfcUwBK95O7CWSd7YvNNQuJOvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KSuIxaxiVdOF0/iBCwkXI7v/Xy8g0er/Gz2xGSkJzqF0Mc1kzsr4kcnpyZYEecDA9
	 WsGiwoOnnQreFVNpEdpLXSVEAmHEEG8bp7hgxCFHWJQRS7BByAy72vdBTvpMCZfVQC
	 ZH7pwRKmS/WwDDJusVUi0Nef+muD1gZX/Utolve2DBb8qIeAxON8UVZJmmN/+KBPs+
	 0nfT/kAW9YrNWDuMhCAKJhjOGtX6ZlnqnGy+stKvuzxm0gsS0J1RFzMmqwp4JIu86G
	 bQvGI5wRpeqY+rl0bNbBcv4E1fqT7Gihy4vzWI25k7iRqWvIucR0819JPtLo+cf+b3
	 PIyWrB86Al2Qg==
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
Subject: [PATCH net v2 4/4] net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()
Date: Thu, 24 Dec 2026 01:08:34 +0800
Message-ID: <20261223170835.89622-5-wens@kernel.org>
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
its maximum) so TX DMA exits SUSPEND. On enhanced-descriptor cores,
enh_desc_get_tx_status() flushes the TX FIFO from NAPI when cleaning
ETDES0_UNDERFLOW_ERROR, so instead of waking TX DMA in hard IRQ context,
mark tx_q->tx_resume and schedule TX NAPI after updating the threshold,
then issue the poll demand from stmmac_tx_clean() once descriptor
cleaning (and any TX FIFO flush) has completed.

Discovered by an AI code review agent inspecting the hardware manuals
and driver code, and reproduced at runtime on Rockchip RK3328 with
snps,force_thresh_dma_mode (where a TX underflow during a finite 32 KiB
TCP burst stalled TX DMA in SUSPEND for 208.5 ms until a TCP RTO fired;
with this fix, TX underflows resumed immediately with zero RTO stalls).
Hardware-tested on Allwinner A20/H3/H616/H618 and Rockchip RK3328
(normal descriptors); the enhanced-descriptor deferred-resume path was
compile-tested only.

Fixes: a08070acd43a ("stmmac: fix Transmit Underflow error")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Changes since v1:
- On enhanced-descriptor cores, defer stmmac_enable_dma_transmission()
  via a per-queue tx_q->tx_resume flag and schedule TX NAPI after
  updating the threshold so enh_desc_get_tx_status()'s TX FIFO flush
  runs before TX DMA is resumed and after DMA_STATUS_UNF is cleared.
- Drop Maxime's Reviewed-by tag due to the code changes.

Testing details (with snps,force_thresh_dma_mode):
- Live A/B reproduction on Rockchip RK3328 (ROC-RK3328-CC, DWMAC1000,
  1 Gbps) sending finite 32 KiB TCP bursts to Orange Pi 5 Plus (non-
  stmmac peer) with tcp_early_retrans=0 and DRAM contention:
  - Before this fix: 1 hardware TX underflow (mmc_tx_underflow_error
    10 -> 11 at q0_tx_threshold = 320) froze TX DMA in SUSPEND, causing
    a 208.5 ms stall on burst 212 (total 253.9 ms, TcpExtTCPTimeouts
    0 -> 1, TcpRetransSegs 26 -> 33).
  - With this fix: 3 hardware TX underflows (mmc_tx_underflow_error
    1 -> 4, q0_tx_threshold 128 -> 320) across 1200 x 32 KiB bursts
    produced 0 stalls (>50 ms), TcpExtTCPTimeouts = 0, and clean fast
    retransmits (TcpExtTCPFastRetrans 1 -> 4).
- Allwinner A20 (Banana Pi M1+, sun7i-dwmac / DWMAC1000 without HW DMA
  feature register, arm32 ring mode, 1 Gbps): verified tx-checksumming
  disabled (Patch 1), 32 MiB SHA-256-verified TCP transfer, idle iperf3
  (314.0 Mbps TX / 852.1 Mbps RX), and 300 x 32 KiB DRAM-stressed TCP
  bursts across 2,422 live TX underflows stepping q0_tx_threshold up to
  320 with zero stmmac_tx_err() calls or adapter resets.
- Allwinner H3 (Banana Pi M2+, dwmac-sun8i, arm32, 1 Gbps) and H616/H618
  (Orange Pi Zero 2 / Zero 3, dwmac-sun8i): tested with the follow-up
  net-next sun8i underflow series across 32 MiB SHA-256 TCP transfers
  and DRAM-stressed bursts with zero stmmac_tx_err() calls or stalls.
- Rockchip RK3328 (ROCK Pi E, DWMAC1000): 32 MiB SHA-256-verified TCP
  transfer triggered a hardware TX underflow (mmc_tx_underflow_error =
  1, q0_tx_threshold 64 -> 128, DMA CSR6 0x00002902 -> 0x00006902) with
  zero stalls or errors.
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 +
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 39 ++++++++++++++++++-
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index a3701a803460..c88c7d774778 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -81,6 +81,7 @@ struct stmmac_tx_queue {
 	unsigned int dirty_tx;
 	dma_addr_t dma_tx_phy;
 	u32 mss;
+	atomic_t tx_resume;
 };
 
 struct stmmac_rx_buffer {
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7389fb581273..9501d5810251 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2887,7 +2887,7 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
 	u32 thresh = priv->tx_threshold[chan];
 
 	if (unlikely(thresh == SF_DMA_MODE) || thresh > 256)
-		return;
+		goto resume;
 
 	thresh += 64;
 
@@ -2897,6 +2897,34 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
 		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
 
 	priv->tx_threshold[chan] = thresh;
+
+resume:
+	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
+	 * sun8i EMAC until a transmit poll demand is issued after clearing
+	 * the underflow status bit. For enhanced descriptors, defer the
+	 * poll demand until stmmac_tx_clean() finishes flushing the TX FIFO
+	 * in enh_desc_get_tx_status().
+	 */
+	if (!priv->plat->enh_desc) {
+		stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
+	} else {
+		struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[chan];
+		struct stmmac_channel *ch = &priv->channel[chan];
+		struct napi_struct *tx_napi;
+
+		atomic_set(&tx_q->tx_resume, 1);
+		/* Order flag visibility before scheduling TX NAPI */
+		smp_mb();
+		tx_napi = tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
+		if (napi_schedule_prep(tx_napi)) {
+			unsigned long flags;
+
+			spin_lock_irqsave(&ch->lock, flags);
+			stmmac_disable_dma_irq(priv, priv->ioaddr, chan, 0, 1);
+			spin_unlock_irqrestore(&ch->lock, flags);
+			__napi_schedule(tx_napi);
+		}
+	}
 }
 
 /**
@@ -2917,11 +2945,16 @@ static int stmmac_tx_clean(struct stmmac_priv *priv, int budget, u32 queue,
 	unsigned int bytes_compl = 0, pkts_compl = 0;
 	unsigned int entry, xmits = 0, count = 0;
 	u32 tx_packets = 0, tx_errors = 0;
+	bool tx_resume;
 
 	__netif_tx_lock_bh(netdev_get_tx_queue(priv->dev, queue));
 
 	tx_q->xsk_frames_done = 0;
 
+	/* Sample before cleaning; avoid an atomic RMW in the common case. */
+	tx_resume = unlikely(atomic_read(&tx_q->tx_resume)) &&
+		    atomic_xchg(&tx_q->tx_resume, 0);
+
 	entry = tx_q->dirty_tx;
 
 	/* Try to clean all TX complete frame in 1 shot */
@@ -3039,6 +3072,9 @@ static int stmmac_tx_clean(struct stmmac_priv *priv, int budget, u32 queue,
 	}
 	tx_q->dirty_tx = entry;
 
+	if (unlikely(tx_resume) && tx_q->dirty_tx != tx_q->cur_tx)
+		stmmac_enable_dma_transmission(priv, priv->ioaddr, queue);
+
 	netdev_tx_completed_queue(netdev_get_tx_queue(priv->dev, queue),
 				  pkts_compl, bytes_compl);
 
@@ -8552,6 +8588,7 @@ static void stmmac_reset_tx_queue(struct stmmac_priv *priv, u32 queue)
 	tx_q->cur_tx = 0;
 	tx_q->dirty_tx = 0;
 	tx_q->mss = 0;
+	atomic_set(&tx_q->tx_resume, 0);
 
 	netdev_tx_reset_queue(netdev_get_tx_queue(priv->dev, queue));
 }
-- 
2.53.0


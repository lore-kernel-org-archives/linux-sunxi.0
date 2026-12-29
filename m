Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540338;
	b=HUdD0+D5IE2i4KfDD4Uy+i0XVfb0wlTdY+x5Di7Xb2KGZOcXhlloTFj9V8XCc8kKlehY
	 NtoQ/w61QhHu/g9Moyjii6BkUCUo5gTOE9q/qTz2GcwNnq0f/vQUdr/31cydlqt++lUFJ
	 c1ZxP6jTRFoZwbYnOMV0Zo1NldVDuhq2SBEfk532E56JQZYIDR5BPLix6NBwu7BIoAlXg
	 DOJpgHrAANL7iJOvj9u6HyBrqcVijWMyKbsANhvRHxPaEGI38A3t4Q9ml/nag2+JjOAvb
	 sPK76TDEFHxNBv5O973VKH29kAe3pLYCmkeo0kNpfSBXFLvrPq6JpBniwJGmgpeAt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540338;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tldJ0O0plEJdK5XkBzBb5gtKChMW8bAZPgH00e1DP4o=;
	b=oMHYZxdLTHMWpgEHVC99osY/3jmuoM8v99o6DWo1ByHQoks2AuE89nGxwfC2uBVo6YJT
	 Q/OoTS6ppO74Ly0zaeg1dmw4usXbi/FiJXjGhDegMFDvEH1USyS33P1lHCQDzTqNDGX5S
	 oEzBEqzaESs4uqAK97Zp3iVGmpJBff4TDa3k/cFYsaBrK8PDTlev76Ymw8bDLPYMjuIgu
	 JSuZi1kUmOHAj03JMnfyhnQGqKc8jmAEnjrN5XTQzlw438GvDmeWTLFxbgYFYwmGIoM9W
	 dyYZDWWe163th2F/zl8sPntgexQp9qYnF3wltl3e0dT1Qm16Aq6tBZn/aEFSx5d0sRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=MR3B4tzG;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE34A606A330
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 10:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE34A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=MR3B4tzG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798540331;
	bh=tldJ0O0plEJdK5XkBzBb5gtKChMW8bAZPgH00e1DP4o=;
	h=From:To:Cc:Subject:Date;
	b=MR3B4tzGUPByuaLhWCSxJh2PhGGqZeWZTHzqIr7tWM55cAJIbC/Kv50X0NAnFvEOc
	 2JVFYrlOyc+flKm8rx9FXqe6kwVi8zp+mdCbySuBcSdmk3smB5GKs00WJuIiiUxRU+
	 nclN5m0Selk7xReRk2g2GJW7C3ZIyQPnn+y8EtZA=
Received: from BROOKSLI-MC5.tencent.com ([14.116.239.60])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 8082C40C; Tue, 29 Dec 2026 18:32:08 +0800
X-QQ-mid: xmsmtpt1798540328t8kkjmorv
Message-ID: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
X-QQ-XMAILINFO: M7eYf+upE0QRrxGaGfG5Cc++emeNmQ7mq8481lEfFfKwWpKf1l6MgnrMqb6LsM
	 FN/Nqel0EG0ZAUpo/7pb+oNq+i95QNssnfeLM1aPmd1WEk3ceSbRuDogK/qa4UwAeGTtiVMvb3NF
	 a3iTHXYE28+70Qb5LHexp3CD/rY9zLLbBll4Q1pXraWADbj7NDbKtrI+C8ZXb45LnDLJuQ2YL21a
	 Bmo79WFbE9KyRm7nY9KqW1IiyO83mTmE6qc9psybj7TFZatlZLBHhFaCtVKRLYyfRatHHmXBlNBC
	 iGxxpTvHK0BAn26tEZsGJrptc1sJ82s2lbF5r6Xl4ss+ABDf4saY8QY6zCp4XHXMAo+urp7kggY4
	 XSthijPs1PBi7IKQJMPxUrw0sD1hIGnaxD0tzfljlmH0GSKelDcPvrJ6asnzi+F574W7mreEm7Mx
	 pMZyWDowH23gD80LQtcNOX0RcYWNIv5yt1gH8QYX6XGy5u1B9jwAb38ZHm6DD/txFDt/MfaNg/n8
	 F6JEpjD2lFrAJGnbsMkHVxi28naGCOUSNVInVt6FsRuGJNVA+50xAvolkc9MPldhSdLZ6qidfptq
	 OeKtAFu/s3kBd8gR8xMSGisHtznf733r14hngfU06KU97u5Oiciiem+E3PMqKmrAQlUI+b6+k7F9
	 ZFs8Nyiwu7qLV1/yUUBHrRrtiJ6v/OdE/qsqtgx0UxzQ7ofW6YEUzWmsPj0iPKCBiOStYj/lfCfu
	 CTBht8mwD0F+R7ZE0ZiTtG67v1DOYTaZrYfBG6V9OsEGJoIvP1X8cSopa8wDrIpzroIucoT88yZf
	 1Q06KpVNfZPiWq3+tTTwHi2Q2QBnr8KQdFcnn+2wI8C/Kgjbs7nPvvUsQhYs7qOFI+FBwFc7xFKb
	 d20Y76Inz7PRGmTHUxnwzYwT85ILU78rO0BWMpZwq0kv00fvZa3wcfiViu/S4dWWejnOhRjWswuK
	 MPI0/aF6SesGROEC/TVTFVHRRf7GokfOTL7fAwuf3OI3jibcOZfHqgIaPrncNFUehWvhsCDlIzsM
	 I+THbUtJKV1X8mfjaoKl8jYfS6rBmsZHv/UmY6lDcneAoOmMsk+l3iOxn0HjZkiaIMdwM7X5UJAB
	 RWC55t92w/x7TbJnC5xOvGRDEk5u2lsR/3RwSsv6kpNh5Qg2k0KWhOO5cPb2gztCq2KVczLKPZAC
	 t0orsg6KQh94pXydHGWomfLuh/U1Q0QEPevnJIkrfMQkMcRA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Conley Lee <conleylee@foxmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	Corentin Labbe <clabbe.montjoie@gmail.com>
Subject: [PATCH] net: sun4i-emac: add TX DMA support
Date: Tue, 29 Dec 2026 18:32:07 +0800
X-OQ-MSGID: <20261229103207.44010-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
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

Add TX DMA support to the Allwinner sun4i EMAC driver and enable the
RX/TX dedicated DMA channels in the sun4i-a10 device tree.

The hardware TX DMA sequence is:
  - enable EMAC_TX_MODE_DMA_EN
  - submit DMA_MEM_TO_DEV to EMAC_TX_IO_DATA_REG via DRQ6
  - issue EMAC_TX_CTLx[0] from the DMA completion callback

The minimal fix required to make TX DMA work on A20 MarsBoard is to
restore CPU TX mode after issuing EMAC_TX_CTLx[0] by clearing
EMAC_TX_MODE_DMA_EN. Leaving this global bit set after the DMA TX
request leaves the EMAC TX state machine unstable; clearing it makes
the TX DMA path work.

Additional robustness and small bug fixes:
  - initialize req->dir for correct DMA error-path unmap
  - align TX DDMA transfer length to 4 bytes while keeping
    EMAC_TX_PLx as the real packet length
  - check TX DMA submit return value and fall back to PIO on failure
  - gate TX queue wake on TX RAM availability and TX DMA completion
  - terminate RX/TX DMA on watchdog timeout and reset driver state
  - remove per-packet dev_info logging (dev_dbg instead)

DTS: enable EMAC RX DMA DRQ 7 and TX DMA DRQ 6 for sun4i-a10.

Link: https://lore.kernel.org/linux-sunxi/tencent_E4BA4D6105A46CCC1E8AEF48057EA5FE5B08@qq.com/
Signed-off-by: Conley Lee <conleylee@foxmail.com>
---
 arch/arm/boot/dts/allwinner/sun4i-a10.dtsi  |   3 +
 drivers/net/ethernet/allwinner/sun4i-emac.c | 366 +++++++++++++-------
 2 files changed, 246 insertions(+), 123 deletions(-)

diff --git a/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi b/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
index cabf619c2e21..1d4924913752 100644
--- a/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
@@ -314,6 +314,9 @@ emac: ethernet@1c0b000 {
 			reg = <0x01c0b000 0x1000>;
 			interrupts = <55>;
 			clocks = <&ccu CLK_AHB_EMAC>;
+			dmas = <&dma SUN4I_DMA_DEDICATED 7>,
+			       <&dma SUN4I_DMA_DEDICATED 6>;
+			dma-names = "rx", "tx";
 			allwinner,sram = <&emac_sram 1>;
 			pinctrl-names = "default";
 			pinctrl-0 = <&emac_pins>;
diff --git a/drivers/net/ethernet/allwinner/sun4i-emac.c b/drivers/net/ethernet/allwinner/sun4i-emac.c
index 09b2abdfc9e8..6935a257f383 100644
--- a/drivers/net/ethernet/allwinner/sun4i-emac.c
+++ b/drivers/net/ethernet/allwinner/sun4i-emac.c
@@ -80,6 +80,7 @@ struct emac_board_info {
 	u16			tx_fifo_stat;
 
 	int			emacrx_completed_flag;
+	int			emactx_completed_flag;
 
 	struct device_node	*phy_node;
 	unsigned int		link;
@@ -88,15 +89,20 @@ struct emac_board_info {
 
 	phy_interface_t		phy_interface;
 	struct dma_chan	*rx_chan;
+	struct dma_chan	*tx_chan;
 	phys_addr_t emac_rx_fifo;
+	phys_addr_t emac_tx_fifo;
 };
 
 struct emac_dma_req {
 	struct emac_board_info *db;
-	struct dma_async_tx_descriptor *desc;
+	struct dma_chan *chan;
 	struct sk_buff *skb;
-	dma_addr_t rxbuf;
+	void *buf;
+	dma_addr_t mapped_buf;
 	int count;
+	enum dma_data_direction dir;
+	int channel;
 };
 
 static void emac_update_speed(struct net_device *dev)
@@ -217,9 +223,9 @@ static void emac_inblk_32bit(void __iomem *reg, void *data, int count)
 }
 
 static struct emac_dma_req *
-emac_alloc_dma_req(struct emac_board_info *db,
-		   struct dma_async_tx_descriptor *desc, struct sk_buff *skb,
-		   dma_addr_t rxbuf, int count)
+emac_alloc_dma_req(struct emac_board_info *db, struct dma_chan *chan,
+		   struct sk_buff *skb, void *buf, dma_addr_t mapped_buf,
+		   int count, enum dma_data_direction dir, int channel)
 {
 	struct emac_dma_req *req;
 
@@ -228,10 +234,13 @@ emac_alloc_dma_req(struct emac_board_info *db,
 		return NULL;
 
 	req->db = db;
-	req->desc = desc;
+	req->chan = chan;
 	req->skb = skb;
-	req->rxbuf = rxbuf;
+	req->buf = buf;
+	req->mapped_buf = mapped_buf;
 	req->count = count;
+	req->dir = dir;
+	req->channel = channel;
 	return req;
 }
 
@@ -240,7 +249,7 @@ static void emac_free_dma_req(struct emac_dma_req *req)
 	kfree(req);
 }
 
-static void emac_dma_done_callback(void *arg)
+static void emac_dma_rx_done_callback(void *arg)
 {
 	struct emac_dma_req *req = arg;
 	struct emac_board_info *db = req->db;
@@ -249,20 +258,17 @@ static void emac_dma_done_callback(void *arg)
 	int rxlen = req->count;
 	u32 reg_val;
 
-	dma_unmap_single(db->dev, req->rxbuf, rxlen, DMA_FROM_DEVICE);
+	dma_unmap_single(db->dev, req->mapped_buf, rxlen, DMA_FROM_DEVICE);
 
 	skb->protocol = eth_type_trans(skb, dev);
 	netif_rx(skb);
 	dev->stats.rx_bytes += rxlen;
-	/* Pass to upper layer */
 	dev->stats.rx_packets++;
 
-	/* re enable cpu receive */
 	reg_val = readl(db->membase + EMAC_RX_CTL_REG);
 	reg_val &= ~EMAC_RX_CTL_DMA_EN;
 	writel(reg_val, db->membase + EMAC_RX_CTL_REG);
 
-	/* re enable interrupt */
 	reg_val = readl(db->membase + EMAC_INT_CTL_REG);
 	reg_val |= EMAC_INT_CTL_RX_EN;
 	writel(reg_val, db->membase + EMAC_INT_CTL_REG);
@@ -271,59 +277,139 @@ static void emac_dma_done_callback(void *arg)
 	emac_free_dma_req(req);
 }
 
-static int emac_dma_inblk_32bit(struct emac_board_info *db,
-		struct sk_buff *skb, void *rdptr, int count)
+static void emac_transfer_to_phy(struct emac_board_info *db, int channel)
+{
+	u32 reg = channel == 0 ? EMAC_TX_CTL0_REG : EMAC_TX_CTL1_REG;
+
+	writel(readl(db->membase + reg) | 1, db->membase + reg);
+	netif_trans_update(db->ndev);
+}
+
+static void emac_maybe_wake_tx(struct emac_board_info *db)
+{
+	u16 channel = db->tx_fifo_stat & 3;
+
+	if (channel == 3 || !db->emactx_completed_flag)
+		return;
+
+	if (netif_queue_stopped(db->ndev))
+		netif_wake_queue(db->ndev);
+}
+
+static void emac_dma_tx_done_callback(void *arg)
+{
+	struct emac_dma_req *req = arg;
+	struct emac_board_info *db = req->db;
+	struct sk_buff *skb = req->skb;
+	unsigned long flags;
+	u32 reg_val;
+
+	spin_lock_irqsave(&db->lock, flags);
+	emac_transfer_to_phy(db, req->channel);
+
+	reg_val = readl(db->membase + EMAC_TX_MODE_REG);
+	writel(reg_val & ~EMAC_TX_MODE_DMA_EN, db->membase + EMAC_TX_MODE_REG);
+	spin_unlock_irqrestore(&db->lock, flags);
+
+	dma_unmap_single(db->dev, req->mapped_buf, req->count, req->dir);
+	dev_dbg(db->dev, "emac xmit with dma done: channel = %d, len = %d\n",
+		req->channel, req->count);
+	emac_free_dma_req(req);
+	dev_consume_skb_any(skb);
+
+	spin_lock_irqsave(&db->lock, flags);
+	db->emactx_completed_flag = 1;
+	emac_maybe_wake_tx(db);
+	spin_unlock_irqrestore(&db->lock, flags);
+}
+
+static int emac_dma_submit_request(struct emac_board_info *db,
+				   struct sk_buff *skb, void *buf, int count,
+				   enum dma_transfer_direction dir, int channel)
 {
+	int ret = 0;
 	struct dma_async_tx_descriptor *desc;
 	dma_cookie_t cookie;
-	dma_addr_t rxbuf;
+	dma_addr_t mapped_buf;
+	enum dma_data_direction data_dir;
+	struct dma_chan *chan;
 	struct emac_dma_req *req;
-	int ret = 0;
+	dma_async_tx_callback callback;
+
+	if (dir == DMA_DEV_TO_MEM) {
+		data_dir = DMA_FROM_DEVICE;
+		chan = db->rx_chan;
+		callback = emac_dma_rx_done_callback;
+	} else if (dir == DMA_MEM_TO_DEV) {
+		data_dir = DMA_TO_DEVICE;
+		chan = db->tx_chan;
+		callback = emac_dma_tx_done_callback;
+	} else {
+		dev_err(db->dev, "emac dma transfer direction must be "
+				"DMA_FROM_DEVICE or DMA_TO_DEVICE\n");
+		return -EINVAL;
+	}
 
-	rxbuf = dma_map_single(db->dev, rdptr, count, DMA_FROM_DEVICE);
-	ret = dma_mapping_error(db->dev, rxbuf);
+	mapped_buf = dma_map_single(db->dev, buf, count, data_dir);
+	ret = dma_mapping_error(db->dev, mapped_buf);
 	if (ret) {
-		dev_err(db->dev, "dma mapping error.\n");
+		dev_err(db->dev, "dma mapping error\n");
 		return ret;
 	}
 
-	desc = dmaengine_prep_slave_single(db->rx_chan, rxbuf, count,
-					   DMA_DEV_TO_MEM,
-					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		dev_err(db->dev, "prepare slave single failed\n");
+	req = emac_alloc_dma_req(db, chan, skb, buf, mapped_buf, count,
+				 data_dir, channel);
+	if (!req) {
+		dev_err(db->dev, "alloc emac dma req error.\n");
 		ret = -ENOMEM;
-		goto prepare_err;
+		goto dma_unmap_exit;
 	}
 
-	req = emac_alloc_dma_req(db, desc, skb, rxbuf, count);
-	if (!req) {
-		dev_err(db->dev, "alloc emac dma req error.\n");
+	desc = dmaengine_prep_slave_single(chan, mapped_buf, count, dir,
+					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc) {
+		dev_err(db->dev, "prepare slave single failed\n");
 		ret = -ENOMEM;
-		goto prepare_err;
+		goto free_dma_req_exit;
 	}
 
 	desc->callback_param = req;
-	desc->callback = emac_dma_done_callback;
+	desc->callback = callback;
 
 	cookie = dmaengine_submit(desc);
 	ret = dma_submit_error(cookie);
 	if (ret) {
 		dev_err(db->dev, "dma submit error.\n");
-		goto submit_err;
+		goto free_dma_req_exit;
 	}
 
-	dma_async_issue_pending(db->rx_chan);
+	if (dir == DMA_MEM_TO_DEV) {
+		db->emactx_completed_flag = 0;
+	}
+	dma_async_issue_pending(chan);
 	return ret;
 
-submit_err:
+free_dma_req_exit:
 	emac_free_dma_req(req);
-
-prepare_err:
-	dma_unmap_single(db->dev, rxbuf, count, DMA_FROM_DEVICE);
+dma_unmap_exit:
+	dma_unmap_single(db->dev, mapped_buf, count, data_dir);
 	return ret;
 }
 
+static int emac_dma_inblk_32bit(struct emac_board_info *db, struct sk_buff *skb,
+				void *rdptr, int count)
+{
+	return emac_dma_submit_request(db, skb, rdptr, count, DMA_DEV_TO_MEM,
+				       -1);
+}
+
+static int emac_dma_outblk_32bit(struct emac_board_info *db,
+				 struct sk_buff *skb, int channel)
+{
+	return emac_dma_submit_request(db, skb, skb->data, ALIGN(skb->len, 4),
+				       DMA_MEM_TO_DEV, channel);
+}
+
 /* ethtool ops */
 static void emac_get_drvinfo(struct net_device *dev,
 			      struct ethtool_drvinfo *info)
@@ -493,9 +579,9 @@ static void emac_init_device(struct net_device *dev)
 
 	spin_lock_irqsave(&db->lock, flags);
 
+	emac_reset(db);
 	emac_update_speed(dev);
 	emac_update_duplex(dev);
-
 	/* enable RX/TX */
 	reg_val = readl(db->membase + EMAC_CTL_REG);
 	writel(reg_val | EMAC_CTL_RESET | EMAC_CTL_TX_EN | EMAC_CTL_RX_EN,
@@ -518,18 +604,32 @@ static void emac_timeout(struct net_device *dev, unsigned int txqueue)
 	if (netif_msg_timer(db))
 		dev_err(db->dev, "tx time out.\n");
 
-	/* Save previous register address */
-	spin_lock_irqsave(&db->lock, flags);
+	if (db->tx_chan)
+		dmaengine_terminate_all(db->tx_chan);
+
+	if (db->rx_chan)
+		dmaengine_terminate_all(db->rx_chan);
 
 	netif_stop_queue(dev);
-	emac_reset(db);
 	emac_init_device(dev);
+
+	spin_lock_irqsave(&db->lock, flags);
+	db->emacrx_completed_flag = 1;
+	db->emactx_completed_flag = 1;
+	db->tx_fifo_stat = 0;
+	spin_unlock_irqrestore(&db->lock, flags);
+
 	/* We can accept TX packets again */
 	netif_trans_update(dev);
 	netif_wake_queue(dev);
+}
 
-	/* Restore previous register address */
-	spin_unlock_irqrestore(&db->lock, flags);
+static void emac_set_packet_len(struct emac_board_info *db, int channel,
+				int len)
+{
+	u32 reg = channel == 0 ? EMAC_TX_PL0_REG : EMAC_TX_PL1_REG;
+
+	writel(len, db->membase + reg);
 }
 
 /* Hardware start transmission.
@@ -540,53 +640,57 @@ static netdev_tx_t emac_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	struct emac_board_info *db = netdev_priv(dev);
 	unsigned long channel;
 	unsigned long flags;
+	u32 reg_val;
+	int len = skb->len;
+	int ret = 0;
 
+	spin_lock_irqsave(&db->lock, flags);
 	channel = db->tx_fifo_stat & 3;
-	if (channel == 3)
+	if (channel == 3 || !db->emactx_completed_flag) {
+		netif_stop_queue(db->ndev);
+		spin_unlock_irqrestore(&db->lock, flags);
 		return NETDEV_TX_BUSY;
+	}
 
 	channel = (channel == 1 ? 1 : 0);
 
-	spin_lock_irqsave(&db->lock, flags);
-
 	writel(channel, db->membase + EMAC_TX_INS_REG);
+	emac_set_packet_len(db, channel, len);
+
+	if (db->tx_chan) {
+		reg_val = readl(db->membase + EMAC_TX_MODE_REG);
+		writel(reg_val | EMAC_TX_MODE_DMA_EN,
+		       db->membase + EMAC_TX_MODE_REG);
+		ret = emac_dma_outblk_32bit(db, skb, channel);
+		if (ret) {
+			netdev_err(dev, "TX DMA submit failed (%d), fallback to PIO\n",
+				   ret);
+			goto pio_fallback;
+		}
+		/* Stop the queue until the DMA callback frees this request. */
+		netif_stop_queue(dev);
+		dev_dbg(db->dev, "xmit with dma: channel = %lu, len = %d\n",
+			channel, len);
+		goto dma_done;
+	}
 
-	emac_outblk_32bit(db->membase + EMAC_TX_IO_DATA_REG,
-			skb->data, skb->len);
-	dev->stats.tx_bytes += skb->len;
+pio_fallback:
+	/* Restore CPU TX mode before PIO fallback. */
+	reg_val = readl(db->membase + EMAC_TX_MODE_REG);
+	writel(reg_val & ~EMAC_TX_MODE_DMA_EN, db->membase + EMAC_TX_MODE_REG);
+	emac_outblk_32bit(db->membase + EMAC_TX_IO_DATA_REG, skb->data, len);
+	emac_transfer_to_phy(db, channel);
+	dev_consume_skb_any(skb);
 
+dma_done:
+	dev->stats.tx_bytes += len;
 	db->tx_fifo_stat |= 1 << channel;
-	/* TX control: First packet immediately send, second packet queue */
-	if (channel == 0) {
-		/* set TX len */
-		writel(skb->len, db->membase + EMAC_TX_PL0_REG);
-		/* start translate from fifo to phy */
-		writel(readl(db->membase + EMAC_TX_CTL0_REG) | 1,
-		       db->membase + EMAC_TX_CTL0_REG);
-
-		/* save the time stamp */
-		netif_trans_update(dev);
-	} else if (channel == 1) {
-		/* set TX len */
-		writel(skb->len, db->membase + EMAC_TX_PL1_REG);
-		/* start translate from fifo to phy */
-		writel(readl(db->membase + EMAC_TX_CTL1_REG) | 1,
-		       db->membase + EMAC_TX_CTL1_REG);
-
-		/* save the time stamp */
-		netif_trans_update(dev);
-	}
 
-	if ((db->tx_fifo_stat & 3) == 3) {
-		/* Second packet */
+	if ((db->tx_fifo_stat & 3) == 3)
 		netif_stop_queue(dev);
-	}
 
 	spin_unlock_irqrestore(&db->lock, flags);
 
-	/* free this SKB */
-	dev_consume_skb_any(skb);
-
 	return NETDEV_TX_OK;
 }
 
@@ -594,10 +698,9 @@ static netdev_tx_t emac_start_xmit(struct sk_buff *skb, struct net_device *dev)
  * receive the packet to upper layer, free the transmitted packet
  */
 static void emac_tx_done(struct net_device *dev, struct emac_board_info *db,
-			  unsigned int tx_status)
+			 unsigned int tx_status)
 {
 	/* One packet sent complete */
-	db->tx_fifo_stat &= ~(tx_status & 3);
 	if (3 == (tx_status & 3))
 		dev->stats.tx_packets += 2;
 	else
@@ -606,7 +709,8 @@ static void emac_tx_done(struct net_device *dev, struct emac_board_info *db,
 	if (netif_msg_tx_done(db))
 		dev_dbg(db->dev, "tx done, NSR %02x\n", tx_status);
 
-	netif_wake_queue(dev);
+	db->tx_fifo_stat &= ~(tx_status & 3);
+	emac_maybe_wake_tx(db);
 }
 
 /* Received a packet and pass to upper layer
@@ -630,7 +734,6 @@ static void emac_rx(struct net_device *dev)
 
 		if (netif_msg_rx_status(db))
 			dev_dbg(db->dev, "RXCount: %x\n", rxcount);
-
 		if (!rxcount) {
 			db->emacrx_completed_flag = 1;
 			reg_val = readl(db->membase + EMAC_INT_CTL_REG);
@@ -789,7 +892,6 @@ static irqreturn_t emac_interrupt(int irq, void *dev_id)
 
 	if (int_status & EMAC_INT_STA_TX_ABRT)
 		netdev_info(dev, " ab : %x\n", int_status);
-
 	/* Re-enable interrupt mask */
 	if (db->emacrx_completed_flag == 1) {
 		reg_val = readl(db->membase + EMAC_INT_CTL_REG);
@@ -833,7 +935,6 @@ static int emac_open(struct net_device *dev)
 		return -EAGAIN;
 
 	/* Initialize EMAC board */
-	emac_reset(db);
 	emac_init_device(dev);
 
 	ret = emac_mdio_probe(dev);
@@ -905,56 +1006,71 @@ static const struct net_device_ops emac_netdev_ops = {
 #endif
 };
 
-static int emac_configure_dma(struct emac_board_info *db)
+static int emac_configure_dma_channel(struct device *dev, const char *name,
+				      phys_addr_t fifo, struct dma_chan **chan)
 {
-	struct platform_device *pdev = db->pdev;
-	struct net_device *ndev = db->ndev;
-	struct dma_slave_config conf = {};
-	struct resource *regs;
-	int err = 0;
-
-	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	if (!regs) {
-		netdev_err(ndev, "get io resource from device failed.\n");
-		err = -ENOMEM;
-		goto out_clear_chan;
+	int ret = 0;
+	struct dma_slave_config conf = {
+		.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES,
+		.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES,
+		.dst_maxburst = 4,
+		.src_maxburst = 4,
+		.device_fc = false
+	};
+
+	if (!strcmp(name, "rx")) {
+		conf.direction = DMA_DEV_TO_MEM;
+		conf.src_addr = fifo;
+	} else if (!strcmp(name, "tx")) {
+		conf.direction = DMA_MEM_TO_DEV;
+		conf.dst_addr = fifo;
+	} else {
+		dev_err(dev, "emac dma channel must be rx or tx\n");
+		return -EINVAL;
 	}
 
-	netdev_info(ndev, "get io resource from device: %pa, size = %u\n",
-		    &regs->start, (unsigned int)resource_size(regs));
-	db->emac_rx_fifo = regs->start + EMAC_RX_IO_DATA_REG;
-
-	db->rx_chan = dma_request_chan(&pdev->dev, "rx");
-	if (IS_ERR(db->rx_chan)) {
-		netdev_err(ndev,
-			   "failed to request dma channel. dma is disabled\n");
-		err = PTR_ERR(db->rx_chan);
-		goto out_clear_chan;
+	*chan = dma_request_chan(dev, name);
+	ret = IS_ERR(*chan);
+	if (ret) {
+		dev_err(dev, "request dma channel %s failed, ret = %d.\n", name,
+			ret);
+		*chan = NULL;
+		return ret;
 	}
 
-	conf.direction = DMA_DEV_TO_MEM;
-	conf.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
-	conf.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
-	conf.src_addr = db->emac_rx_fifo;
-	conf.dst_maxburst = 4;
-	conf.src_maxburst = 4;
-	conf.device_fc = false;
-
-	err = dmaengine_slave_config(db->rx_chan, &conf);
-	if (err) {
-		netdev_err(ndev, "config dma slave failed\n");
-		err = -EINVAL;
-		goto out_slave_configure_err;
+	ret = dmaengine_slave_config(*chan, &conf);
+	if (ret) {
+		dev_err(dev, "config %s dma slave failed, ret = %d.\n", name,
+			ret);
+		dma_release_channel(*chan);
+		*chan = NULL;
 	}
 
-	return err;
+	return ret;
+}
 
-out_slave_configure_err:
-	dma_release_channel(db->rx_chan);
+static void emac_configure_dma(struct emac_board_info *db)
+{
+	struct platform_device *pdev = db->pdev;
+	struct device *dev = db->dev;
+	struct resource *regs;
 
-out_clear_chan:
 	db->rx_chan = NULL;
-	return err;
+	db->tx_chan = NULL;
+
+	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!regs) {
+		dev_err(dev, "get io resource from device failed.\n");
+		return;
+	}
+
+	dev_info(dev, "get io resource from device: %pa, size = %u\n",
+		 &regs->start, (unsigned int)resource_size(regs));
+	db->emac_rx_fifo = regs->start + EMAC_RX_IO_DATA_REG;
+	db->emac_tx_fifo = regs->start + EMAC_TX_IO_DATA_REG;
+
+	emac_configure_dma_channel(dev, "rx", db->emac_rx_fifo, &db->rx_chan);
+	emac_configure_dma_channel(dev, "tx", db->emac_tx_fifo, &db->tx_chan);
 }
 
 /* Search EMAC board, allocate space and register it
@@ -999,8 +1115,7 @@ static int emac_probe(struct platform_device *pdev)
 		goto out_iounmap;
 	}
 
-	if (emac_configure_dma(db))
-		netdev_info(ndev, "configure dma failed. disable dma.\n");
+	emac_configure_dma(db);
 
 	db->clk = devm_clk_get(&pdev->dev, NULL);
 	if (IS_ERR(db->clk)) {
@@ -1039,6 +1154,7 @@ static int emac_probe(struct platform_device *pdev)
 	}
 
 	db->emacrx_completed_flag = 1;
+	db->emactx_completed_flag = 1;
 	emac_powerup(ndev);
 	emac_reset(db);
 
@@ -1091,6 +1207,11 @@ static void emac_remove(struct platform_device *pdev)
 		dma_release_channel(db->rx_chan);
 	}
 
+	if (db->tx_chan) {
+		dmaengine_terminate_all(db->tx_chan);
+		dma_release_channel(db->tx_chan);
+	}
+
 	unregister_netdev(ndev);
 	of_node_put(db->phy_node);
 	sunxi_sram_release(&pdev->dev);
@@ -1118,7 +1239,6 @@ static int emac_resume(struct platform_device *dev)
 	struct net_device *ndev = platform_get_drvdata(dev);
 	struct emac_board_info *db = netdev_priv(ndev);
 
-	emac_reset(db);
 	emac_init_device(ndev);
 	netif_device_attach(ndev);
 
-- 
2.43.7


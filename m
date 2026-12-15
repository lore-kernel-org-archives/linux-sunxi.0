Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375360;
	b=mLOuu+DXkSxOBrmIrZxAnDPYnptuxI7ipL1GSyYiH/s7FZpwf5r9VN3xR+9sX4bmuDyC
	 7jO/CfZjMqz6Fs3eoXC+KA0VLaJZrVHDDw2mG9IC3yJWGcal2OoTGUQJBZQTVmYPKmEzJ
	 4+uiRst9K9aGeMMJe1biG9hdqDCv16UVn78di6l+mpOjd4g9umX7sUu/Xu9zvFf3Ss8lY
	 VpaBniXbpbGnldBbI8v7sLiso7/Rn6Jx0Odd4DLcTZBqDxLuT1J52JO0KMKXbhSJTtrE4
	 yS1FErUXpRGnZFM5t531fxJZQJmQY4fF3Sl7+80TXDhNDZqU5cTyx7mtQI2MH22R9zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7SQDdsEXyN3rCKPiRZRaxzdX8DpdUEg+x/JNBLZAqDs=;
	b=nndPBnNjpFNhDZ1v8dP/pk8F6ZQMRjfTfEy+VP4j0xxrr8OrXYcoGkkyTGJfWnwqqUXM
	 hXSUaoE6pqOzX2iUBkpt8eljZHCZNt3TOZAu8wUdBS+aGAMHqxb2pMTOdYuCHVQy/voTX
	 XcBv3DQ3YqOov0w5a2D807ITYkUR12mgvXCvED1Q/aW/5T15VFuSPzI4CUaWzyfZ2UDh9
	 b7SC95yCfm/aNWuRzyaHNe+tIKPdMTbSUYMpRL4u6ljaa+UQrE492IqmsU0Z3LrVdBpnk
	 WdLY5J0c0ocO3SUSnttLNPzQ1Lgdw8WvqcOtoip/TkGsUjN2AaUUQCwa/S93luevwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfPnZUk7;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A981F60A2600
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A981F60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfPnZUk7
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57ed36fe5eeso789760b6e.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375359; x=1797980159; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SQDdsEXyN3rCKPiRZRaxzdX8DpdUEg+x/JNBLZAqDs=;
        b=NfPnZUk7hzuS1oJxPgknk/efVqi2mvNHiwK7GWjZ72hwGHdCAmc5V20kQSdAnD1ORd
         9Dsvk9o7SswweJwRbCXtsEUtXNg/DbbylSIYJiWH6rSmWKSYcro2fNomOhmjOllW/NHH
         wN2pPE47HjVJ9GijW2w5gzVlC6aVxeCqEhISYMblMCvBEdruj8/uUsu7PyDonuJTsdTj
         IVRODflA4bYb9QaG22NN/Ktx7oZyQLw+T2Dz7rVF+TR/rpfDmb5Mgj4Qv0l1t/wGx5sm
         4f+hfpkL9UkkJt9ChmFbUkMZ80FgXmo5lNzz7CnOuzzJkowwqpvlDRt4peNEWaVyNcTL
         q+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375359; x=1797980159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SQDdsEXyN3rCKPiRZRaxzdX8DpdUEg+x/JNBLZAqDs=;
        b=hp9HLZZnoLfN4qOOG0EXRid+tCSJZ6aVVYY+WJdpn7OXb3w8uckeWRbvCOlsZ22qbn
         en3pNcZhChWNe2b38gu5dXqjfHROuEsuL8lbB9Csq367WcPFbPAinhoeHkOPWSKh5psn
         5V/apCon+Iy27HcP02ri+ypm1QZ1iQ/3s0xJBTqhlsnrQlIHgTFcUfOhQJNazA/YeQmQ
         tNYTlxJV4ud3TImR6djVZaJRuFgIQ/8ueLGel9eR8HK94OqYZvGjLBMQCi61i2TcxTs8
         fNU9KLUIo0x7p3YBrVdWnKI+htJSHgflNCUBpIG19iB59F/LSBGzh7boo2PXz84rv5rn
         qMHg==
X-Forwarded-Encrypted: i=1; AL+hErFghe5+o3VMZI7FEF1yKHkONeE82n12MhFJhL/MMD1OP0kBcCE97CZPm+5mrMFgIJwKE+MRyLS/a2Gn6Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uG6OgC6tf+qxafOEB8mC2AzGS179DY4m0etkKVNJWXm6EndjjHn
	JbPGMuTRw1EKaOyx8Va0PCfWMDCov9cMGeXevMJInfnkudbAvHJYxlF/
X-Gm-Gg: AZFdTZcWR6MNXL1WPLlzpFyAM2xqI0kCsXmhiSr5VRbDyfL37x11rpTzIzcP4no6CJ6
	ESaHVd1cZeeFE/muy+D6twl79xdGfzekLiz334VdYzYkW/l3STIV5dJukWXWH0+kmWRcsbIdSeV
	jAK25YSBqYD8AYJ7l5w3vM89RnSddm0GEw9R4tQG8X95zOH1R7KZ8YWyQlGwqx90HTlbyZR7a+u
	dCvEC+zVkh03dwQHBRSMw6SgK5vjn5mqLCowt+dnqnd2ys7F/osVDsfc+Na3+kYlZBlwu2l5Yki
	lbM7br/WNnl2UFbM6fxNSLRwPYM6T8HyLSIMy+91j1poTH83k4e0OthNAsIWlnZRhe97X+DLU5B
	cQd8jlspDArCk+8LWtT2EeXRl6GZuXsWZMZcIeN4txMVRktesDjVVhN0akQUQoufPMdJMtrjalm
	zg3t2d17ONsF+KqJ0SLOwYLXc6dxK+tccTcr/V40V14G6Wv3CXrk33X9h5ghv8icJkTbTgTHILY
	ln/HfBt/ocJUZgK+eUMQ2R/x9s3vOMRHqf4TeIpBchIGmEKXE1lfBxJtwKfaFbFvrWQX/mj/DXu
	xsvfO+F8ep10jGMY4dSQ2T+29m2MSkvawpDM9uS2wjPrl/sfY3IwwNpLyBtHLiFcCxGwZMr25OU
	FhTNnJL1/d2LVeRrdFg08g0uAs6ekDIk+ePJN5M4K3c/OAwTj7ElQZuESWUojalocWcJThKYl4r
	qPQc8+XQbbsrumH8iP3yOE8B5aofchY2ANY9yO30Kwes23Df7LgTEMQG96l8LiVSTtSdpF5q0cT
	3N4
X-Received: by 2002:a05:6808:4f07:b0:572:8a:59e8 with SMTP id 5614622812f47-582426894c5mr266841b6e.55.1797375358352;
        Tue, 15 Dec 2026 14:55:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:46 -0700
Subject: [PATCH v4 7/8] dmaengine: sun4i: retire interrupt state before
 channel reuse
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-7-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When an IRQ handler samples pending status just before a physical
channel is terminated and reassigned, it can attribute the old event
to the new owner and complete the new transfer prematurely. Releasing
a completed channel before masking and clearing its interrupt state can
also let old cleanup disable interrupts for its replacement.

Recheck each pending bit under the owning virtual channel's lock.
Acknowledge half-transfer and cyclic end events under that lock.
Clear the cyclic end bit before programming the next transfer so a
late acknowledgment cannot clear its completion. These per-event
register reads and writes can delay audio DMA restart, especially
when several channels interrupt together. A cyclic-only pass no
longer needs to read and rewrite the interrupt enable register.

For non-cyclic completions, keep the physical channels reserved until
the end of the interrupt pass. Mask their half- and end-transfer
interrupts and clear their pending bits in one batch under the device
lock. Flush the write before releasing any channel for reuse. On
termination, stop the DMA and retire the channel the same way.

Claim and arm a physical channel only when a virtual channel has work
to start. Clear any masked status from its previous owner before
enabling interrupts for the new transfer. The enable-register read
also flushes the pending-bit clear. This avoids repeatedly claiming
and releasing idle channels during IRQ redispatch.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 151 +++++++++++++++++++-----------------------------
 1 file changed, 60 insertions(+), 91 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 8363ecd04ba8..0f3fe170749c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -99,6 +99,8 @@
 /* General register offsets */
 #define SUN4I_DMA_IRQ_ENABLE_REG		0x0
 #define SUN4I_DMA_IRQ_PENDING_STATUS_REG	0x4
+#define SUN4I_DMA_IRQ_HALF(n)			BIT(2 * (n))
+#define SUN4I_DMA_IRQ_END(n)			BIT(2 * (n) + 1)
 
 /* Normal DMA register offsets */
 #define SUN4I_NDMA_CHANNEL_REG_BASE(n)		(0x100 + (n) * 0x20)
@@ -310,7 +312,8 @@ static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 }
 
 static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
-						  struct sun4i_dma_vchan *vchan)
+						  struct sun4i_dma_vchan *vchan,
+						  bool half)
 {
 	struct sun4i_dma_pchan *pchan = NULL, *pchans = priv->pchans;
 	unsigned long flags;
@@ -330,9 +333,19 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
+		u32 mask = SUN4I_DMA_IRQ_HALF(i) | SUN4I_DMA_IRQ_END(i);
+		u32 irqs;
+
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+
+		/* The enable read also flushes the pending status write. */
+		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		irqs = readl(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+		irqs &= ~mask;
+		irqs |= half ? mask : SUN4I_DMA_IRQ_END(i);
+		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -340,16 +353,26 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	return pchan;
 }
 
-static void release_pchan(struct sun4i_dma_dev *priv,
-			  struct sun4i_dma_pchan *pchan)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 {
+	/* Each end bit is immediately above its half-transfer bit. */
+	u32 mask = end_irqs | (end_irqs >> 1);
 	unsigned long flags;
-	int nr = pchan - priv->pchans;
+	u32 irqs;
+	int bit;
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	WRITE_ONCE(pchan->vchan, NULL);
-	clear_bit(nr, priv->pchans_used);
+	irqs = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+	writel_relaxed(irqs & ~mask, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+	writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Flush the whole batch before making any channel available. */
+	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+
+	for_each_set_bit(bit, &end_irqs, 32) {
+		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		clear_bit(bit >> 1, priv->pchans_used);
+	}
 
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
@@ -375,33 +398,6 @@ static void configure_pchan(struct sun4i_dma_pchan *pchan,
 	}
 }
 
-static void set_pchan_interrupt(struct sun4i_dma_dev *priv,
-				struct sun4i_dma_pchan *pchan,
-				int half, int end)
-{
-	u32 reg;
-	int pchan_number = pchan - priv->pchans;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	reg = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-
-	if (half)
-		reg |= BIT(pchan_number * 2);
-	else
-		reg &= ~BIT(pchan_number * 2);
-
-	if (end)
-		reg |= BIT(pchan_number * 2 + 1);
-	else
-		reg &= ~BIT(pchan_number * 2 + 1);
-
-	writel_relaxed(reg, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-
-	spin_unlock_irqrestore(&priv->lock, flags);
-}
-
 /*
  * Execute pending operations on a vchan
  *
@@ -418,15 +414,9 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	struct sun4i_dma_contract *contract = NULL;
 	struct sun4i_dma_pchan *pchan;
 	struct virt_dma_desc *vd;
-	int ret;
 
 	lockdep_assert_held(&vchan->vc.lock);
 
-	/* We need a pchan to do anything, so secure one if available */
-	pchan = find_and_use_pchan(priv, vchan);
-	if (!pchan)
-		return -EBUSY;
-
 	/*
 	 * Channel endpoints must not be repeated, so if this vchan
 	 * has already submitted some work, we can't do anything else
@@ -434,8 +424,7 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	if (vchan->processing) {
 		dev_dbg(vchan_chan_dev(&vchan->vc),
 			"processing something to this endpoint already\n");
-		ret = -EBUSY;
-		goto release_pchan;
+		return -EBUSY;
 	}
 
 	do {
@@ -444,8 +433,7 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 		if (!vd) {
 			dev_dbg(vchan_chan_dev(&vchan->vc),
 				"No pending contract found");
-			ret = 0;
-			goto release_pchan;
+			return 0;
 		}
 
 		contract = to_sun4i_dma_contract(vd);
@@ -458,24 +446,20 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 		}
 	} while (list_empty(&contract->demands));
 
+	/* Only claim and arm a channel once there is work to start. */
+	pchan = find_and_use_pchan(priv, vchan, contract->use_half_int);
+	if (!pchan)
+		return -EBUSY;
+
 	/* Now find out what we need to do */
 	promise = list_first_entry(&contract->demands,
 				   struct sun4i_dma_promise, list);
 	vchan->processing = promise;
-
-	/* ... and make it reality */
-	if (promise) {
-		vchan->contract = contract;
-		vchan->pchan = pchan;
-		set_pchan_interrupt(priv, pchan, contract->use_half_int, 1);
-		configure_pchan(pchan, promise);
-	}
+	vchan->contract = contract;
+	vchan->pchan = pchan;
+	configure_pchan(pchan, promise);
 
 	return 0;
-
-release_pchan:
-	release_pchan(priv, pchan);
-	return ret;
 }
 
 static int sanitize_config(struct dma_slave_config *sconfig,
@@ -999,8 +983,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		set_pchan_interrupt(priv, pchan, 0, 0);
-		release_pchan(priv, pchan);
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1130,37 +1113,38 @@ static void sun4i_dma_issue_pending(struct dma_chan *chan)
 static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun4i_dma_dev *priv = dev_id;
+	void __iomem *pending = priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG;
 	struct sun4i_dma_pchan *pchans = priv->pchans, *pchan;
 	struct sun4i_dma_vchan *vchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
-	unsigned long pendirq, irqs, disableirqs;
-	int bit, i, free_room, allow_mitigation = 1;
+	unsigned long pendirq, end_irqs;
+	int bit, i, allow_mitigation = 1;
 
-	pendirq = readl_relaxed(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	pendirq = readl_relaxed(pending);
 
 handle_pending:
+	end_irqs = 0;
 
-	disableirqs = 0;
-	free_room = 0;
-
-	for_each_set_bit(bit, &pendirq, 32) {
+	for_each_set_bit(bit, &pendirq, 2 * priv->cfg->dma_nr_max_channels) {
 		pchan = &pchans[bit >> 1];
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 
 		spin_lock(&vchan->vc.lock);
-		if (vchan->pchan != pchan || !vchan->processing) {
+		/* The channel may have been reused since pendirq was sampled. */
+		if (vchan->pchan != pchan || !vchan->processing ||
+		    !(readl_relaxed(pending) & BIT(bit))) {
 			spin_unlock(&vchan->vc.lock);
 			continue;
 		}
 		contract = vchan->contract;
+		/* Non-cyclic ends are acknowledged during channel retirement. */
+		if (!(bit & 1) || contract->is_cyclic)
+			writel_relaxed(BIT(bit), pending);
 
-		/*
-		 * Disable the IRQ and free the pchan if it's an end
-		 * interrupt (odd bit)
-		 */
+		/* End interrupts occupy the odd bits. */
 		if (bit & 1) {
 			/*
 			 * Move the promise into the completed list now that
@@ -1191,35 +1175,21 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				vchan->processing = NULL;
 				vchan->pchan = NULL;
 
-				free_room = 1;
-				disableirqs |= BIT(bit);
-				release_pchan(priv, pchan);
+				/* Keep the pchan reserved until the batch is retired. */
+				end_irqs |= BIT(bit);
 			}
 		} else {
-			/* Half done interrupt */
+			/* Non-cyclic transfers leave half interrupts disabled. */
 			if (contract->is_cyclic)
 				vchan_cyclic_callback(&contract->vd);
-			else
-				disableirqs |= BIT(bit);
 		}
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	/* Disable the IRQs for events we handled */
-	spin_lock(&priv->lock);
-	irqs = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-	writel_relaxed(irqs & ~disableirqs,
-		       priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-	spin_unlock(&priv->lock);
-
-	/* Writing 1 to the pending field will clear the pending interrupt */
-	writel_relaxed(pendirq, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Retire completed channels together before dispatching more work. */
+	if (end_irqs) {
+		release_pchans(priv, end_irqs);
 
-	/*
-	 * If a pchan was freed, we may be able to schedule something else,
-	 * so have a look around
-	 */
-	if (free_room) {
 		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
@@ -1233,8 +1203,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	 * to avoid a too long a loop
 	 */
 	if (allow_mitigation) {
-		pendirq = readl_relaxed(priv->base +
-					SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		pendirq = readl_relaxed(pending);
 		if (pendirq) {
 			allow_mitigation = 0;
 			goto handle_pending;

-- 
2.53.0


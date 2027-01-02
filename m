Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913832;
	b=CMb81ygvTzsBsFnYyocSYOD4sUCpaVeC8SHO7vkdHgxATUUIEqA+iRCu98pbGWeLuU9y
	 GUqjxWmkliGSbVj6XYf0j3GMBOJ1II1h0hGXTYL1DULEcCuSNYMzMd0Yq4HETaAALvr5X
	 jCkh58k4nM1e9UoFex3R1DlhZm4plosy6HogrG7R1E4hWAmK15RliwtuG8CJ/zsDW18hB
	 mYW5IYj5gruLt7tBGUf3duM1iWZEYXEZ5GOsN4kQ+d/OnBiOwrqNvw0zGoiGgJcJr+8Se
	 5LhfQpfJYMNdgc9SNpABkxlXGBMGc6onOpEQGGT+9ez6aLqGnEhuHTrfD2bNwRlD/6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OZf4FHBmEsWhSm+Qt9PzgntqoeN+6DRQC1N/jkap18Q=;
	b=GPGKWLNVMnlhyqpWhXMudEpe1OqtTjnCDHRaF6LBSrsqMjVR8BZlRmTjNgNQWk7wSJkY
	 SGvuuy/O40XHWv0Nbt/pAlBnTNnZ1JUCgc6T61yaK+rI4+q0IcFzWIyVrKKkgTjuhtfyD
	 9RRt9+tCH0fVb4C6SSs463V0MQbuVuAXjCNDas7CgvhV/YJ0v0XLuaN0bINMHQ3eNqaql
	 ARPa88hl0huzgFA/fvi6TvbnNLbs1L6BM6FIeYSSbNlRka+dPfSEUPobkQKrgLdaVRhGP
	 XcN5uTD1Rs4SJuuX1c0lmFNoy5pu6ZPs5go/zzJHaG7qf78zzYOzWvAB0wAdCaYphdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVi6RyZa;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFA3606A6A9
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFA3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVi6RyZa
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71e0105c82aso4927000eaf.0
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913831; x=1799518631; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZf4FHBmEsWhSm+Qt9PzgntqoeN+6DRQC1N/jkap18Q=;
        b=RVi6RyZaFtspoDm7SHFkRZ5jUo6JA7xHwbgB42JUqifLOcNNmUwOV5drAygWF18lU2
         fFxXN2ExOeAKyEQrc3pUBRmMN7zHwawe1VutQrIo6ypiGHdodytKRFd0mpa7n7rI5aPo
         NVH6PeJ/1K56wTCRuIg9mVPhcn9wnloP4TRR2/GMvY9N1EpfnCa91fNcUAlj4Xcw6/RS
         uloyqLJHFtGWH/XvyH5ka+8OKQe5iPh8sk87Xv3Ew0FrlWC7DT7OWF7tDCLAHa6NEUM7
         aL+2IIB2N3BbhNvE1nSxYQNwW0iJES5Prft8Wm/5kn968XLIWkwGBoofnyb6lvn/AjIX
         AIWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913831; x=1799518631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZf4FHBmEsWhSm+Qt9PzgntqoeN+6DRQC1N/jkap18Q=;
        b=ma4mvWpG6Ykwqo9CtcvR85USc+8HAz0UJxcAaPhSFPnEwagWG+YiGcYRBMmZzcfvWY
         7XettBCbd4OsoP0O/cO67gKUli6FCgAX3UiyDiI5Zz4GX0hbvwL014w4TPkAp7ZRnvR1
         3zk10PJLMmdqCsKBAKnWVzIEjemIpyV3LIrC4WYkywbZWl1Cdq2PvOfHFGDm4XWhsi28
         Y5XQENPbnbh6szOB2O6f0Nh5nhhq7m83WuNcIympj8PpxXpj+xGS0RXqW33V2b6ZzZ5/
         w9klr4xnL7y2tAb8y+avZAp1aqN75U57pItOjIE6GCnDWsjL/GkKmtiWASsDUBbIoKtS
         Ylog==
X-Forwarded-Encrypted: i=1; AL+hErFsZAJSy8Apqn/ZJUe76YnkF3F8oeNHbmzsOfubB/eSf9GYPYKioMwiwzyAiHt/aT6jWKEgTJUEpc0Ihw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG30rlDx05hOM03Phg+UCnbvaO0AxU0Q1aUBe70luCy3Y1mR1xZ
	KHGjagAkF9qPw1P1tCQ0B1vY282ZsauNCovWfl+ovwtdJH0tjuYoSQfE
X-Gm-Gg: AZFdTZeKgDPcvlqcejieaP9ffYXu0PUriGYGsH4CfsFFDoHplywtJJtIaQUEjDZDyXX
	sUmC/tFK2FNFZoqK+RzsjVWMq9ApQh1845+Y6g6O5CSpd8u3YIJxt+GOkMICK3Z6CPjiIQdWH9a
	As6/eqjC9ysmAqj0cXIRil6fcsRFT87WF8yqskmYLUDU1lg6KtnbtJBl9pnvMkxAc8IPaa2CCf8
	pAu0eTzIiGOOtF7wa+fqo0u9s8JQ5/fJfOCL4TE1vZJ4Ht9m/lD4HJll3Z+dqmjW2B63NgEGP1h
	7odXd0I9Oo8oZ1aYQoyZDmOCcnVH5Nyht2yfDzGOveqsoK/e85z9jXNBMeCqvfZDbOfY74V24ss
	vK+Fw3SMUsUpqOw67kcwYkWOB6v0enesfWt/VpAO25X1Qh6IkbxAnqpVTURw7jI35fFMneuQPBX
	6wgPNHpGnOnGBt03Lq669fBddIS28iZxwD/EJCYl42Kp3WPjtPkutmHPXhsOp5Vu4NIq/S4+m1Z
	otSoTxl1aHfDlcg89YgAqJq/P80A8IimSaeQbxUd6mSMWRzzrHJxgnTeMQ9pOX903Ncq6QbHPa9
	qtFX84zhqGJPRoF1YxgE7LxNVk4m8QfCn+ffPtZ7R3Yr6uQRnPkf37YSA2sx8eenUYKGmMjuJr6
	mRkrofH5CEicrlgEurVWloyErxxMjJdgna48TUCeJ2DwiJ7snB2YUTLnzd63Opx/8Mg46LAD/OL
	1pKqk3pgOVqdr4I78h4NwqR5muSSjbLvHYPICtOD96RW1H7sOzpyuuo9fRkW1i8V5ivMT0DWF04
	ntDGtSbQ9+2CaNKsEXIk48U
X-Received: by 2002:a05:6820:809:b0:71b:bfdc:456e with SMTP id 006d021491bc7-73ac8738cf9mr25951266eaf.85.1798913830856;
        Sat, 02 Jan 2027 10:17:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:51 -0700
Subject: [PATCH v8 7/8] dmaengine: sun4i: retire interrupt state before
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-7-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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
to the new owner and complete the new transfer prematurely. A stale
half-transfer bit must not queue a callback for a cyclic contract
that did not enable half-transfer interrupts. Releasing a completed
channel before masking and clearing its interrupt state can also let
old cleanup disable interrupts for its replacement.

Recheck each pending bit under the owning virtual channel's lock.
Acknowledge half-transfer and cyclic end events under that lock, but
queue half-transfer callbacks only for contracts armed for them.
Clear the cyclic end bit before programming the next transfer so a
late acknowledgment cannot clear its completion. These per-event
register reads and writes can delay audio DMA restart, especially
when several channels interrupt together. A cyclic-only pass avoids
the device lock and interrupt-enable read-modify-write. Filter both
pending snapshots against enabled interrupts, but skip the mitigation
pass's enable-register read when no status is pending.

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
 drivers/dma/sun4i-dma.c | 157 ++++++++++++++++++++----------------------------
 1 file changed, 65 insertions(+), 92 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 5c79645f4fc4..1e70b19cbbee 100644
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
@@ -1134,37 +1117,40 @@ static void sun4i_dma_issue_pending(struct dma_chan *chan)
 static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun4i_dma_dev *priv = dev_id;
+	void __iomem *pending = priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG;
+	void __iomem *enable = priv->base + SUN4I_DMA_IRQ_ENABLE_REG;
 	struct sun4i_dma_pchan *pchans = priv->pchans, *pchan;
 	struct sun4i_dma_vchan *vchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
-	unsigned long pendirq, irqs, disableirqs;
-	int bit, i, free_room, allow_mitigation = 1;
+	unsigned long pendirq, end_irqs;
+	int bit, i, allow_mitigation = 1;
 
-	pendirq = readl_relaxed(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Disabled status bits are cleared when their channel is next armed. */
+	pendirq = readl_relaxed(pending) & readl_relaxed(enable);
 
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
@@ -1195,35 +1181,21 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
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
-			if (contract->is_cyclic)
+			/* Only contracts armed for half interrupts report them. */
+			if (contract->is_cyclic && contract->use_half_int)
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
@@ -1237,8 +1209,9 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	 * to avoid a too long a loop
 	 */
 	if (allow_mitigation) {
-		pendirq = readl_relaxed(priv->base +
-					SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		pendirq = readl_relaxed(pending);
+		if (pendirq)
+			pendirq &= readl_relaxed(enable);
 		if (pendirq) {
 			allow_mitigation = 0;
 			goto handle_pending;

-- 
2.53.0


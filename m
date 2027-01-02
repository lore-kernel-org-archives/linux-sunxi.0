Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913834;
	b=do7/gdZI0rN7fZcaPhiFvnRnK0Vqkgtk/nBTf/ezhcvQPpY1RIpJ2lfFdZ8gBQXuHgLr
	 WATGkxKkBArnuMEAh3NlKMwL8LCIfmDzQ37TjPTQPl5hgHVZiq+VoC/C1PeNwE7AT55zM
	 l05GDRx9vIaZkktHM22lmaFAtMtpZyyctOmEUuHWt+AQTJ+M/s8OyEVwgCl974QaEoF6A
	 2Jqq+kWsydWbhy9iUZfoUNAU5y/slFN1c7xuCShNpxp9UJc+62R07qfSuVqZPEfg+07Pg
	 f+57f5mzH+Afwa9vNTttLpDvfo0x8KTKp9zfuASi6U/c9cjba9axr+UpIrj4io5BCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=T5ZOCfTRzsTiPV9E+pDXsWqigXHzGh19s2ot6N9cvuc=;
	b=lFaZC31dltRIQ/MXnZtkZdpENoPCzpE9KGRTWyTdthUt65wgSTJi7JrVSKhSHOSqZZe2
	 3rSQfIYe7lLcktIftdS91dvs7ox/fmj4s/wpqVo3B+zRBCrHlyl2IzrFMUBaobl/jgdWf
	 BEcsCyYr0VflIRay75+PJDZiisrBpEMNOeRyckJco/KILcHjlQIYWFCHRYvFF7TEUkFMT
	 jjBheg/mrx2z1hAf9OCMLOXiGkRGbCsM0rcVOQZ2ke1DrKSWTFsNc97FTQS+XXAbjrQoo
	 umKTLB9XEE+/hF7bkr9dKaaiUYfxTK2TcCh+Vh46EP5kuWSAp+QYtS1z9kpOujVCXIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UH7RnlA+;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E3C606A6B4
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E3C606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UH7RnlA+
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-52fcd0a00efso1840388fac.1
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913832; x=1799518632; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5ZOCfTRzsTiPV9E+pDXsWqigXHzGh19s2ot6N9cvuc=;
        b=UH7RnlA+o5z6Hwih7bFPm2oR9S5OCMSErNrzAkTydjQfghEsSUgBbcfWB/IRND6foF
         YBsZFzVOcmX2qdT7+3pJx91wgH0LEIyK90B02wWfnB+T2vFwYvmbaWxBb0C18qQK9jNU
         gDk3sH6cidqaVIT+IEwZ0XgPHHcZSPYru2XpkkCDfubw74fAKZtn18x7M+TL3yppbdrm
         ylk8kMT0vEqdPXkLrvMHLiLP2KiIWzl6g7TnbnoAppa6KQHg86tP3+jYVPv23u8aDgz1
         k3yWFcaEiDimZz4MB0E1Ju7qg2Xqv2BJDz1tEMqHaMAWDWkOWzwqbx9LbyqgZokWFyr0
         DPAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913832; x=1799518632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5ZOCfTRzsTiPV9E+pDXsWqigXHzGh19s2ot6N9cvuc=;
        b=NfiONpFblFJ0q7Jj9S/R476uCQeOIyjc/KfFRcMYWLzk3W9OgfhYxnpCvyXdgQWIGr
         rAM1f8xvmd2PAot0QWTrC6arenrdf55wqDVAU5H3hZJLrDYtfCdwfxr3U1sPFqg+tPWO
         f7ol82/pxZQkPAczelAdb0NJP0k751zZ/BJMoMxzh5Cnidj1l2UpjGkooO0qRIMHrErL
         28fnKA4u9DRPgLf0b0QWTC4WRwWHTZKFHAT7W79h8oM/11sQcasUAEJ8cJRf5gphJx9W
         giHwVcHUvkRKVSRjUL9RAnoV6+YG5t6KYinD6qA/75GivaKRYbjrnCyXSnP84cRYiYlR
         mJZA==
X-Forwarded-Encrypted: i=1; AL+hErFypnoNuGKKTdNA0eQg++/7KidpVeObHu7aaKA12woglDbtHmi3W46CegwgYX9zU7FRGYnzRYI3hzphAA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+s6NgrMTxIC+5oQsVr6pw50gPiXcazFAQo8/VTV+hIvpJrN0S
	zEDIEBDLLC35mRTTwoUtYiwz75eKGjBaGjAB0vzSCrIhTBo39R2T3FWl
X-Gm-Gg: AZFdTZf7XWIYLOT2VNuZtlxrsoYh5B5RCcZPcQ3hFOsiIulZ3pEs10mFFMwmhbXa27s
	qubgF2X9uvod5IeC5iwwwHbtCxnVKhMzH6PhucbIerZdqxrZShK031cp7G0onvaMhXm5qcxEyLT
	+qvpvbmmFGi77e5OM2FHFZLEVg8z/4vdqH6oN8HlRBxFh6SXpv7gf+gHhunsWWtDat4pySneOft
	IgJpe2uAGUDLQ3R7ihfV7qQH2H7Y3tU8ytNac7UuqZOvXjP04sizvSJaYUMJuwGCW4YTr4RSoYy
	3bPMUxJb6u67SP/NZWkTY1XFa/FQ1GPr4t0zL9bOec+2lRS97WT8u1UVDignnk8jtMAhHy1IAXS
	Ym33muGImfbU1i01w+lWsOaiPRiERQxr2vJC8R81chEX+Jkh1MnuQzUJRB356WOrB/pe8tr7dO6
	4Kvv0PE9Cgdo1Ki7dR+AJKZCzmmH2vsoJpVu00v7dDsz5tSpcNxo8VpaarUt+yLXy1NgqUbP7JL
	OJSqRRKvaZGdil6qDEPUzOqzgN/IoDWuOfwBUL1wmJm+aX/ke+U0dmnOr0+My2eDIlmpTzyvE4y
	vRJwqhDKsvzlttkBgBcUZN1ZkJCtrkWpw8Hbljv6ivk04O9MbUVEEQnR7zmkMYoXjCfx8tZh21f
	p789RZBWtHU0GVkfTNYV6sgYuqhxQWPG7D8UuKoXWKJoO/YUjcL8UCwhfYrAF6WcjWKcHkSvs6M
	MPAXAIWuKP+XslhjweQgO7bY69Cc55y3SRjGwK5THmXHaeN16NfiGkkQBgQe5L9jpkx3Cp5whVd
	rw=
X-Received: by 2002:a05:6870:c291:b0:50a:e93f:94f5 with SMTP id 586e51a60fabf-51a79891ed4mr29418550fac.52.1798913832172;
        Sat, 02 Jan 2027 10:17:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:52 -0700
Subject: [PATCH v8 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-8-cb3b152491ad@gmail.com>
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

When a transfer is terminated while another virtual channel waits
for its physical channel, the waiter can remain stalled: termination
releases the slot but no completion interrupt follows to dispatch it.
Dispatch waiters after dropping the terminating channel lock. Exclude
the terminated owner, whose queued work has been discarded.

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock, with a
separate bitmap for each pool. While retiring channels, snapshot their
completed owners and the waiters in the released pools under that same
lock. Visit the combined candidates in the original ascending index
order so a higher-index owner with more work cannot repeatedly reclaim
the slot ahead of an existing lower-index waiter. Still service completed
owners when their pool is full, to finish their cookies or queue their
next segments. A completion without waiters takes two virtual channel
locks and no additional device lock to check empty waiter pools.

Use the same dispatcher after IRQ retirement and termination. Select a
waiter under the device lock only while its pool has a free physical
channel. Leave unvisited waiters registered and visit each candidate at
most once per pass. Drop the device lock before taking the candidate's
virtual channel lock. A competing allocator can consume the slot; a
failed claim registers the waiter again, while a successful claim
removes its waiting bit.

Clear waiting bits on cancellation and resource release. Keep waiter
removal and descriptor detachment under one channel-lock hold during
resource release. Otherwise an already-selected dispatcher can restore
the waiting bit between cleanup and detachment, leaving stale membership
after release. Recheck live membership before selecting a snapshot entry
and its pool after taking the channel lock, since a canceled waiter can
have been reassigned. Protect OF endpoint and pool assignment with that
same lock. Skip shared waiter cleanup when no issued descriptor remains,
so termination after a completed transfer does not take the device lock.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 144 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 129 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 1e70b19cbbee..4d976c3bc4b9 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,11 +230,18 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
 };
 
+struct sun4i_dma_released {
+	DECLARE_BITMAP(completed, SUN4I_DMA_NR_MAX_VCHANS);
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
+};
+
 static struct sun4i_dma_dev *to_sun4i_dma_dev(struct dma_device *dev)
 {
 	return container_of(dev, struct sun4i_dma_dev, slave);
@@ -304,11 +311,39 @@ static void sun4i_dma_synchronize(struct dma_chan *chan)
 	vchan_synchronize(&vchan->vc);
 }
 
+static void sun4i_dma_clear_waiter(struct sun4i_dma_dev *priv,
+				   struct sun4i_dma_vchan *vchan)
+{
+	unsigned long flags;
+	int i = vchan - priv->vchans;
+
+	lockdep_assert_held(&vchan->vc.lock);
+	/* Only issued work can be waiting for a physical channel. */
+	if (!vchan_next_desc(&vchan->vc))
+		return;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	__clear_bit(i, priv->waiting[0]);
+	__clear_bit(i, priv->waiting[1]);
+	spin_unlock_irqrestore(&priv->lock, flags);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
+	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *vd;
+	unsigned long flags;
+	LIST_HEAD(head);
 
-	vchan_free_chan_resources(&vchan->vc);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
+	/* A selected dispatcher must not requeue work being released. */
+	sun4i_dma_clear_waiter(priv, vchan);
+	vchan_get_all_descriptors(&vchan->vc, &head);
+	list_for_each_entry(vd, &head, node)
+		dmaengine_desc_clear_reuse(&vd->tx);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	vchan_dma_desc_free_list(&vchan->vc, &head);
 }
 
 static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
@@ -339,6 +374,8 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+		__clear_bit(vchan - priv->vchans,
+			    priv->waiting[!!vchan->is_dedicated]);
 
 		/* The enable read also flushes the pending status write. */
 		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
@@ -348,18 +385,22 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans,
+			  priv->waiting[!!vchan->is_dedicated]);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   struct sun4i_dma_released *released)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
-	unsigned long flags;
+	unsigned long flags, pools = 0;
 	u32 irqs;
-	int bit;
+	int bit, pool;
 
 	spin_lock_irqsave(&priv->lock, flags);
 
@@ -369,11 +410,25 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	bitmap_zero(released->completed, SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_zero(released->waiting[0], SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_zero(released->waiting[1], SUN4I_DMA_NR_MAX_VCHANS);
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		__set_bit(pchan->vchan - priv->vchans, released->completed);
+		pools |= BIT(!!pchan->is_dedicated);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
+	/* Snapshot only pools with newly available capacity; keep waiters live. */
+	for_each_set_bit(pool, &pools, 2)
+		bitmap_copy(released->waiting[pool], priv->waiting[pool],
+			    SUN4I_DMA_NR_MAX_VCHANS);
+
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
@@ -462,6 +517,55 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	return 0;
 }
 
+static void sun4i_dma_dispatch(struct sun4i_dma_dev *priv,
+			       struct sun4i_dma_released *released)
+{
+	struct sun4i_dma_vchan *vchan;
+	DECLARE_BITMAP(candidates, SUN4I_DMA_NR_MAX_VCHANS);
+	unsigned long flags;
+	unsigned int full = 0;
+	int i;
+
+	bitmap_or(candidates, released->waiting[0], released->waiting[1],
+		  SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_or(candidates, candidates, released->completed,
+		  SUN4I_DMA_NR_MAX_VCHANS);
+
+	/* Preserve index ordering between waiting and completed channels. */
+	for_each_set_bit(i, candidates, SUN4I_DMA_NR_MAX_VCHANS) {
+		bool completed = test_bit(i, released->completed);
+		int pool = test_bit(i, released->waiting[1]);
+
+		/* Completed cookies must be retired even when their pool is full. */
+		if (!completed) {
+			int first = pool ? priv->cfg->ndma_nr_max_channels : 0;
+			int max = pool ? priv->cfg->dma_nr_max_channels :
+					 priv->cfg->ndma_nr_max_channels;
+
+			if (full & BIT(pool))
+				continue;
+			spin_lock_irqsave(&priv->lock, flags);
+			if (!test_bit(i, priv->waiting[pool])) {
+				spin_unlock_irqrestore(&priv->lock, flags);
+				continue;
+			}
+			if (find_next_zero_bit(priv->pchans_used, max, first) == max) {
+				full |= BIT(pool);
+				spin_unlock_irqrestore(&priv->lock, flags);
+				continue;
+			}
+			__clear_bit(i, priv->waiting[pool]);
+			spin_unlock_irqrestore(&priv->lock, flags);
+		}
+		vchan = &priv->vchans[i];
+		spin_lock_irqsave(&vchan->vc.lock, flags);
+		/* A cancelled waiter may have been reassigned to the other pool. */
+		if (completed || vchan->is_dedicated == pool)
+			__execute_vchan_pending(priv, vchan);
+		spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	}
+}
+
 static int sanitize_config(struct dma_slave_config *sconfig,
 			   enum dma_transfer_direction direction)
 {
@@ -966,6 +1070,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	struct sun4i_dma_released released;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -983,7 +1088,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       &released);
+		/*
+		 * Termination discards this owner's work, but may free a slot
+		 * needed by another virtual channel in the same pool.
+		 */
+		__clear_bit(vchan - priv->vchans, released.completed);
+	} else {
+		sun4i_dma_clear_waiter(priv, vchan);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -999,6 +1112,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan)
+		sun4i_dma_dispatch(priv, &released);
 
 	return 0;
 }
@@ -1019,6 +1134,7 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	struct sun4i_dma_dev *priv = ofdma->of_dma_data;
 	struct sun4i_dma_vchan *vchan;
 	struct dma_chan *chan;
+	unsigned long flags;
 	u8 is_dedicated = dma_spec->args[0];
 	u8 endpoint = dma_spec->args[1];
 
@@ -1035,10 +1151,12 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	if (!chan)
 		return NULL;
 
-	/* Assign the endpoint to the vchan */
+	/* Serialize reassignment with a dispatcher holding an old snapshot. */
 	vchan = to_sun4i_dma_vchan(chan);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	vchan->is_dedicated = is_dedicated;
 	vchan->endpoint = endpoint;
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return chan;
 }
@@ -1124,7 +1242,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	unsigned long pendirq, end_irqs;
-	int bit, i, allow_mitigation = 1;
+	int bit, allow_mitigation = 1;
 
 	/* Disabled status bits are cleared when their channel is next armed. */
 	pendirq = readl_relaxed(pending) & readl_relaxed(enable);
@@ -1194,14 +1312,10 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		struct sun4i_dma_released released;
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
-			vchan = &priv->vchans[i];
-			spin_lock(&vchan->vc.lock);
-			__execute_vchan_pending(priv, vchan);
-			spin_unlock(&vchan->vc.lock);
-		}
+		release_pchans(priv, end_irqs, &released);
+		sun4i_dma_dispatch(priv, &released);
 	}
 
 	/*

-- 
2.53.0


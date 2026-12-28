Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491695;
	b=3Ueng4M6v6lOsx39AzPpEJQTnd0g+qE6fnK/gF3dZoOEaScIeE9OJeXYd+ksIPqnH/RG
	 FY4wPPHQ6bHfENtxUi5i5Q+UO9om4p6NeHEfAag5/pc4a7Gw5Za9MbTDBD0hQISsso08L
	 1cvu3cqxOB7a3VxeOLYbrpESVG4CRL/FfKn579/tk2rFlE1UhUgzCMDGxi5WT/wy/UjDP
	 JR1/7oehw1jsAUXSk/T/JcngMigM6+Xv+06S54czUZ8NN6Qjhe5EZGsCLYG0rvXMVU197
	 s7ZOYFAX/sf7QlpFx9BAXB/Ln8koyUYyyLw1Z9hnazv08pj59kDP/tnt1s91Eydx9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
	b=o2RreUp9E9UoeaFvMvH/eDfYC+qLsmVBJ39Mb4zwd0xSxA1PX+vcKJPpZGTsWyh/qLjp
	 UYsDjLsL/nN6NU+Rr3fJgQToNTXuy6AqIHGjiGRh9p0xE+Gq7WV1Nl81B9IWo6/OMrt4w
	 4vB2ByZeuhbZVY2OpiDZP+Z1DpukO8namy9HLYUv7zN1FRj2TeYu4k316wIoSOxtdCK9l
	 v/gwa4O/vjRNh/iu+WArWkCm1y+HGRQ7OiyyxuOLfRV06aaOF/eV6AVPq4jA8R0i7zFn/
	 OmBh+SzLWwUl9j6+n18PShol0m+g1zRSdMEmBTXeo93RG6LXiNF6X5hQRV3DhtSPfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntvdmAQd;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFFE606A6BC
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFFE606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntvdmAQd
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6e560e00a86so3308592eaf.1
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491694; x=1799096494; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
        b=ntvdmAQd1t+QCW0xsNd9xioKvUwikl8TC2tYz8oksQwZgQufuaXR6/zijVd1fhzeOC
         wNx24uB770P/zLYCuYfpFuh/pGnB+FhWOrynxxhKQ3VSz9fK3z3I6rVwILbONSCWyOse
         4RrfRFzL1Ia5pK5BrGlqxNwq2WKsRs7ENbZ7WJNe8STg15rpdcCZHnk5iLKMxRShm6Dz
         Y5w8fIXk3w1eErZIUpCe8rROFQ8JvGqhmK63TsSNg0MjeuHdjzj9IYWNJwh2GkIhoPSr
         EbW7SFtxFNL/F9Unq/1k5edaH475GgV7YrgJ8GlkqIrhXGlVxyJJYBXXKg3BbR1AdcHQ
         x+1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491694; x=1799096494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
        b=fbkKxR3bwi9v6moOLAqF2mAXh7/9G+XtFg5MLml+KT7ictG3HxyqIGjlUm3wxOAvrB
         Q9Wq72K5HXo1nHIcgHloRupDry+mNNa4Wo4P9ZRnU77xpoyZ+bqoWw8IkSyfvfBjB3oW
         N95RVggtE6DJO0xmudHtzAUavuZEoKxHY+UYEAfSh28gLmkvleB6CHg/6/kUy4468cgb
         FayNb4Q5mIAREFMK4MQJr49LU6GDc6iY8ug7IqL4NTfJz6z9Sae9X6NfYJd6iwMEZwSV
         RzRpGrFKK1o/JzZfHcfh1irHTXz5StSR/qDr93Si4EX58dbweg3keNMFBcvQSQIfqSi/
         d1jA==
X-Forwarded-Encrypted: i=1; AL+hErGOWbLe9kf3Or7FtrQksojrCwJTcEs/4aX2JG/opkOr5Xv3vyA1g8k+LWWrH7S0gGHLbsmtsHZRNM3ZDw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF/YhtRHxzVGYVjvqgODpjeXkLt3/RLl87xnajX6DNo8QSk14Ng
	nnKl7jM1suIrCp7e6NPg5BvRJ9JKfCRcv0uH5N/TVgmnyjreuRoxpeh2
X-Gm-Gg: AZFdTZeJyFrFo5j4P6C2E9VHzHA8hserrnP8+sDscnKlc9oMM4TACw/oj0vSMykn+i3
	vKBHcgkIgkaOdqdObC6DnvXwuesDAF4FnDsXMTz3Fs7J+K6Lq7y8+usObFBC6YQBMuT6d7oXadP
	SXp4jZpjGAkc4IICajfBvyMyDIsCQUy88h+B4dDQbbP2sWLcTg+5mHzKvxHgVjp29JiU7zCbzKj
	iYkOPcfVdiMtGOCDh9ZGbXjcZfimTyggLHBcV/jZRsOugRX7lMD0D2NPjIOvjXJySXOANISOtH2
	tYIOR4gs8nDzfafuVn0lsgKEGXfdPbPvdHXA6HVNQD9qF4mEym1RiJ6qIJNB9Sd7ny8ER1u3MCh
	UFGuMyG2vK7yz4nG8OqjeScWK+RR+pp1f+fJxjdL0Puqrvegod9//6mUWgei3gWF8ykOAC5BUle
	jGkLenw3TJCVs0zI8XWsxajza6NVvT8dQydqdJsR1qVZWucz281IkmJ8lJ4/n5CpFHYsKCPZt5O
	7xMl8aTYsJ7waNwqbZtnGOiN6cTGRsy4qKd1Yed+QjBwz0t66HESl5AO/pXr1u0UMUoKi/vXGqI
	swtfIx9Ji+1p3KfPQbCUnsnLMhgi66RtIkIhiBSXqwVEMMR6Q6bnpSjWu7qTmajR86LXMS13vKV
	oBvmlPXosyoDRW1S0DfCghspwfEA1EqfjFLpgLZvKiBTqTHglJS5PJxwT+kM2l3ZydZYQavS1bp
	t4UZWuomw2f1zVHmrXzvxYjMfn6aSlOAzhk9nRQdzWp1w+Kr40xVHmALIZn643NzbHq+T/xnKtI
	ovh
X-Received: by 2002:a05:6820:7092:10b0:729:e606:af2a with SMTP id 006d021491bc7-73ac8b11337mr10491195eaf.86.1798491694022;
        Mon, 28 Dec 2026 13:01:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:04 -0700
Subject: [PATCH v6 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-8-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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
Capture waiters when retiring the channel and retry them after dropping
the terminating channel lock. Exclude the terminated owner, whose
queued work has been discarded. Recheck each waiter under its own
virtual channel lock; failed claims queue again.

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock. When the
IRQ handler releases a batch, take the waiters and add the owners of
the completed channels. These owners still need to finish their cookies
or start their next segments. Visit the resulting bitmap in the same
order as the old scan. A single completion with no waiters now takes
just two virtual channel locks.

Take the bitmap under the same lock as allocation so a failed claim
cannot race with the IRQ snapshot. A waiter may have been terminated
or started before retry, so recheck its work under the virtual channel
lock before dispatching.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 59 ++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 79a6a88b4889..20e74fc7c144 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,15 +350,20 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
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
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
+	unsigned long normal_irqs = GENMASK(2 * priv->cfg->ndma_nr_max_channels - 1, 0);
 	unsigned long flags;
 	u32 irqs;
 	int bit;
@@ -369,8 +376,30 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Completions and termination dispatch waiters. Failed retries requeue. */
+	if (retry) {
+		bitmap_zero(retry, SUN4I_DMA_NR_MAX_VCHANS);
+		if (end_irqs & normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[0],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[0],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+		if (end_irqs & ~normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[1],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[1],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+	}
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		if (retry)
+			__set_bit(pchan->vchan - priv->vchans, retry);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
@@ -966,7 +995,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
 	unsigned long flags;
+	int i;
 	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
@@ -983,7 +1014,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       retry);
+		/*
+		 * Termination discards this owner's work, but may free a slot
+		 * needed by another virtual channel in the same pool.
+		 */
+		__clear_bit(vchan - priv->vchans, retry);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -995,6 +1032,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan) {
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
+			struct sun4i_dma_vchan *waiter = &priv->vchans[i];
+
+			spin_lock_irqsave(&waiter->vc.lock, flags);
+			__execute_vchan_pending(priv, waiter);
+			spin_unlock_irqrestore(&waiter->vc.lock, flags);
+		}
+	}
 
 	return 0;
 }
@@ -1190,9 +1236,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
+
+		release_pchans(priv, end_irqs, retry);
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
+		/* A waiter may have been terminated or started in the meantime. */
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
 			__execute_vchan_pending(priv, vchan);

-- 
2.53.0


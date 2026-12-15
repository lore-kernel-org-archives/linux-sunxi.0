Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375361;
	b=syOvJXGWmp6uEugsbJ+qJbimI03vN2U5aaglq0/qI+LUrgaUL4QrNuSpfoZe4AIaggZy
	 yG/de/jJNrxZh2bijQsECjtjmUVrKS5hhrFteLn1CcGvGRQNV8ckax+7Q9Li5V2RkiylC
	 11uk4f0xrZk0bUJf4ORLe6iSig4YEl/zFDuQ3ZUnN85IzTtWxO77s9VGMqxtHM+PKzXBV
	 IEtgw14Dbp9kmuhpiMQ/1FXWMrBB3JfaUxVYhtry3OqD1KNqaow1lIXh+i4NNC8Jqcjk/
	 Lu/eQaQaZBQgroZa2K/N6rQ0MCT/e/SD/Pzeoj5QNhqh01lFJ7L7zvTMnC13T7P453g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
	b=x8dJytagzTTEQ7Ma34gT882auk69DyRYQDRHK45Ba6hW2dhaeWNvLpc2mqTx3N6Faa/9
	 Gbkg2KWWPyh2NcfwvQOxPtoE/mZEOXNxhcTwh/nKOuaDi3BFLYzoUxENQDeh8gYaa8lvq
	 wdoAwZU64YiF0RpCt8HThT+5kn4D6dbnaZWbJRj9c+8kDUSLq/mHytwm2buU7rPBsfhSd
	 WEoIVh2jJPRR0tdhCZyKmWtqlMste5Y/d5AaJXseniOVXdchojY0v8s8Iy4fuqc+iAdDw
	 2qE8yLVGHmaw4bOP0v9xnMU7j9kdAc5eQgq7aC8uCWQkOBR2eYs469VABthpiR26j0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oY7h5j/Y";
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9559560A2600
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9559560A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oY7h5j/Y
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4d7034a99a9so905296b6e.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375359; x=1797980159; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=oY7h5j/YpzjIu4ljylJVsoHZ3EM6qr4CKsZidIjE/vq2xv0VCUPeM7rjATXwGm6PR2
         3IyzT28mW7mtQsRvBkn64VtiCSs6p3nA2JrKSLAAaik0fzY29r3UckbAoBlYspLXD61M
         ri0SzO70YyAg9YkMK+x3O+KwWnneDIIf8p8s/55RF3U/htxCwK/P8dqW/Cst8oGyyZp0
         CFUFt9I3HtI7jPF2GXoVOOrMN/qD3iKp8l1hxhxfVUEgsjj+EVuHAmoIXfF97F3bn9gd
         Ldkh5neRcaqCBAsmxsSCLnCKuaQof5OT1wMdGC4u9fnAniwKOObuxj5yw/w1MLxxyHtH
         P5tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375359; x=1797980159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=tG/+sjUh1QplbZ4E4z5n5LrSbDgdr8uU2CXaTZBXZw2XTtkGmCpItLaaFJQl+RJsPu
         eG01RCRd42Eq6I+gc6ls3nLxqpXd+Dq59Nl/5US25zwpELDV+Fe6IHfXtkQzMhF70y7P
         8kTQi9bpm2Xn//Kq734IilZC9lGvrjB5CPJ5v6mfwDDjVtIlJz+z0TZa9mpbuX2//Vv1
         jGdulWnSLUxa6/mOMeCsd8++83sPaPVYTmmlumw7bCissQcwMPPM5QwyNicqAx34zvmr
         gd4qDEWag5DqC7zleHfPJI8sUXmJpCbadn0iyPqZCE+DH8IxCWAxIrbzxZgX/T/47lN6
         NGog==
X-Forwarded-Encrypted: i=1; AL+hErHKq2z3spSLkGgZIFc3SbRoRuP8KWOvlWR1SqVHztKw/i8xSZ2WROoqe/ZyU+vjaDU8+1+U8hroK41+nQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyaFJtrqpgnTwBs3FLAZbq4FliDEGpoRmPk3YFw6i3E1rFvEb0
	2dYkg6depm+oaJ9csSsOH8wXJDDbaM7C3ESHoD+ll0g+gdnRn/kKiZww
X-Gm-Gg: AZFdTZcb6Nwii9fY9cvlnz/TsAoNuYgjCJQRKg1QhwUmU9maZDoeZLBDmM2E63H93EH
	7L09CUF/UenPb7pbhI3eyjxOXKz9HZxYyUfbq/yVOCVay1wuFmYoqP97uzTeOtiqVZrMx6Jc8+8
	L7IIXKF6ckW4UThsPfv9OFPPqh90Jx+9AQrVDoZV3ghN8Tskt7F3ebIj5eLyK7LM1GiRY0bYLQk
	jMW1yoDgQCw9UTlj2m4LBI+fF8JzaryNsVxq42qYUDLYLsq/arv5NBbaGFHz1GgKOONf4L3D4DL
	Ljq0VZ451jW+J7jTY+vVWxLC4C8PLibi0huvgE/Bi8LeEXdNt1rGe2KSMNbHn4dDj1LKDZJJGBa
	VWdOjTMLFBYFnsJIyZRnUIeA8yKHxYzivKjWVqDWrpwz12Uy1g5IsWhDaaVkDqrC1G5ADsyoUx1
	QLln7XWIVU9R6cTLQSa7PtWbw77DVRhyt2/33kZ9/CkDGGyJZGub3NXgq3ZgZ6c5CZe0j3xSWQu
	8IPY49dyTHlDlORBCYXQzt0GN5UBvdN/2/zcYNgxMYuoEPa2fVTSeit3AVjDtmjFZj15mxLmudu
	CtOmfQnbPDvAoskE2uzRAxCaL6fbFGc6P/egJP3+98lYfe8+kp6CTj5+eQWH5jGcl78AixfP554
	igBFRjFhxk/xwNXAKBfexT/tv1prH1fUQvO9i1I5aCkRUAcmd7SJL1uSMpD7CO3s06jZI7IjSDh
	V4gVD4kgllQIqSAHm7sMH9HCt1qsBctq773glagRLOuscO1Db355d2tcF0VI1j1n8sJ1d7hXylR
	6Ql
X-Received: by 2002:a05:6808:301e:b0:53b:30cf:ba6e with SMTP id 5614622812f47-582422f3265mr340456b6e.1.1797375359634;
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:47 -0700
Subject: [PATCH v4 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-8-e71a5e5a8994@gmail.com>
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
cannot race with the IRQ snapshot. Leave the waiters in place on
termination, which does not dispatch work. Failed retries set their
bits again. Recheck work under the virtual channel lock as before,
so a stale bit after termination or a successful start is harmless.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 0f3fe170749c..0a5b27cd5c7c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed physical channel claims, protected by lock. */
+	DECLARE_BITMAP(waiting, SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,12 +350,15 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans, priv->waiting);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
@@ -369,8 +374,19 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
+	if (retry) {
+		bitmap_copy(retry, priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
+		bitmap_zero(priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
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
 
@@ -983,7 +999,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1188,9 +1205,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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


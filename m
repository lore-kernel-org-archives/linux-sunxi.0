Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665007;
	b=hYvjblm9V09SrmxybIYQSPmcLqDn/lPzDm4kceEEak4Za3YE8P0OcMZlFIMA3mXXh+H4
	 LkPdCAAOwfRHvJQM5RP2O5WZJfVHe+XdoxR744TQa+SM4IJpFR2yU41sI2ueQSQUoKFb9
	 EGyqa+7xhUiXJkosftDQn29u5IN4hjpqqQZdRgMm5iipDpqG4SeNV6lUW97QaSu96B4WH
	 5BSec1DtpfVwlLU9QhZCCU7X9v9VSMfOqJQyNXbRegSXlAi/NjzKLjg31ljvR+biEsT3/
	 49lKwmU6iMM0lKy1r8+veY9A4yG4C5wuij7ownuyWciMmx6E4tC/MdQXniZN1n/fZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
	b=uSv7PP6tQoz8FwUwMxh47v+JHCtQMNxzgEWkwjQxwL3AswQreWTgH8m7/SD/Ed0QuxCC
	 QuF4VhFJWDnt2u3VvFE+uHrSvoUHqFRodojzhSlUFD+ChmXeLvHPDTSOKq2ib64hT3jE3
	 /kXQdWY/ylbZMBipi4/OLO3AiE5Uy1Amx5pyAs81/Og/IHgsT963LTtHGo60b4RWIGSXE
	 rPtZEGpzJDdyAWsg/+646RsGaMGPmS+9GBaVXsD81DXdGfRi3ACzRQ9vGchqaapc7agxi
	 jf6Z69aJ5Znj3XKpKbIBrie35kIrq1y11k4byeojPyyNSCq5C/7HJa/Ky+7GfSGckeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7TO9Gs7;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F0A606A33A
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F0A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7TO9Gs7
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866259bd6eeso1756696a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665006; x=1798269806; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=N7TO9Gs7VXFKpL2id5mO7+IjSFCjmX6WDpflxGb2UVcADEEquT0Rq2qhQTQM60hlRD
         ItA0igeqLEI9zKodVRFc/UJNWZWR4X9fiaYS5xUHPDaACWp9LmIvEebozQUnHeJka12/
         IF21ZGm5LiwmiN+bndlzEPBgstLb4ni1Z1W/ntWtq1Z87AZgzFi7qI/nPX7coQLWHCvj
         Wzb1AipdhcN2qVaNe6xZHHw5CX4VuJqKqQVY6NpzBkM05IBT3gE4Y4S5gH6es44eFHAm
         bFOD3muEduhuE7sAczGBCNVFNyjIUJFLZfxquwKDg2oTnAv7/6ZRn3G444Sspu2BwLn0
         IzPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665006; x=1798269806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=d7rWaKAVRbCJ1nxHPYryYhJj8d4kJ5Xs3ONyzG3tJLY4ngqrJlX1Bkua1MWiKzUTZK
         PyDBbGRNneuYub15BO5Akijt9NbWyusvxGNkKCKo1RhQobSRPz1+ORxnwrW/yWWpGgth
         lDL5Tcf2z7jNzMlvS90epXeaLC4hByXSDyKAa2cH2Mfc24srhZMUgBoa0kwCiayipwew
         Avw7x5FH/BD+cMz6P0+YElZcVbdfpyAcSqrw+WitwFpltVwpEKwrfS2X77YTd8LKqbpB
         E+MefQlHDeWy45AcddVkTxSF8X9Y33eCRuzkw9QnCb57jxYfhN9hxgqqi1dHyA0gbFDV
         aT5A==
X-Forwarded-Encrypted: i=1; AL+hErFcylqyVKk+g1EYZLR/jb4rE76JVY89HDvOmuv84t5oIqu+c7RQRhk9ipoXza3inzC7XlPuwG0feydZqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPCKn4pZxwNWNzSWLfYP/2Pldtm7YARHjkRAihLWQOImS8O6gN
	86uHO2eja+Gfvip8c9XET/UZwk1FH4K+1MNPk4/Ox9KAFP2T7lcTpGDq
X-Gm-Gg: AZFdTZd/+xkHyWlh7GOF3fyhJtzGtzAdBcVTvBsMakpkyXhGi1j8DVAPqb7x6KHyi80
	ilB8Q8OqgBdXY/2OThSlkHLpZ74d2KTkJFndMkEL0fyqqzu5xp+25Bm0vYA2O1Nx+wPE/jy2QcT
	qqNjxTNsW9nsVfBK1b0UIG+elgbd1zfLxkMVdo5bHi9AQaDRxIbGW4Rv3755VuLFQdjaOkuMJXT
	tT4rFQsUibFYlNOSrXPVu9KBIi1BWSC600xksEIddanH6JVCY16a/trskLdiilmwCJ6EvwTI0lL
	cka1VmZBz3rkVLfX/PI4nJieJlPra4D7IWKKlDL/Cbve5I8Jxo2VFPhKiRAXHuWO3TBKhUahtQg
	Gw75fAwDTxgbj6ieeqAcyJ5HZfHsXP5dqH00OEsgJFZUEVz95XTMLQx5K/tv8zvtJcW6SgmQdpX
	CETg0s3K+hJZHnv+cs7c6Ag1H2tgGnWqHbYh2b+eJo/Ifoqg/5tsijNVqBBv/7iRajvhYuvRDa5
	27hQAcp/08R2zMFtaImRDNcrg4BjijoHX/Hefs27JMuFDEM6id5gsEuJ2Qe2QBOwAzB43NGV8r0
	K1oqxoat4i0k8dgPvpIjJ4XuPdpMfAk2bXHFGbvzsAJI/itn9iawABdJhki7cIdc+DqXkLGZ/dm
	naYJgIHVV953dqWx5Bj5dAUgOBJ+FmxS5GTNsZb94x/lYHn7gG3x7qaYFyPiYDpbirvln5fyu0m
	PSb8WJS7gZm25GDP4Dn9s49Dke8MJ+IR9m8bZR6vfRYX3Ao2GdE1lD0YuxgA7sy/vF8W52+aSqq
	0g=
X-Received: by 2002:a05:6830:2b07:b0:864:45fb:119e with SMTP id 46e09a7af769-8664ba7a043mr844300a34.11.1797665006197;
        Fri, 18 Dec 2026 23:23:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:13 -0700
Subject: [PATCH v5 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-8-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
 drivers/dma/sun4i-dma.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 911d6e6fd315..cd88668b517d 100644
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
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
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
 
@@ -983,7 +1012,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1190,9 +1220,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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


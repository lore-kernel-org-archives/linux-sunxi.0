Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730030;
	b=n/IOUX8T/2GVuE5hw+OAfmXGDczNeqvEHT0YcDu0kdYa27z6P/yJ1UiVuViBYOk5DErw
	 ysz9Naa8LAHNPSmPDIavN0Z5Lpj924WT4aFL8WpZ/fYDbM9hlCHB0OczZazj/EDbejade
	 v4oxOovzDofSCj5iLScKTDcP8YftTThwZkjDdKnbnyhRkdK4y1FNs2QnWECVhg1PVs9Ak
	 wIHZUhaSfK3cW+8/erh0efRzI7DINeOkCT5bM/zvOt47EokU/N5+pU/Zqej0dMUpXEWb3
	 PH+S5PWHWGyvzX0mZ2O9imY/Ns0KCxSwNFQiJUBSlKXhjt4q8Cuhes3gfMO14jB9hCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
	b=3bg3MXcMp/DCWR4vQamM8h12X9GbKNmSAMDMATMIT74UkJN1+aVbKkrJLmqxdGnQ1xMH
	 3BdNQNXV9Fj+oN6dBidIX7TPxyx5X1SmbMANTKPd22B2ph4BSyzIOkg/qhELPyCucGF4G
	 zu7a9zdfhVjaa2HnuGcwg//kLiKXOy1vQ2nuVPTvtufqyqf0Z6IbzHOG/c4pKKE/T5lis
	 Uo7T5lrUHyeulszYgnWLZiO4vy/YvHjWJ8HPzUeoMwPQTQp/szLyoqhHSF1BPY++Cyw89
	 5zcj8TYHcUYNq84XtsYEL67/cVm+QU4A60Tdf5PnGUKhN1JP/XubyOB2/89vD2XDvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akw+uM1p;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9E060A2610
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9E060A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akw+uM1p
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866530caba5so322392a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730028; x=1798334828; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=akw+uM1pX3y8MHRbww80sizAIJH308On7gHFd3dbKBSBHMjIAbXoMFkDWmY3Kb2+Gt
         SbsaXnR9JEuxpV2SIYYjpGAzjPWCdFk65lBB0rj1apz2/yvrX7ihwbYn3sgD4gLt4X+d
         VkUBSwGNRif0fwcpG0pHHdU8iEWS8psdWGk9vO75Zuxb2+VR0Zys8W0IC5JsPdCAIyKR
         APv6Nqq6Ktx3VBlVYuBjiKKsWOBqEa0nRkTwIH2QRcqjgFzi50s43AEtrW3AX0qx0H1P
         wt5tzW9N8NScHiFRXNiZz8WBkWoZQ2pm+mllrCa1MKwbcM455RQJrr5CMin89J/brRny
         NIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730028; x=1798334828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=paORf5OyiJT+HGhS0i9kW/0G6XV+F69mQwfLF8o5zjcHyUdrWZkUaYMmMi05Ddp5U5
         FIRVGUYsRo2BguPd+1gJRGwlbSLdcFYsamLHu5rc7Jdj9mYinC+0CRA9iTmmc+sBCsX8
         g3c3gBtHTfNetFJJtyyypoqzF70+IB8phP5lPq+IWF9JZXCDTM7ZU0gPraunGP8LGqNL
         mmxC1+U/orXl2+3pggHXD83rogY/P3rBdNRnFj7Xdu1VOAxL0OXhNnoAyCbaLsSj1T4e
         o8o9r4bKTEY2TIE2mNi2kzjJBq0makPVTPMpHHbeHB/A/Pg3DqzCfqVU5seL4CfvSJU6
         b/4g==
X-Forwarded-Encrypted: i=1; AL+hErHeSN/B4Xm3tzA0rFaz0TaCBCLCPVMMSQmUde/CVn3cFfKU9JDW/qLodNn3SVeQCQxoMkL+4MPyMVnNNw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9GBvK67BWHUFKy+nBypwoIJewpJDBSnuhdzgCfFyb33lkFOOK
	FFeuC+tncmtVZuQH6Spo4LyNU0WyCoQQ3xztCObfHpUX9AjkCesNIhZX
X-Gm-Gg: AZFdTZd34KFB64Eks/YyyFRSSTE2DE8ObT7yCzmYaMy1cEGZk/6eUMcyJ19pdIq4ZGO
	MBuK/7X0zgEF0h8cDSk5OLj5ZvA4ut53rSSbBCYlWMHAx1OsGQH5StuBUabxRSSy7C9V+pMlJil
	bPziyz+qTTSCj2ekHLHoDvuFLu5XSxBFbTBx1ZLgr8Tiqgv8KFLQNchGwGAakmvOZ0h4/TxgTvM
	6+tfqcG5A5szi6oFLnz/TEtaJieZhQCH7bc+pdcI/dHmr8um8RTPHFMywlXaLvLgOudJ0ytc4K/
	aZESHYz866OjrufSnKZ3bf1hYyPwwZESIj7p6G3Vaeku5BRSzHWGYa5+HSPnbeRc+vGr4tyZdke
	dzLreeeeKQSd4kUxGJrvlX3jXvjrBquz7GXEM0fdcRqBp3M3yiwj4AE5XaP6D/lQCOJuWnNTvjr
	GB3pZ7cK97Pv4IsYH7aqf0uH+bVyYZARTGuS8FopMG0B5vuf4dztTD+vpRLvezEC7DAD3k4T+x3
	uFqow5P/43BIBY0N56zDDLYaioElkhTSMhRuPwNFHWLcTQG9zkvuILeV2C/eenJ3bjmN1XJGp5+
	ZC9wn+cjuFFmJJF6V2qtRPQh2aHE08gLARUZf9jFE/+RO8z44lIEpceUtDxR88j1iELcdHY8/An
	Q0PN4vyFQyR1UrGbpq/0LlgKGB5mykzZzKJLesrBZGDi8plSZtNIf09Xnwq6f0ygatCuNwJCjcj
	VdJc8cxPJL0U2/QUOzASoGy4mw00CEPhk8pfMW9Toz4u0DGHTGQfVfUMQQFlJZsY6Cglh+e1RtN
	HUN
X-Received: by 2002:a05:6820:e032:b0:715:10ef:578b with SMTP id 006d021491bc7-72ee0fd6276mr1580863eaf.62.1797730027911;
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:21 -0700
Subject: [PATCH v6 12/16] dmaengine: sun6i: synchronize callbacks before
 releasing channel resources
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-12-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The driver has no device_synchronize callback. dmaengine_terminate_sync()
therefore returns after stopping the channel without waiting for the
virtual-channel tasklet. That tasklet may already have removed completed
descriptors from the shared list and be executing their callbacks. For
example, serial8250_release_dma() frees the RX buffer and unmaps the TX
buffer immediately after terminate_sync(), while those callbacks can
still access them.

Use vchan_dma_synchronize() for device_synchronize. Channel termination
excludes the interrupt handler and allocator before detaching the channel,
so they cannot schedule another completion for that transfer. Also stop
the channel and synchronize when freeing its resources.

Keep terminated cyclic descriptors on desc_terminated until synchronization
finishes. vchan_complete() may retain that descriptor outside vc.lock.
Ordinary active descriptors have not published a callback and can still be
freed by terminate_all(). This avoids accumulating descriptors on each
8250 partial-RX flush, which uses the atomic termination API.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 039b583c5c8e..818f2fb0f260 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1022,12 +1022,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
-		vchan_terminate_vdesc(vd);
+		/* A cyclic callback may still hold this descriptor outside vc.lock. */
+		if (vchan->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			list_add_tail(&vd->node, &head);
 	}
 
 	vchan->cyclic = false;
 	vchan->paused = false;
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
+	list_splice_tail_init(&vchan->vc.desc_allocated, &head);
+	list_splice_tail_init(&vchan->vc.desc_submitted, &head);
+	list_splice_tail_init(&vchan->vc.desc_issued, &head);
+	list_splice_tail_init(&vchan->vc.desc_completed, &head);
 
 	if (pchan) {
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
@@ -1124,14 +1132,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	unsigned long flags;
-
-	spin_lock_irqsave(&sdev->lock, flags);
-	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
 
+	sun6i_dma_terminate_all(chan);
+	vchan_dma_synchronize(chan);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -1507,6 +1511,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0


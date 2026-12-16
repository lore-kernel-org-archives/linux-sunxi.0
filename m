Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379427;
	b=5EN18wMPzc/Ns9L2LRs7ajWodan9sWf4/GVZ+pqVUg80g0gdjGXRW21lIxVnqUKTzSMi
	 dN2sWb44ijULtuvJfjG1aF6i9V+9KFbYrE72PoFHDAeriPuch+u17QFrlKzgKP1tKccay
	 TPxGIi91YZgfE31uCezeDb83u2KBXvvuGnvKPPXcErW9DwrfYUZ7lRFg9QshgLH8l3NND
	 9BrMLc7E4fdeY3jBY7Ej5NFwce/Qm0G6v300MCMfFFRQd0iS07naVuPeH/+hHKbcJmiD6
	 ehKBhBeBayaPI2xPleV3EUAw10DY/+jXEpq4bJ5V6AuEuBb8WFJPWVNhWqspPZ9HS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
	b=AMo7pCEJIMyFBaExHDIkfhXk6lrx8BzEJ+voBvDGUodWa23nOQXpxPgPun9S127GuznP
	 n+sjxu/Ims+yx9WiYe5D17LTutS/IO/vIi1uBJcqgo4GirMePoWoADIno13yrKVnvtGX+
	 erWfulCuNYRqe8stqy/C0OTflJOZj/tgiqZQfTpyo8XPOMpV5jaDSZMM3aJA8RyHDRWMh
	 9TfnC1poQL9dJc6G9De28WZcnIx4ODCtzMUES2vg/fuR0VTwstvtayR7rnO4SOdhn6VqZ
	 Fm6ijR+bqqB1V1cWTCetC4DakBC5yrB/L4O162syCJhL3bvFEWc34qoJWLGWqS3rYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CQHxlOl;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A3760A3812
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A3760A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CQHxlOl
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57ed36fe639so856893b6e.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379426; x=1797984226; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=0CQHxlOlnYoW60K1S5yepV0+TVpHeaAyV2KA2zG/hR+oPsewabxONiEpLkCzVuX3Gv
         dYjMiC6RTvZuINeqIvb7DEV6JdRS6EUJZ1lyY97cigaXTGpT1dcBowdwCld8395m1W6S
         n1ZYyAZq4UIz8ubj1O2zmCyt0YfGc5QFCTCosD1+hVyztAHhHMC5GdMjpjeg6ef4+xbq
         aIbH9vp+Stw0twpx7uXfEjik//qH1YJXQ5jHRu47JsSzA+2YHzNJrEDDOF1secoEU9Yt
         x9TpoGHxhUCKDD+XKGuXTFF/S26mCbPsErCdvCF9WwmqRrqM2TtK30UzkSZZ+eemhYfo
         GJJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379426; x=1797984226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=dU+GpaANYM/zdzUI9mgMku+r/zfnXn5BkogTyPjqbzssDNWKZWq3qHa7371W/Us2a3
         +C5+LlOMy7h9syZzSHF3HWIDLZ6v23+mbGWa06KWbzW354DwJfCAdEHAOh4+YmULi1Yi
         o1M8s3jiwJxzmhgAaFCdjHzb3PzRJ4SwKgD39uLAiJpqyzAOOey5vUUnIVt9jCG6YLg4
         /ceh1uvnfEZ6KlulZcxgsbqXjLKspSJWXTZw/hZBOtfovc1d0ji8AiCep2XGZMRRAtje
         48FDE2UkS0gWhas7AuqvVhdyLqNp02o0lqE0qkjtEllrUxk7DalHpbfHNlgqnO7bant7
         Biaw==
X-Forwarded-Encrypted: i=1; AL+hErENkjghu0ZPxgQsSCjF+zqinEchb5xYWGORp+F/NH1U/geehzFCJdn2KN7//imZKHbdG1uV1AV5eEbT2A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHmopUplgiP9Jr6Z7dKP3kFy0VWxWal+VqzYT8GE8KrpXuTIFda
	B4KtPDnPUMEWp4S8asn0JXMtZjrigrL+SaplMgGlD8rvOFi+KOarKkIM
X-Gm-Gg: AZFdTZetxNAgzUIua2iDXUhITpC+8lbYRDQKadDzLJaaiMH1TFPgeSCktwKeQEAZ4FI
	UFyX89i2J6iTK6WDAzdRvrxYoaJ0fMXegAEnX80ImgKxRSuw9z1aS5pMkS+dhZ7uzT3NFCsV2nx
	XZcqGa1yMQmk+m05kNSyxLpztycqvhw3cBXJ2BCJxS04MsWe+39ySNR/iDGnVVw0A9kMgt3OFPI
	GefPB+7P2fByU3+mK6VLaEGM+2Do9XN2O+PzN5WG1vyYkAIBFbrsSOKS/zu7t85uZZSS1rGgGO2
	SsBbpau29UND5HztQZMdEGDooEfKV30puYFNAi05tZ51VMlRVXkQIcjmnONY2zSKjFRp3qGV7cf
	xxc6srf1WNUSHF+K559PnYc/HInJbnu7EO51Ezln8Mes+wO0/sLTJtu0UhQDy59f43Xf30+lSmb
	u+A5ik088YT08F2xkm5uVZCWbyDj77H4dDptJgRGQr57GjPbZlidDUHsIHn7bVL3MCQeXD6kdE/
	u3FdtI6zaNsPBGtRFGtqvHWXDkwM3NmKWcATn/EhtrwyNI3zrJv5f87DF3DvVxP/2V/OK/q3t9h
	41Yq98IdIWf8zknVYUi+2nx/YwPwp6Ayt3RUT3Z3obC6tvVvgBaoajd8IO8cuRFISM3mB6qaMlD
	w9oX/sQEE1+vuy9UmRgz2bm110m9YLv5jgZ6G/uxUdVB3KQPIvdy9vRVPC9W0giPv2k/uZLDiZJ
	TOq2An9BE/2xTMJngbkBy3B2c1u5IPoBGowxyjvfJ3WI8kMgQE+d2EUJy2lcN04N34gZm4AdR9j
	ek=
X-Received: by 2002:a05:6820:83d1:20b0:71a:ecfc:4434 with SMTP id 006d021491bc7-71f6cc9d1b8mr614936eaf.61.1797379425691;
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:11 -0700
Subject: [PATCH v5 12/16] dmaengine: sun6i: synchronize callbacks before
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-12-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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
index 892db173a061..3d261c544284 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1015,12 +1015,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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
@@ -1117,14 +1125,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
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
 
@@ -1498,6 +1502,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0


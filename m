Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730021;
	b=pt6QtE0GzDMa0Al548rbEW6SsUJySBe86RGWfk2aaboEfJe/PDpIAorsDI0IawQCPZZq
	 twJzX4E8oXsvDQlFvgrCNlI3YJGlfuh3C1j51avhTe7+uRupT4JYlxGFNiTuc5hrdUSeK
	 2wjXdMPPpvrXhK4Sk1WHrPl9HPo0XKuAR6xiHw59l5DH4DQtxc+VteS6noFTftm5Vi2MF
	 bTFDYp9O6b9ec4j0VBtctzUqSrNeSaDGNQ4TRfssSSCE0BwsDiQKWiVkvZYj68nkCwjKQ
	 2CvwPQo10AZEyskgl3uUBgZesxSQ/AyfYDuthr0at92trHgCJsvAGXK22YIDFPOOQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
	b=MsEIfz2RIjS84xaHpceaQ9X1BFU+4qPaUxcETOY1DrH/MtwuMZrjW3AoxKdaRzH/IwaQ
	 r+wL/vycQvyUxuNf3F9lj3urLn6SO5ufoRuryTglFHWBJfX4HiC4Mc42+FWpVtlzvRmsG
	 Tb0pJ1fm4dqValUP76HOSX7sNcPTBWILycRRVNJpsI8+twRwLrzDo2d6qnUjCm7VJEdDM
	 ReIlCcZ8d02j3v3GiWtYmvXeuwNwqiaOwtl9gIBBDOo5kngdHYbGOerBogDaPS2XtiVQY
	 ZZCsIJBli6kvM7hzQeI1wr5m5G2o5y3EZOey957DZu96nSTlD+p4z0LBVZGlJ3ZtIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2kF0A6P;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62451606A689
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62451606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2kF0A6P
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7255d0d41ccso1708741eaf.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730020; x=1798334820; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
        b=b2kF0A6Pcz5liexqcpId9qSw+FF5E90J6/Kvm/H1UqdBFexwtfk6lohZ2OWn0k3D/J
         ReamW1kGP8ZtUZfrgw0bmE7AFJ3ZJtUOtQNNAxuSAU7LcsBXs19EBnRQJ1S5EC6MkHA3
         0EbCXWJ3prdo63wUnRdJBf5PC5PUaQCiJKnCzOTRStEW3l4rnfwqcXZTBlFGUjPiUxnE
         zXz95CxCqgxdIZCg9b4PfQaU1YK7ZpOO/BH26OxMA8Ui89YLNt90O2uKxjo+UnSY+jE4
         RlAvmOzgOMY23WoBQiaw4325m63+MJP6Ox2IhvHnUWmFdIUxPiFp7BM1+CWkK3miBZhm
         poeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730020; x=1798334820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
        b=AJQDfg70dPzflXYZ8N4lO9RmSdqE1OrXoV5DRodHkvadHtuK1x1+cI0JszRNBKDuZU
         Sod1euiLitTyZY1fEWZb3vgeiMpMxEaASVVjVFx6PY+V6pY1AbVk2vtp8EERtq0+sUVS
         33guWCWdgbNPT6cTNCP+6KPs5ktJvMCW7F8HR8DtmjCzDskvdaUHyXl17x+aus1oqhkn
         jRCghopShjgEBpYLA/gk2lpMy6cxrHn5yKNkW0TpxKbhjv/ZMoogC6dTMsY7R7HgQL+p
         G+OTMlSE2duTJKxGs0XkRV425bjTeq25KOo2UaUu6szKIr/Grq1XkBbJSkAZLNhD/otn
         0G1Q==
X-Forwarded-Encrypted: i=1; AL+hErHmy6QV9jmBIyhq/mhy2mLxCCtvQFaDP7fEt0MBuIcvOAd23vtOTEYxKJddFCzYKbfHEAf/EeITCKSqeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH1n7rKN31MoAUmvaevHE+HOu2Cyx1wZXR5Bwf+fvmvurvM4HH+
	s2KYqAe/lfpjE9L4gtOka+62Oy3CpT3CoT46Uc2dNs2GaErM+kg0UGJy
X-Gm-Gg: AZFdTZfo4f+x4Ru4322XRYydjLkFVVVRYN9p9m8F/D0M6T2LIo5/eZGfehMQPoaPDpK
	4lJwTvt/BkhPAxRoY/V8h9AhxVLMlIYiuRIvr3d0VXeK0dRo8I+c8t1xj6vjZIqRShL/+EfPwBo
	X5mL7mlyurW25j2tJV9U2BaY6W0iCYIqrXlehD9wOtkiURaZ0lDk1Kkthqe/is5A7wsNraYbRt4
	oAgOaWb62caAh7V1tRp8CQJVSwP5BgQFesWm72tgSjbOidxbIQavjxqeqDYf+4nx+Sy69teKOz5
	zcMjerz3rJx6j/1CWLxgAVxdoTDXZVa4bUYqZBBcMlrn/d6TCmt1x8z3n/FW6KMAUILF8lV0iJm
	7ScHUuKsi4CJEvfylW75VVZ9hl6HQNshS8rQH+/A46Roqpads2RCfdxZSUh6waHs9zYXUxxKhuJ
	xt6LIK8TkiWMg9l1pipeQ6dQ5Od6d2Z/ywYAR9C61xR9tVyiTDfEN7e5wN7xPIDFOAuVa0npZH5
	ru0vYfKO+k7nmIMgM2ooUMUINcRTJVnBzmxPAxIonTkOAnn2N6YpLYbKYghgythCuaM9v8y4CyF
	MQWJ53r5X1RP/1G9WH7GifwO5KFeXi7OHP2gxz8KoPcQ7shr7hZdNspUxWZVr/CxFN9+dp4bkXS
	unYlT0t1xWo0rVVwy8xUC1IlxETRsxDtUUeLLbKwEQdXdNP8d3WnmOX7GTW1/3TCSYtkgs1KM4Z
	smnigv6/qQU7OJ5cs2zWatwg1Nwlsin2GTPdzRnXyY7CWS71Oh+IQQAIyEdx7mo+h1pi496S5+3
	m59
X-Received: by 2002:a05:6820:a288:20b0:71e:17e:50d6 with SMTP id 006d021491bc7-72ecab2c561mr1400279eaf.88.1797730020076;
        Sat, 19 Dec 2026 17:27:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:14 -0700
Subject: [PATCH v6 05/16] dmaengine: sun6i: serialize physical channel
 ownership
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-5-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The allocator changes vchan->phy and pchan->vchan under sdev->lock, but
termination reads the physical channel before taking either lock. The IRQ
handler also takes an unprotected owner snapshot. Termination can miss a
new assignment or detach an owner while an interrupt is about to complete
its descriptor. A sampled IRQ can also be applied after reassignment.

Protect physical-channel ownership with sdev->lock across allocation,
interrupt handling, pause, termination and residue queries. Read and
acknowledge IRQ status under that lock, and allocate and start each pending
channel in the same critical section. This also serializes updates to the
shared interrupt-enable registers.

Nest vc.lock inside the device lock when accessing descriptor lists or
updating cookies, including cyclic notifications. virt-dma takes vc.lock
independently when preparing, submitting and completing descriptors, so
the device lock does not replace it. Client callbacks run outside both
locks in the virtual-channel tasklet.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 67 ++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 34 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index b7f2fc6c7060..e66ba68cd091 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -217,6 +217,10 @@ struct sun6i_dma_dev {
 	struct clk		*clk;
 	struct clk		*clk_mbus;
 	int			irq;
+	/*
+	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * virt-dma also takes vc.lock independently for its lists and cookies.
+	 */
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
@@ -532,11 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
-	unsigned int pchan_alloc = 0;
 	unsigned int pchan_idx;
 
+	spin_lock_irq(&sdev->lock);
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
-		spin_lock_irq(&vchan->vc.lock);
+		spin_lock(&vchan->vc.lock);
 
 		pchan = vchan->phy;
 
@@ -553,10 +557,9 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 				pchan->vchan = NULL;
 			}
 		}
-		spin_unlock_irq(&vchan->vc.lock);
+		spin_unlock(&vchan->vc.lock);
 	}
 
-	spin_lock_irq(&sdev->lock);
 	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
 		pchan = &sdev->pchans[pchan_idx];
 
@@ -565,31 +568,20 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		vchan = list_first_entry(&sdev->pending,
 					 struct sun6i_vchan, node);
+		spin_lock(&vchan->vc.lock);
 
 		/* Remove from pending channels */
 		list_del_init(&vchan->node);
-		pchan_alloc |= BIT(pchan_idx);
 
 		/* Mark this channel allocated */
 		pchan->vchan = vchan;
 		vchan->phy = pchan;
 		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
 			pchan->idx, &vchan->vc);
+		sun6i_dma_start_desc(vchan);
+		spin_unlock(&vchan->vc.lock);
 	}
 	spin_unlock_irq(&sdev->lock);
-
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		if (!(pchan_alloc & BIT(pchan_idx)))
-			continue;
-
-		pchan = sdev->pchans + pchan_idx;
-		vchan = pchan->vchan;
-		if (vchan) {
-			spin_lock_irq(&vchan->vc.lock);
-			sun6i_dma_start_desc(vchan);
-			spin_unlock_irq(&vchan->vc.lock);
-		}
-	}
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -599,9 +591,11 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
+	spin_lock_irqsave(&sdev->lock, flags);
 	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
@@ -617,14 +611,14 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
+				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
 					vchan_cyclic_callback(&pchan->desc->vd);
 				} else {
-					spin_lock(&vchan->vc.lock);
 					vchan_cookie_complete(&pchan->desc->vd);
 					pchan->done = pchan->desc;
-					spin_unlock(&vchan->vc.lock);
 				}
+				spin_unlock(&vchan->vc.lock);
 			}
 
 			status = status >> DMA_IRQ_CHAN_WIDTH;
@@ -634,6 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			tasklet_schedule(&sdev->task);
 		ret = IRQ_HANDLED;
 	}
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;
 }
@@ -940,19 +935,20 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
+	spin_lock_irqsave(&sdev->lock, flags);
+	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -987,15 +983,14 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 	LIST_HEAD(head);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
-
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 
 	if (pchan && pchan->desc && pchan->desc != pchan->done) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
@@ -1016,7 +1011,8 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		pchan->done = NULL;
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
@@ -1027,19 +1023,21 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
+	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	struct sun6i_dma_lli *lli;
 	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes = 0;
 
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_COMPLETE || !state)
-		return ret;
-
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+		goto out;
+	pchan = vchan->phy;
 
 	vd = vchan_find_desc(&vchan->vc, cookie);
 
@@ -1053,9 +1051,10 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 		bytes = sun6i_get_chan_size(pchan);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	dma_set_residue(state, bytes);
+out:
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;
 }

-- 
2.53.0


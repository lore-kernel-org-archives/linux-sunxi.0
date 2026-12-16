Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379430;
	b=yMxUcbtinWJWWSY2Go85BrV9PPBqrhd4lJDWQ4TjoEeSTrFEaFATb8sZjB4DXyZUcXhK
	 jehj5XV7I9kagQvSOcXvbdKHGaYIf+3R9jAuDouFPVgIhSt4gR/8qb42EHaafd7mFt/ix
	 FkZ5rhtJT+uZRG2jb5kcyyYdDySAqnKWq6v+eyiDj+ozgzt/7RUEqXLDC81hwtLGFlAVs
	 kr5n5u76aQaXMSHZKm6bslYQKMfDqMoMwQs1GvN57JAJIjImJuE5vF8O78PmwEhAp8gsI
	 QzMOt6zDvV8IbPYRa6E/bEb+F4tyrultfHb9FGGSTUHF6Pi7lr+42arPqmLRaajKdmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
	b=mg+Yt7+HIRQoPXger8gybdVd/fTdLKxBT91UJvobpZa/GzVi/KGYUBblo+hhmyPj64Ve
	 QGlZdSDiwEeLdzapsGC8MSpjR7UI6NBREgKuZk7jUpOi99F7P4R06BH33XJHLk+y22fI7
	 teYiJNc86dUyKMluBJWSaaSQCZ+WIok9K4e7W8wdgTPnpc5caAVpub14Ni54ToilqELds
	 xEIZs9ZU2lMiFaQ8Q5cg6t1N8r6ZSL/CycB/AQsbBwi1ae/IMYDD44balTLEqmODqiWeV
	 o65yykpPhJUgedv+Dfxv8MbW8DWoYKNc6noxsd4Alf+4OLai1xGoEviVAf5y7tbrxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTrqofRM;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD1D60A3811
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD1D60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTrqofRM
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8643d4fae53so569525a34.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379429; x=1797984229; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
        b=UTrqofRMXapvUtE40NTBMAhMLM+uSUmZqv+tnAqGbEspmQSzx+InuhJ+BHQ2jE22mj
         30lxiCg7YIqB+9KSMEkL/h0ZV7ruJNZE7+IsOnjztTy8nBNbfnJqMtZB5B20wedoqqxM
         7NLTaYkSZG3lol8GwgcqKE1qq/mkoAUXO+zgaxvUkgHkQpuLD40rMRieAyiIaBJYohNk
         0LgULUEG/VbLfJW4EsncmbrFdy2pTv8o9zuCnf18WxvFJauPkHLSh2EUtf0gSnf/RLWo
         CZYFDyQiNVmfAPyj4yKeZx8cXaxxq73Ldo8PLr0IoDqDR2jJC9oY93l8t6Ti2Ajb6X4Y
         05jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379429; x=1797984229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
        b=X8ZyK6DZirg1b5lSFTEgeY0aX2qYVSt581IFLi13afwEVpbe2J6XUCuAarDZ0uII5M
         NumXoq7gnkPj9FO6GDKldXCdhNjiIoagf6EEMkhzTvWrR0EsCwSyj3nDWhcmGjwYB5DM
         cEDrg5WFIX6gyfIhs7q7Dp9UGr/XFTQC+5BQGD1nSNbBenoJYFmUoYutwyJfpby8yeHQ
         CwpBsRKaYAaer0OsaqxOxebygbBuSRr9uHa5RHxMNldDlcZAbjMBX/ZKWt3U4j8YD4k0
         Tw+p3kL3JADYBNYfLbOBJ7duaPZ3geamnTr29bBtblCh1vWj+hwIZvkReuFbkbVOFkQN
         eFNQ==
X-Forwarded-Encrypted: i=1; AL+hErFdL93AWTrQoVlvkyt21BIplexyWyt4JFimLbkTV7ZYdju7g29DYBw/rCzaYQvUONPn6XCddtRPEIla4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFdA1GX8EREaddtYKIOWaBeYhaPlbxSZXoMYYddV6ZCG3rCqzO
	nS1TVwBkCBJFG1f7TSEf0l4kW7bIQ997xBD+6gAfmkHflsgQBpVNL772
X-Gm-Gg: AZFdTZfz0xG6t9UQK3qhg5TC4a8YfEDQjljzt7Ee3RguxBzwNDPhuw8oYX8fISztDWk
	1MtdTgeYQbUej4p/Y0seoHEu7L3fpqLxEEX/ZsPBzZLpCZVdUhvtIzl/8JtZdQMU5/NO6FkPyXl
	RsfAAGJ9J46dyI13VPCzIpptsaQeWEpHxABjs5OZ8rYx8FhjBfxPFD2SV4xZDL0vdZs3UvQ1Dqb
	nEJ5ujjIV35zzmi5dAGZjzBWjSR3E/znaNNGYVWCO1SVZL/Hm6Inu+SFyl3vK6a0YW5wPkQMke1
	NWTUcqsMuvt8Xu9oNhydt1YvhYlxI/XZ7wckBQbXC14Tr4WiAA9+wojPS+SGvFXz++TfiYIxORo
	dyN0S6u95HCfNWvcQXNTaIckntuUu9Y18TGV/fDJgfdBWuq15uU8tF+QJsZKOwULq5KT/KoCKnM
	t233HqWtW6lBF0v+pflME/hrNthSoOV/RtXfiQOdt2rJSqKsV1UkYrcsbFi7DkU0V8C1IC36tqF
	ME+LkCQRWrJ8bowl1osMFEhSC+15DVyAVFMEYQPN7kNIXlsFjvxtEdRVry856mV3Kk5E+sDI3to
	TlLJB28ceAB/ihsPXl/lwJfLfXgiHU4npsgNeS99aBAqLG5l/YXGEB0+wFCEVjE8GqwGFs2tYc7
	SnPLfqZIEtTt6JodwFnGGwSuxmIB0wvaqRv+HzWk0eyxc37j+cm7BFXJGLrWJ2IfK45W6K93t+2
	fLrvi7CHLud8HqC8RZpqkYY0gl95GAMZmvsSMJuJ28eBSg5ZGRIH+K2pyn5ZpkuBJALsuWtCWra
	YE=
X-Received: by 2002:a05:6830:719b:b0:864:52bf:5824 with SMTP id 46e09a7af769-8661cccd773mr295793a34.30.1797379429008;
        Tue, 15 Dec 2026 16:03:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:13 -0700
Subject: [PATCH v5 14/16] dmaengine: sun6i: bound allocator locking to one
 physical channel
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-14-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and drop the lock between channels.
Skip active transfers. For an idle channel, try the current owner's
next transfer before assigning the channel to the first waiter. Keep
the lock across that decision and descriptor programming.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 94 +++++++++++++++++++++++--------------------------
 1 file changed, 45 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 863dbe93a211..97697f9e613d 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -534,67 +534,60 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
 		tasklet_schedule(&sdev->task);
 }
 
-static void sun6i_dma_tasklet(struct tasklet_struct *t)
+static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
+				    struct sun6i_pchan *pchan)
 {
-	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
-	struct sun6i_vchan *vchan;
-	struct sun6i_pchan *pchan;
-	unsigned int pchan_idx;
+	struct sun6i_vchan *vchan = pchan->vchan;
 
-	spin_lock_irq(&sdev->lock);
-	if (sdev->tasklet_shutdown) {
-		spin_unlock_irq(&sdev->lock);
+	lockdep_assert_held(&sdev->lock);
+
+	if (pchan->desc)
 		return;
-	}
 
-	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
+	/* Give the current owner first chance to start another transfer. */
+	if (vchan) {
 		spin_lock(&vchan->vc.lock);
-
-		pchan = vchan->phy;
-
-		if (pchan && !pchan->desc) {
-			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
-				/*
-				 * No current txd associated with this channel
-				 */
-				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
-					pchan->idx);
-
-				/* The next owner must not inherit a pause request. */
-				if (vchan->paused)
-					writel(DMA_CHAN_PAUSE_RESUME,
-					       pchan->base + DMA_CHAN_PAUSE);
-
-				/* Mark this channel free */
-				vchan->phy = NULL;
-				pchan->vchan = NULL;
-			}
+		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
+			spin_unlock(&vchan->vc.lock);
+			return;
 		}
+
+		if (vchan->paused)
+			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
+		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
+		vchan->phy = NULL;
+		pchan->vchan = NULL;
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		pchan = &sdev->pchans[pchan_idx];
-
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
+	if (list_empty(&sdev->pending))
+		return;
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
+	spin_lock(&vchan->vc.lock);
+	list_del_init(&vchan->node);
+	pchan->vchan = vchan;
+	vchan->phy = pchan;
+	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
+		pchan->idx, &vchan->vc);
+	sun6i_dma_start_desc(vchan);
+	spin_unlock(&vchan->vc.lock);
+}
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i;
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+	for (i = 0; i < sdev->num_pchans; i++) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
+		sun6i_dma_service_pchan(sdev, &sdev->pchans[i]);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -605,6 +598,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -632,6 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -639,9 +634,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
+	if (completed)
+		sun6i_dma_schedule(sdev);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;

-- 
2.53.0


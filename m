Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730031;
	b=RIMLWctFceuznFYQqmIAaoKqmjmdjxhKbRyZ4I82fxir2CrfBYoD1gWNL3bCb/UCBuBk
	 p//luOcB/lJNeQwtWYerHaWnjnNfql+S5lpbo4EtYALSFCvOHNzEybFKfjNfNMojZLflV
	 QLsxgOJ2xG9OVnQPqKwx+IXqLa8jxSA79n4q3n/YX20eglfwp0r3wkx60pnAETiVx2qBp
	 FbxHINwInKL1BlnUg/swx7JIFgjT6jswzcZ4U+FGjpAwxf8r3k1XbsqSQxDZrNao+zllz
	 R0rOpQq4S9pv8rFJ7slJneTdDA0CSEeGtRUSBcrbiLMCwuSfcZiO1JpaB/udYICiNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
	b=ftHS4NYQZUV8tptFtSCvlU1wbymMOyMxk9SJU+HByoHHXe/b1LcgBHX1YNUTuIABfVl5
	 SXTIWYEIDKpdN/aJ/Q1nDk3ntcCVTXaP4i9jIe2y6BLDNz6oS2n28AFC87JBx2aJJqmIg
	 fbxdp/M/L966nH1vFJfAjhyowKIwSZU7+0ywo6R/cWHkNnfMdUf3/vEr9lavAhlnR1JXV
	 9rpxR9QLs87UA2Fj1Prb+Ok9uler9xKkXssU7cqZJY7aDgLMBDcBBaBA3GQVVXqE9VRjI
	 F1B3QoY8Vn505M5LQfI7EVlnxTojODWFR9erABqiujSg9Es5aYToLJKXuQnXuuiKU3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tys/1aSu";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577C2606A6AD
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577C2606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tys/1aSu
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866154e7ca4so1405405a34.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730030; x=1798334830; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=Tys/1aSuomvrpegqdAvmZo4PemsGiqDhuz7oiLQHWw2EDO3gAWFbxqjQxfVh82DLPp
         d50GwUJJbOEdwnLL2dwVs/wNTzQseKwaFSPMkprGFqdeZ8yhUo3wE+rIVKCcz9lxSLNS
         SQ7+C6nnhf04NCu9Z1xEJoGDpWeb0cjLdA1/oz2Teu5V7Dd4X69dvmU4m10LXIiZov+F
         LgWFZT/ChRguQug+eTqW7FMSlIjEui+zJNmIZPkOVwmiJziQVsP36GOC61zan+mlW8LP
         SgSUp5fktbYoGN6aHa3SaQ+5QgNAw1lyGtMJwpNYkV9D4wAFLGJ+U+yNRMkZqGxQz85A
         9jQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730030; x=1798334830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=fMHFttxri2L6G7Ly8oD4T7vMNsTwn6JoMNqtrUKKhpSmxc399aYyDNnDuTjEqrLge2
         zOhSkfOfJbPCEdInP0pp9LfBTc7FxFER2bUqQY9oja3zfMco04i3uW9konqr5be1FTBO
         4dF1fDD5kqun9nLuzLsI+bnBu+G+cPE5RE+AusiyyfNZzO3ltDTZUPEtNVRzFjUeWkpt
         4F/Qrdw81JInGUarGrP5n2xq1S0wpsz4K4CCbh251cGd9GR9MchP2ravLABlUGQkcPPj
         nwzmu/VuRrOKX5m6gIb+uAbfmFI3Xdzi95BZMP+9sxKp/ldtvPASUCPI4ZJMkQNR89sA
         dPsQ==
X-Forwarded-Encrypted: i=1; AL+hErGRhc6BYE+E5dBalHEv83aWTJKVWRDslOlFpj15sx/2ITRkkF817QJUuF9aGG3/gKyJnWdR0TOCpk7e3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0vzN+BR5H+wqcUCfHh20SumtEa2omt+fP39saHaxLno7WaXCe
	bLmb5pVuJBvYdxm0RdvsBXI3aDv/zk5Fa+bhihDpQV+x2sQo2w7SDMF0
X-Gm-Gg: AZFdTZelHffWH91h75wtweAEypwmiaZCfRXtD5LZ1VIcj2tBOHuCPHbgk0dEnaSPqmQ
	Dq/Ul826DfQHRVctckAozxaBhZzX50J0+s8Yd/08GmQ2dNdqJgGXc6CvMbIzo4C+abQVQ5ongdk
	FLqkbh/Heo17cUcbKolj19UADwbHPpJTrJBrzhhAHodRfopuwh3VALysQEf0x4iAxIPEV4N3zEM
	yIS9k7z9jfeS2s0iQOv+K1zfDB5PaCg5qW3C0q+DdHV5LTTr4izr0L+kVBpIJCzWc++F2W7Fj/6
	dZUH/RYBiEQnmkQpTlVcBJkLhgwCEPJ18lFF6k0sHAtQQBE7DLaUqi6vGuvt2KK3brUtUwqnhHU
	/+HFD4VeVTxsoMcgEI67gyv6jjHXDrJJVPcm9frk6kbLqR2/21rnC7E9ULNkDTI9RTkg10PrThp
	Bbu1FHuJ95NOzRjD6GBRDTeRI1I40ZMEcb15zywRCoAoGbXHNsaBVOhpYzpsQkmPq+ug2JU9lQp
	uS/PZRRageB+jJUw3snDrALbciiqgtlyR2YFH5+9fKcADjZh2WL0vnroULxJzEXCcUScLhjI+ML
	5WeBQtVeYtgZOvZ76kLrPY1h1q9SKkJrTw7rsTEdF7UgE7UfpMtPlwAO4sNNHFfNb3f1GgTQk2D
	XuP9pVKsIftf2X3+qrJQ9bCNBP0/O0Nspw/ouMpP1jyXm7fMfRh46NMToEiFEtOJz6Al8ytLhGy
	GBDnO6afmm87KMgEC2sUoF6Xxx/6Vq0ZluNuoD/qB0hTTxTpdqkjsynGKJ05tMI41lRKyZx1mdt
	QN0LcdTuD0YbKBgVxvz3mjOHA==
X-Received: by 2002:a05:6820:810c:b0:727:4770:d33c with SMTP id 006d021491bc7-72edecf704dmr1903087eaf.24.1797730030353;
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:23 -0700
Subject: [PATCH v6 14/16] dmaengine: sun6i: bound allocator locking to one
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-14-46216713522a@gmail.com>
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

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and service at most one per lock
acquisition. Skip active transfers and free channels with no waiters
under the same lock, so a scan with no work takes the lock only once.

For a completed transfer, try the current owner's next descriptor before
assigning the channel to the first waiter. Keep the lock across that
decision and descriptor programming, then drop it so interrupts can run
before servicing another channel.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 103 +++++++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 2f2e80c9f695..19b0a4f5632b 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -540,67 +540,69 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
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
-		return;
-	}
+	lockdep_assert_held(&sdev->lock);
 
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
+	if (list_empty(&sdev->pending))
+		return;
 
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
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
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i = 0;
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+	while (i < sdev->num_pchans) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+		/* Let interrupts run between channel starts. */
+		do {
+			struct sun6i_pchan *pchan = &sdev->pchans[i++];
+
+			if (pchan->desc)
+				continue;
+			if (!pchan->vchan && list_empty(&sdev->pending))
+				continue;
+
+			sun6i_dma_service_pchan(sdev, pchan);
+			break;
+		} while (i < sdev->num_pchans);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -612,6 +614,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -639,6 +642,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -646,9 +650,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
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


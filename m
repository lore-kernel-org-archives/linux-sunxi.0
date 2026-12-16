Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379424;
	b=2wtJNuqwNHFMBPIcVC55QZDLGbMAR+7t+4ppdsHEGPpoeLfrmlxcoMkk4B3xRz7EBrNq
	 jLVnsERbPg4mpyMLQ0MnGQNsg7hPv2UcA4QP4GKZTQN+kwzECgqeM/IC8mS7FybBVBoKk
	 Yl48p0yttudBrgbIfDdFdXvFvzealonoVXk6onujHDAybbw2Q0xSRwKLppa5aikkRKgbn
	 4sp3PSPmoj2J3MDg2eAkWTAKYWcvwKVsFV6XAZxnzULZz5FI3Qj+M4yxqY8P4EYG2e6e5
	 qg3SQ9kPD2qc/FSO1FwJJYQs2PXpUslFTO/cTkMeUgk0oOVz8wqSb15nyi5d23Tuk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
	b=SJNdrRsWIga3KOAdE3PlTEYdlSBHk8rgXXoTI19fTwEcxasqchAC0hHUQ8kXz9LAgPUl
	 ocl+C5Dc5aBoTiIVY9Poxjb8YxX8/X81OwgsEb6u0Jd66F09VCACXtiKhm+taGJU2lcEM
	 Jc3UjiPcUZ/byhCw6cN+sVcBPUitNd8tWPTIjiWF/F32Qq8FCwlGtp33vjdppf+ftS5g7
	 G3q2xdG6hJN9zxTNP8HIQIiFcnLNfSJS4MMvK/uYc35CdQDiWIGo8f8dLomfk0QVzBo6l
	 kiEkxXUqVgn+WBuPbzdqJDYsL0VXJaHVXcAv9sppr7lRDCBoqg85s7YqoYNZCOsbMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKWF9JzW;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B21960A263F
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B21960A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKWF9JzW
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6b1afdf5196so621986eaf.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379423; x=1797984223; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=iKWF9JzWNFF7aP8uPqJ/M5i9gvfZzaZNxjBCPLw+iWMyl3EFCM6aEfx36Lki2FLhPw
         b+CxfHJYtOsv7cSoNAygfNcp7fL3MDU5YzNLR0dH67pos3ko7SdE1azuFbNgubD8wFTv
         RpS3zfFtZ58YFxdskYsOVXc+0TzJ+Hzt0B+8JGUKrODaua/ickekK/sQcRI+3ztIzxm/
         MGOCuyN2uKCIlnZNqOUmL1yZx1noFQRVhYOr65e9n8heq5/7dwodyLECLObRKDS7go58
         +jUitEmY/9CXpzOq1pcFinythu6M4tHLzpe1pJyud+sgvSB9SPB3lBoPUiZOlqlYmd/z
         M3XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379423; x=1797984223;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=PSechvh7gOMPoxy3vjH7MYgpv+2duhnnrPwC5PZYIOZ2yiyAvrrkn/vxfApe97VNJw
         pprT9fxERYGAE1iwbttx/NLs2tijaKbItjHiE6iXWkbgrDREPfjk/+tJp4EjABg9Z8YX
         zXMfU2AS2+QhrDZm2/nsXv7dcqtDAz08JyfpGaqJQkAFWPMQm9G3woSH07B89j58q48U
         GjRzkd4hQzQPXQeO3xNTrA9TRuJTQv6hWJrxdaUSLdbSykYKc3nsjqzZSv4y9mAMQdTh
         NsC9HCmllqdWQ50iAjQs5M1LjnUZUSX9dYurQLPrHIkKBYrPD0KOXtKaCejRoEmmkx+H
         arkQ==
X-Forwarded-Encrypted: i=1; AL+hErFY3Mw/o3T++B6yjICfvGEaQVBMgFvMYWkPElSw6e5rgHvf0rIgW2Bkl5Ingz8g5N0/PIb8ZnQyj4OS9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGsRyZr/bRxvWgiA40sKB6dfmx45naCOc3jvG2G+o+B6scSllAd
	DbuehAEaPjIDRvIm4LD5ovToTob2kqYCIML0QiusIg5p1Th0jJ3g7g28
X-Gm-Gg: AZFdTZdJnrW/vHWOzMbPN/IKVf+7nRwxRQZUqWu7hTRzhbodNoXPbKo5AKhkIs3FJq6
	ABuOb9T2mcY6cXwbU+Lyo5zyBDKLga+RNkqJhb0GZGeDpcEY8JPKGPxgJ43UjAvfPJSOLSDzuR3
	oIBL4k4hSTIRJPK4FkWnWOvV16C+TP9M+OmATfOFeLKA4ATTr+eGr1wZdhjT8Wx31Pl4rPnm0IP
	GrTzCX65admN7/n0PVkP1i32fITEiCYsrsRZd/5ISF6QuTkjqL0xjeWkg6xBUSq8Gvh4+jnoTo0
	hnRAakPo4OAsVur09xINYcedxeLliV6/K2cLAe47waA8oFOJxRzzMXUwNLPGaxc+EnO7wj/DUPo
	iqCgvWSIKxE7Yh4OG4Kn4eNgzw34K8MZQo1FfdWnK1nlo8RvSuXBlFcec0W7NZtlAox6I8O0gvx
	3Zn097b0THVzPE1n4TthBlpjsEc3arazKWXIC+PPz0EZm+ksqgG6r0YANvnheYiQEuUwNd+BuII
	lHCTmqrc2cksCIbIdrzD5YInVIUXRz1CLdaFoG4m9Ri8sc8EsDKGsgHGQ5jztG/UJc/4jNjucFZ
	UgfbrHgcZdGaJWuI8NLfOgiOVZN0dYghgknByN+q9de668fCSFXTf0mz2/XeHlf5H8jyXl/w1rH
	BUm1KHMXZKu4KX/7ggXpS22fDG450ORkofNT5rHW0ycA4jiFMYendNtaxcXYFfAa3XJb75dEaVH
	ua9tqmBq2ND7UwOVOgG6Ps/CH5yXRy4EqSmB24womnMnDLGGBuhvmdan8zvthS/Wsq1yUbmxYMN
	54=
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-71f690b4987mr696069eaf.48.1797379422855;
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:09 -0700
Subject: [PATCH v5 10/16] dmaengine: sun6i: track paused virtual channels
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-10-71b695390a7b@gmail.com>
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

If a transfer completes while its virtual channel is paused, the
allocator can start the next descriptor before the client resumes
the channel. A new issue_pending() can also put a paused channel
back on the pending list. Conversely, resuming an unassigned channel
can leave it waiting indefinitely if no other transfer completes.

Track the pause state under the channel-assignment lock. Keep paused
channels off the pending list and retain their queued descriptors
until resume. If the active descriptor completes, clear the hardware
pause request and release the physical channel for another user.

Read back the pause register before returning so the posted write
has reached the controller when the client inspects the transfer.
This does not confirm that outstanding data transfers have finished.

On resume, requeue an unassigned channel with issued work only once
and schedule the allocator. Clear the pause state on termination.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 9273bd438764..892db173a061 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -552,13 +553,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 		pchan = vchan->phy;
 
 		if (pchan && !pchan->desc) {
-			if (sun6i_dma_start_desc(vchan)) {
+			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
 				 */
 				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
 					pchan->idx);
 
+				/* The next owner must not inherit a pause request. */
+				if (vchan->paused)
+					writel(DMA_CHAN_PAUSE_RESUME,
+					       pchan->base + DMA_CHAN_PAUSE);
+
 				/* Mark this channel free */
 				vchan->phy = NULL;
 				pchan->vchan = NULL;
@@ -949,10 +955,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
+		/* Flush the request before clients inspect the transfer. */
+		readl(pchan->base + DMA_CHAN_PAUSE);
 	} else {
 		list_del_init(&vchan->node);
 	}
@@ -974,11 +983,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 	pchan = vchan->phy;
 
+	vchan->paused = false;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
-	} else if (!list_empty(&vchan->vc.desc_issued)) {
+	} else if (!list_empty(&vchan->vc.desc_issued) && list_empty(&vchan->node)) {
 		list_add_tail(&vchan->node, &sdev->pending);
+		sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);
@@ -1008,6 +1019,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1088,7 +1100,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0


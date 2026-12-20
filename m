Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730026;
	b=KvNhe8m6RFl7n+ydCK/zAgP/wc8f4rruYK9h9aO+hMBBmGTZa8bBB0FLkCBmtWJFvm3L
	 7Z4XfWNYT2gm9OFR3famYsIYbvmjpg/4QYrPdYzX5wNoNDKsfI5EuCQ2h7kjGddquDoM0
	 fTu9dsribfzU5vqTRYac9Lyc0HFkbolWpAOqVO/P7jkcmOJa8uNJU661iQ8O05T6fP0Ib
	 gBhNUbQ+Db7aOgo2k5lWtS+DJqUxSrdH788SL8VaAiYywiVoyYrFZ3bJyJXNz2rVu3Pg8
	 XqfSBd7ag1y2MArBKL33zyrF1LAyAA7cx2kEyWcVdkzZTN4XQY4HPTpDLHmBex5kf+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
	b=iWItCA/9jDQvwGsyffgVUSZ8FMVyESJIzrN9so4ZkmFCSI9rnNCTSNnJgOStXwn+o3hz
	 HtnbCH2rhXx0q/72AkJtqOqXV3VfaG+9pLKGh0pTchw5O6uVlaYCqsivBdSyOQYsVygI+
	 hk2KjaNcv9NX1p/HjDjGvU1ivoymoHWx8g41JPy7alYiB6FQulxYbN0M09YqV1Ua8nOS0
	 rHFkiata8g+yZYpiMxRe4SAbXXCZeFRdKnDYF2phM1wJQGCS6KpVcnXv8MOPNyaaEf0EA
	 cLBXmWTUB8PvqZvQTJapKUPv2VS9YyVNv1m77aD34aLJ/2uSaZhjbKcaZAXqbc9B9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5teN76h;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5420606A69F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5420606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5teN76h
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dfc4c7511so1619559eaf.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730025; x=1798334825; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=h5teN76hqF81tMm5uwBIZ4JiRPyPkWOaFk0nXTfzRy0htLF1cW2fubtuBmNoiEXdrC
         GI2If2ECBDDsoGKnno3WfhNs2XQvJftVNIcLANQiRBWhvO5ZgfSKtTb3t7OhiC6OlXUX
         HPTOaVUOPdjSo1hIeJTH7cs0sWphrEWKGfw3+ISCdWmpyeYq5dTCPvckLG5KOVxX69hb
         Bt/tCgHdwtUGD4X8492N8xloHT4BBo6FUf6IMvB1Lf9I3ram0v8TzjIJ7vLyldpiViRK
         yjxMgMrq0Vi6jYD9ItDJhAxDqlVTzsI6uyVmub39OkVBj03gRiZWEH3Aq1Np/YYN14aI
         2yYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730025; x=1798334825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=0j8ZXwhqBYKLJqilHWlIxxDBUo6tEYBuVeAS+DQ0bTS7d5My4vtQKDa1oxtKkAGVQk
         V8nzO/8kiei+VHi977Z3LcvG6PG3gKrnjcH/tI447Q4u53dXYYWJYOtDZSHcRe2l5M/y
         a6ongb+fK1kyySLnBrjWkfpXKSykCdOVZSWlPsMyCFVsOoLaSf+0ROsxrtPg7TT5x4Vv
         jzptR85nltGZ/t3b22t7DAqStaPHTRPl6n/mabBuWmDhADVM/OeROJe+4gkg7VppvU/C
         8elmVL8rQnntQUzKOmsnogWK94Rjd/eXa/+V1IBWc9Kz0TZyaBR9Gx32PE5ufO9JSR48
         HwOA==
X-Forwarded-Encrypted: i=1; AL+hErE6mBYRDZbc3aGaD482GNN/bv4gj0Hf3p/LVgnxo/f5wgztAbqGdsYYSXPQ9f7Uc994s3yXRM2HzQuuPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFtejtQ07wtLwR2RuYT++OZegLh45Jeo4tRLXggtDAksjrJv7i/
	fQ1yVRGnIE/oFdBAjLep4n7P8qcsC9bn26Jygv8GGF3Fjhy0ImkVLZBw
X-Gm-Gg: AZFdTZeOgSRZAynfb2dmbKRSY5uk+vZ7DTS79/dxKMLeMpTTx/gphlZhSz/Phk9TGjg
	uTq9oMdo2wuiEqW86LFgMUZplJhdJxA3fzDvR1Ey5w3f15/TbAVxppua/2EtgH9T4dECkYmCDTx
	9eB7ZmOklvh1z8Kd6nARGOWZsWEYYtTYrtyqUlU6Rs6TM9aldZMJ+Mj0gvMpcDRQTHEzCFdTvI/
	usMH6xoKjGLemm2viyxhNYfnK/ox3ypXZvnp8yXO/8ETpLoXYUojMQMgDtSvHDhS690YIoqZ1t0
	/72EMGd9PqRftScuvYbhkzcvavbq59vhLkzkGbw34xTClE60VQOTljGYxB3AcRL66TzHPgat+mN
	SBMRf5y1cGunFJex81rYEk5GSeu1esG3mu/OYRxhctC2MNM4puV3hOTvbdY0WL6WNwq1fs9Bphx
	ts5p48s13VAUuF52ZGYbO2qMHcFizBWngI428qiXDH87cPXvfb3DHGbQxIveI/xVs7CfCUQvbEd
	8l6jVExMXKAJajXrVuiZzhzAlPmPCLsCa3as0Q886PxD6o+kqJ8M94rGg5HhqZselYjv5lfYW9m
	k0nT3gVwZy/RdRCvx6fjaxDXIEGDfiiLr4iuHkSDeuhvO3JGnAGfoslo307U1yPdRJbrxurbg1z
	p3X0IiACM0uwN0OOXIm3vBk6D5sRG2QKap43kFkG3sJmJYRs8VaGIl8DefMDvpqdpe7M75df9S5
	LC1onrrru4VYlkvxi3/r5CddzO2ah4bpm0N6jiR4p/6Jk8vyq5oU8MOOwFh3QJYC44JLqYupPqj
	szSj8Q6T21qjh4ZId0WNkC79Q==
X-Received: by 2002:a05:6820:4de1:b0:71a:fec1:da65 with SMTP id 006d021491bc7-72ecb1f32c0mr1532752eaf.46.1797730024721;
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:18 -0700
Subject: [PATCH v6 09/16] dmaengine: sun6i: track paused virtual channels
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-9-46216713522a@gmail.com>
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
index a03ceeaa6f9a..dea496bed807 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -558,13 +559,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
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
@@ -956,10 +962,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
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
@@ -981,11 +990,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1015,6 +1026,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1095,7 +1107,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0


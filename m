Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379420;
	b=EfOpmMl4qHeLhEeNSzWKd5nAA3NKeGgPCFn0iBNTbCtRp/LsYl4vP+khU3EN/SNd/WoC
	 S1TxUtupvSeP3auew/t+0PEvNKTeSPbWgn4sZCvPWlA1gPz+Fg2OodunoNThc0CIc6wiN
	 qC1L0EsMN9Tu6ZwtM3uoLzFa0nn6aArm0VzfDQiiEOSHAxoj/y4L1PkwLMHXtCLNVqYr5
	 1feY/gye4r0wkCfZiEujv5cmXJ+bbsCm5+1GdXcrydQ38u8nm0cqAKBtfxIFgk7SmcVEy
	 WceHNFFppVOFDONkx1OtmqPs6fFp/YNO5wtZKafkEMMWMUhQ5otxlCFt4x/plRqJi1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
	b=JNktYdXnqqmN4xMECeMOVEmhPMwtJm0aQmbOcN1sVyNkHEit39gathDksMLIfbeS45i4
	 kjTGGgd5FX8JJudn4FwmTLYL4whUCQQwLdew8jE5mHf8VlOSQ5YknJ4fXQeKLlnyVD2q2
	 1d6lbEztO1WuTcQLUVhsTMgM8IkawHjrjKVs/l9sLrU3sWpdxGgYEY8sxBZpMod1ClYPn
	 z1jBiI4sQmHmQkvOj+QsSX86dplEHmv5VIOOpGKJ3JItYNF9P445zTv5sdnY/JDQEj2ZI
	 4A0B6MdXXh7NxSudxY5ab3mdmzT3T3YOcN4zlNUI0NRMPtVQobz2IXD7MoMUMq0XYQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZz4x+Te;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D199860A260C
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D199860A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZz4x+Te
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8650c6922d4so602453a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379419; x=1797984219; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=PZz4x+TeWgXoms5It6l5WbWlL22C0nOgJAcEGn8xThI5WAHiudozj8TshQvDRd78/R
         Le8cxSaf182W+seWR0CxnDfTX+Vd9IhPoXISMQMj7cHro5LFv9HsmjhOYCkTQBw6DuJG
         /5DJqi6Sm6GcOkPbvtrU428HF44S2gFslf5dYGGuh0Lm/AEy0zsTVzLv3VNGO6OEfYEn
         C3VQVYypwO4200OSBb9Mtm9VckL+X0x/TTEAns8X9TfaAp1LQ5Abm503Ph0nB+Mng7wn
         8O5QUSOI/ZQukI97ceVXWT+bqL+pdp7Z0QLH0hK+WJ+RiWtf8uhO37mYC9BJ+euFVFcB
         5xlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379419; x=1797984219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=VlhAeMU0JzuWGsZR24FVZiQfIW1Yi25ejQwxJ7OcufkwbMvb2ta13VTvTXu/yotz9a
         wdnzeE53N7audhhBX4hBZwygKdfWqNZmJVVGvRPTt0Oimyp++CVekcSoLmSky/0XlW/V
         UESZUWMXPf2Jlvmwe7wjmirXtRzbBAPCa9R6HviBVvYCfJt0odJc+pNz/mkGeSDVmC58
         oZpobPpn3M/M1OYGdIcD2kYAsZwp4cM+USl47gx0asKsRnw8v2+COk5/gmlssGZLjAPe
         KufthMd7QgDWyQHiUshKvGPZp/qNEhacypSDJbnnsOMbExTqXTIVj9r9zdhoC4F0AnVo
         bRUg==
X-Forwarded-Encrypted: i=1; AL+hErEAXmFUTQNLfHKtLEb+WTkAIW07AerTw6ZoWVtEnhDcXV9WXp6H+K96rJfCuzBeKeEWEEhEvWF7DNDC7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHj5VRWVtqIqrPypN4sJ6Nbm0rwQgsw7Q49GUSxiqh/h6606Cpz
	fmCRT+Dv9GLlLhrP5D5ER8aFQ1nKnhGgbjI6rSbKonYXkfm5kNxSJDta
X-Gm-Gg: AZFdTZfHhOdrGtNtiDxCg4fpMKpDGpfo30bPM+CXoRZ0xPfZkAsfCnSB7mDeJSUpV8a
	nM5Ed8JJLNQjYPAikPj2StZK5SNCIawVnB3j/h/MizIiQXrspXhhcUbv51VA+3c/OjLYyDDRUE9
	GdgD4pRbspBlRNraIS9aLdaP+coF02q9lefgL1sUKJAF+ghIje0jWg7KzUiqaCy4OP0ABebMpqp
	q2KE3mQ/FXtpx9/kuHj02bMWU6NEUZYRHgP6bvuDVOpuEEdPdsyop3KflLqVc5rcjDCX0+lqGwH
	fr6g1LgpoZvUXkJNTxQvrAcmACjsPk7xGJySLLUOabyBDFzd9zp4+itIttnZoosuG1CKu+oay6F
	7DRIxEbE7ttagWliG5l2vkLHiOl/6pP/Js/D4wEseYO5vf/MYuQN9VDGu1bBRnOIe+kWDD16UJY
	YGzDcOMixmXGBSK2RiDIwLTVcw5broUv1wrQfDwBMFIOFYCrD6gzrzJl+scdrtmMuNWrkdyRx1W
	kY1i7YYeu+eR94LTz/EmWyNHeBOIuaUw35MYfvU4oagixmkJVuuAlheDCRlxMtpMwKz5rTNnp7C
	J7rVUO6g8YKQhL+hs3mBUbS04H9Z2PnYsL8FRl60EwiYk2x3OdpXKV13a1GzrtAjzZDxpSKcLO1
	S5P0nbg1PhnX/9sEIZoILKfWHeKPp1XpEo2yynCskMjsByrlenuaq61cYPhL6doK/sC/JZovAg4
	CRjFUsRsvhPzaET9nmtu8zshwK7EmG/bTv3MJr7ScZweTdnUvCfJkwzi0rJgjgKkNwkhXoFeARb
	kBd
X-Received: by 2002:a05:6830:264c:b0:81e:b1d2:95f with SMTP id 46e09a7af769-86619755ad0mr945135a34.28.1797379418578;
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:06 -0700
Subject: [PATCH v5 07/16] dmaengine: sun6i: detach completed descriptors
 before invoking callbacks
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-7-71b695390a7b@gmail.com>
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

Finite completion publishes a descriptor to virt-dma but leaves pchan->desc
pointing to it until the allocator runs. The virtual-channel tasklet may
free that descriptor first. A residue query for another incomplete cookie
can still pass the retired descriptor to sun6i_get_chan_size().

Clear the active descriptor pointer before publishing completion. An
assigned physical channel without a descriptor is ready for the allocator
to start its next transfer or release it. Use that state in place of the
completed-descriptor pointer, so residue queries and termination only
consult descriptors still owned by the physical channel.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 5d39a2c0c2e1..c30e244e50ea 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -492,16 +491,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	if (!pchan)
 		return -EAGAIN;
 
-	if (!desc) {
-		pchan->desc = NULL;
-		pchan->done = NULL;
+	if (!desc)
 		return -EAGAIN;
-	}
 
 	list_del(&desc->node);
 
 	pchan->desc = to_sun6i_desc(&desc->tx);
-	pchan->done = NULL;
 
 	sun6i_dma_dump_lli(vchan, pchan->desc->v_lli, pchan->desc->p_lli);
 
@@ -538,7 +533,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -584,6 +579,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -603,13 +599,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		     i * channels_per_reg + j < sdev->num_pchans; j++) {
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
-			if (vchan && (status & vchan->irq_type)) {
+			desc = pchan->desc;
+			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
-					vchan_cyclic_callback(&pchan->desc->vd);
+					vchan_cyclic_callback(&desc->vd);
 				} else {
-					vchan_cookie_complete(&pchan->desc->vd);
-					pchan->done = pchan->desc;
+					/* Completion transfers ownership to virt-dma. */
+					pchan->desc = NULL;
+					vchan_cookie_complete(&desc->vd);
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -985,7 +983,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1001,7 +999,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533846;
	b=cGPxiE9XQ2u2CHrrt0yiM+fd+AanYWC4sdHmDFuObWguyw8/yT/t7unoov9UBSm3/GwN
	 8TbfqsmSsFI4FCoDK37BXqDLw2d9abPeMAkszQKo0zijB5/fFmfKB2bYpZJsfi3QXv5Af
	 EbARYOmzje0tDIIqFcmt7qucpaPzcoHvvHR0ABxjfpf3mqBnXueEW3Q7CAfAu1FJByCcw
	 LRwDdBzYP50drB5Hc76kWxNl5w83mWkegDXYJVa+spQYQlKxTjIZmcC6fef/duNnyXhKm
	 ysMT1ln/F5h5cj+jf3TW1qN8kutcSjVuwQF656xZQOW33y5446LlhjiyqtutlBbyshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
	b=uGSgFe5QpVX6lCPplr4Q9j5yME9SPYA1vxlLn3jUe0kcxTy5i0G/VzGMhpMudojDjGB/
	 P/2Do6alD+t0Ec55bUIrTqOzaqVz9qRkrYkVyY+4TcWpad4iB+LWUF7XyWrqg/k1RSmlU
	 ZNTTAxJFpPZrYMCKHGt1npkieXxBtodb+ct7u9pRaCHHMqJLMHbfoEAjnk8JwRY8+i5pE
	 gO1Cg09G/6ojWrAYeka3V0pyAEmotDrt5/NbaXBlsKjzPePWCiJ7+IDezoSENN+COOHDq
	 r5SfjDGBuwRA7fhxvR5C2Wv2aHqIn851DxxCYaSWvN9BGDMTZqW1LbBxDFN8sHJfFrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NvY9tb/F";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0539A606A330
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 08:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0539A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvY9tb/F
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f712c0186cso35193155ad.3
        for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 00:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533845; x=1799138645; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
        b=NvY9tb/Fwl3Y71WU991TIv4+d+p0YuYkUQz3NT8RWth8S0eyqylHvFfaR1aLNPUcc7
         L5mD8s+YVwk0jd2Nkm6hTjX02pVRv2vZjwMxLeYDRJC3wR2WmOf6X1XOZ+EiVNou9RnY
         6QW5Hk2+9m23Z1162YU5NwbpURIvggCl+Zd1WxrgWxfV1c5rERbYYJIqrf4d9/Bg1Gy5
         tENn0gHjw8YhKXXtqyKOQxIxvJXKxX1BsoqD/RcDfkhy5IC/X+kWOe5FSC/CcWgKEpK/
         QCuMy3ztUvsdM8FntPuPEnQ4HayuIQQ4vHQhwStzpozNOaOBEss1ajzqKmjYgFikLH1J
         hxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533845; x=1799138645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
        b=wDXcEvH2xJxGEY5v1WUBnwgkOD84DN0oA+Yn9bU+L9lKOwbhJCoYhNebdI+s9AIajr
         0dGzBdwJmu6R8dakjUwVQ5mLg3Xo7NRTQwrzTpyK1utKwmiLGmjAJ2dha1PXCwL0AN3W
         o6S7V4XSiuEV+l9auX63Vyba4PLPK3mGAD6aKFjRes0PoEdfwYaEK6M2ev9Tw3WxccwP
         W2ubt1Gj6Dw+ZwsUKx9+L1lK6HNYRhax1dTC/VAz02DNx7sRIZCEW6dJrs/lmYRbMl6W
         JMhxphHgan9PVOlt768gXYQ2EgiJOqQaA6sNFPwsUpTs9kEDqjbHKPbLKhPEDsyRHptI
         ksmw==
X-Forwarded-Encrypted: i=1; AL+hErG9cH/iG2DcvutrY6ocVHDSEHMlclo9IZbJFFWfqe4gohlxmp1BXwr1T81j3a+alelEYP54+iK8A/dcCg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEp63sCGf6Kysc4WCnemg7q8fzp5Z7sOdOmJgFHhqOumbPNSya9
	WeXEcUSFXS/Jv94/OQ1qeybYtMEk1VEoCOJ7YitarWFPkg4Kx7CXKwg7
X-Gm-Gg: AZFdTZc0y9Wb0Il8KOccsITJDyuRLXvgoZg3yT6BaFT7w2tmhcHDS1NON0XIn5XWnFB
	vm3flfxfev+gFozlUFvJvowJUuHlQgfjtfG5AYP3sSq9Y6mxzQOtXqTi2ZmHZGI6t5Yo6Xacn2Z
	B8FIX2nos+SF+JH3kVhl3AC14iZl39KLfYo5yMWsO31zZnOPweWZRDOHFO56soos4GLT2Xb9zep
	tXpDLSOByuYiPNax5HG0WtdIojDqmYJZEHApYOrow8gLMi6Xl1Ju4OTHw2BEOo0CgyfXal7QCEV
	H7IodTq7TqzYbvfV7TdtTL61Ae+bkR5Qkrtz7Bpy8wt6ftlQ05II07+9Umrw5Yi4VsEvLW9o2vr
	I3ZpLzSMDxzyXTiFXphGBWC/U8gmjN/3C7Tv3lFT+r3SXnUEvDMrBoxYGnXBsqYzpxW79cFqEa/
	x4XhVmkNki6j+iZTiR9oQRZMtHa7+beQzeb9WicfLY6dbsxf3fWg1k8YN7Oah3RRBD76BdvDBOA
	PN3ss6TR8GOH0RRd7sQ9l8j3tYPYlgOkE5HcBXHyCfwYde4gZQVJDgHOOfABcEU528LIEAnDHfl
	0ocdP71HU2k3Ce1ASSKl8ejXw+hF7a8IXVyNAq/pDMs0/8zwjpDtoWAbvX+FgJ551lBN6ww7SPD
	jEy/Ukfw=
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr194693915ad.50.1798533845365;
        Tue, 29 Dec 2026 00:44:05 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.58])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm188446465ad.53.2026.12.29.00.44.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 00:44:04 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dmaengine: sun6i: Fix a race on vchan descriptor that terminate_all() released
Date: Tue, 29 Dec 2026 16:43:59 +0800
Message-ID: <20261229084359.18876-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

sun6i_dma_interrupt() reads pchan->vchan without a lock and then uses
pchan->desc, for cyclic transfers without vc.lock at all and for the
others without checking it again after taking the lock.
sun6i_dma_terminate_all() clears both under vc.lock:

  CPU0 sun6i_dma_interrupt()        CPU1 sun6i_dma_terminate_all()
  vchan = pchan->vchan
                                    spin_lock_irqsave(&vchan->vc.lock)
									vchan->cyclic = false
									pchan->vchan = NULL
                                    pchan->desc = NULL
                                    spin_unlock_irqrestore()
  vchan_cyclic_callback(&pchan->desc->vd)   -> NULL pointer dereference

The root cause is that the time-of-check (pchan->vchan) and time-of-use 
(pchan->desc) are not atomic in sun6i_dma_interrupt(). This patches
fixes this by doing all the checks and uses under vc.lock. The same 
pattern is also observed in sun6i_dma_terminate_all() and 
sun6i_dma_tx_status(), which read vchan->phy before they take vc.lock. 
The patch adopts the same approach to ensure consistency for them.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The 
bug was examined through source-code inspection.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Fixes: 826b15a7a8ed ("dmaengine: sun6i: Split device_control")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/sun6i-dma.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -608,14 +608,17 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			pchan = sdev->pchans + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
-				if (vchan->cyclic) {
+				spin_lock(&vchan->vc.lock);
+				/* terminate_all() may have released it */
+				if (pchan->vchan != vchan || !pchan->desc) {
+					/* nothing to complete */
+				} else if (vchan->cyclic) {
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
@@ -976,7 +979,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -986,6 +989,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 
+	pchan = vchan->phy;
 	if (pchan && pchan->desc && pchan->desc != pchan->done) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
@@ -1017,7 +1021,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	struct sun6i_dma_lli *lli;
 	struct virt_dma_desc *vd;
 	enum dma_status ret;
@@ -1030,6 +1034,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 
+	pchan = vchan->phy;
 	vd = vchan_find_desc(&vchan->vc, cookie);
 
 	if (vd) {

-- 
2.46.0


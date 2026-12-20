Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730030;
	b=r4lQiy2hGRPTyD1XTz9SyctFqG/QhWlzRpAypAuhlMeFdIh6KNtpVYPo78khiA/4m4K1
	 JKCsym/oO9FOWagJSY2++GEF+TZusf8k7sNcKMVnncOjNJosTAzbqZita/1KjAQcaAp/U
	 kQUC3ROF+RxMZuDtQzwZOO5qMxKYtcmY8FzmYt8hnE0kIjNv/HNtOS3OYahsIsjkLiPaD
	 wbDJr5wqVghwENRTzfOsP1+cSuJPZchiou0anILPYiFiJLtHGaqUOiLY40nfdunYI3kzF
	 MNq9ekM1GiHN3oqWm+0GomUnMSByyfVgUglb+vB28mj1CVQAwpr3LSYQw5j1IeIKR+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
	b=12uIGaFGcJEUA1QbNRj/F1wfwZELVTVtX9vQp7azU+purk+Cekd/hfQ7CwraEYaUWZNT
	 e2G3rCix1211BE4Z98Oxo9hx0hiHAhDhLO3wEoQTB1Q8EC/rsgeum8Vxrx/tc+gP3ZIM/
	 mhYMn8LF2e60aPrN/4Qv/PtgSIt/TUrkngPW4cFYC8xSzu4HA2QPjx+8vVCA3xH9a+SvR
	 YW7i6NhBLdkJHHy55dj5fLAr9Nzezh7RMVUbwjsudujr9tebjEUzwNwydYssgBX832U+O
	 jg+xFt8iWqjgWQpo87d1Cx8LLyllZLfs1vrk79VyXmZeAn3fDJneL+4ZAH5p+8d+5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3CcQPGe;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DCD606A6AD
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DCD606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3CcQPGe
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6df5e315bd1so3040121eaf.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730029; x=1798334829; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
        b=a3CcQPGeBX4/2uWafryi3M9iLcJl3ayrLel86bJWreSgEB5QIIXQdBUUJEIt30xDG5
         ljM5MW+PJ1gIOlNRrZLojJKOzXp9/3XUwPeLZJyohp/Id1P/KAPnj/q0p3njA9RNRVUu
         XEqKlABfzw1OgIWIdx/dcR0SW1be+h98ty34Kw8J9zo7CjYnvRTn/KQoXMH3Gjz1m3dl
         lrgRBMDgnFMRO/WOtRd6QH35oni8ScteJILBvD+d3X0UMh+Z4rPietwvQFsIZDF6je8y
         SsIAY+jq9EAt8003WRpqQfSzPGc32GeBNXYTos8f8Kfb2hYtVUK5vM0N2ZbmYLJBihCN
         77LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730029; x=1798334829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
        b=ydizjFDU4i3+6sIRfLnJ5IZvtockub6dht6d5XR3S68QTIAGK/tDRc6awvQE02WFfV
         jrDuL8iSxfrEzLW/YagKt1b7T6EpxAKHxq3exIW8cZFlQ+yzC0e3E+4vIK0U3kiyfyR/
         x76d9KewKx1P41Uf8/tFE9E/tivMgzo+/5lKAGkhWe177RHCW6o380Dt/FUJRqpRkAyM
         bLbxvZOTBZNFyA+UUqHE7r/ROt0CX4JdEY/XS4kROUplfrTqGnUSJnsFS+KQLuL/+vvs
         WsFXep3D39o/DknSMkBpEQCesy5eeefHEdlR5lv7gHPitxT/N2MfI7BApwWctvdV3Qdm
         4uwg==
X-Forwarded-Encrypted: i=1; AL+hErHAttSxCrotOV/dlNuXR9YthwVJlLRGwsLnywSDQXoplgU2K4fgIqRz7+LSDj/84m6r/TGeqAM78Zgnfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9ysUyZe7dB3Gxz/TypqRUWk0Fmn3pzD0vb85NU8/Jp0X6NGVI
	ih10oMP4YG0mMgmQx4GsYISUuimviXwmS2xulEOPNRW6r28Ht2uIgRWu
X-Gm-Gg: AZFdTZcbL2JU8kXLPBu9AjjV6BCotROQiVhi5q8d7Rn7ulYYHZglboWY3eEGwxzHXCT
	WWmHLjxk0Qzh1uVVlqkI6TA5kRmF58wd36PPcBG5Ff3Rrpxh4sreFoh/YyjJ9eKVcC9ijLqSXwh
	xwwNvd/TCw//BOvmjbQSMGpeWGXBM2Qakf1DgsXiURDK+YzP9dY/lM9qCowoiagFSL+vHUy/wj7
	h0N3PWuBqwz/+KNXWLUv2yZKhOFCUjVFk4wDwi7IAeXzWb2tJjt+tHBDeFlpqDORTC8FHgMdb7e
	ryl5FKq/e+GVQru5KGngaflh3xrVRUfWXlxGyJov8OVemTvuB/8GQR0Q7ccPlrwH6S1AM9i+UnE
	g+JztW5Q38UrC5/jDYTrwuOYn+g9lAB0h3gs0mnaEKzvJdFYIFHtwioR0Z3LNms9IsjO6lTQ7v0
	u6mgQcWbBdQTYvgA2f2RIu4QrkDwodxEMz9jTJ2tYYN+ntl8gRq4lLothe2UpXu4o3oOWhs1AYM
	3SWJGC0Lh04nw9Y39Tb9l3M+c/7M1paiQ0S0CHybM5m3kcnOhdGyewpBIQh7GwKFGMzjzF0q7Td
	bUBN7TuDqVU7A5RKOfcNKOKbaldnI9q4aDCtso77aAW0+XoEFUDELF06YYOazdyZfigCIn9tq6u
	54Up8+LDlpft0/EPZ/QgMQhDS5e8isJTeSxw0cZzNwx7/W8r+8LPZQQBSMhYqHvgKAdNMr5TA4s
	YJJTj7h90XA8WhZc6lDTBPcQENbsRIHmJUr+MYYH/k4yU/3U4Jjmjwhy/8BaUN0jIsqDyuSxVK5
	WgC
X-Received: by 2002:a05:6820:a283:10b0:726:ee7:7f33 with SMTP id 006d021491bc7-72ec7f9bee4mr1564222eaf.43.1797730029407;
        Sat, 19 Dec 2026 17:27:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:22 -0700
Subject: [PATCH v6 13/16] dmaengine: sun6i: keep cyclic state with the
 prepared descriptor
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-13-46216713522a@gmail.com>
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

Preparing a cyclic transfer sets vchan->cyclic before the descriptor is
submitted. A finite transfer on that channel can then select package
interrupts and take the cyclic callback path instead of completing its
cookie. Merely preparing an unrelated future transfer must not change
the active transfer or the meaning of queued descriptors.

Store the flag in sun6i_desc and consult the active descriptor when
selecting interrupts, completing a transfer and terminating it. Finite
descriptors retain their zero-initialized flag. This also makes callback
retirement depend on the descriptor whose lifetime is being ended.

The shared state was identified during the H616 cyclic UART RX review.

Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 818f2fb0f260..2f2e80c9f695 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	bool			cyclic;
 };
 
 struct sun6i_pchan {
@@ -207,7 +208,6 @@ struct sun6i_vchan {
 	struct sun6i_pchan	*phy;
 	u8			port;
 	u8			irq_type;
-	bool			cyclic;
 	bool			paused;
 };
 
@@ -515,7 +515,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -633,7 +633,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -933,7 +933,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1023,13 +1023,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		/* A cyclic callback may still hold this descriptor outside vc.lock. */
-		if (vchan->cyclic)
+		if (pchan->desc->cyclic)
 			vchan_terminate_vdesc(vd);
 		else
 			list_add_tail(&vd->node, &head);
 	}
 
-	vchan->cyclic = false;
 	vchan->paused = false;
 	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
 	list_splice_tail_init(&vchan->vc.desc_allocated, &head);

-- 
2.53.0


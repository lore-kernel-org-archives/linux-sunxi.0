Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379429;
	b=0shxc6dOGDEv2v6jTRls1g83S9XGQor0TwbbTBhEV7SbE5xqhp+cTeJ5mpS+Xc2yoJju
	 CGi4PKClYFD3Bp2GjfY7VGL6QbAFV/UeOATpPh5unTWPJAC05+2JbYqUXvSIVhnSKwgmO
	 vxXalC1UhQTsUlc8WItqtMbIq2FtJFx6YEdBg02tUXwP1XpODC7Pd+6BKq6sxRkqoA5I9
	 Yy2A0Wehcg28i9u/Wn1IkBXdn0p2pqZyB6gg4P/CKDWECTxLYtkKAojvcrwqS9X4J3VY8
	 Ca+X1XVstpoGlwjGYbZPAdUvKpEPhUDaYYy3u6Lj4ZdVT0hUy3/tYX9FE9mNhoUU+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
	b=08YSBmtAZXky9LLaWZNhc5VEv2V2t51Z0DVhxClM1EmzTfD8/ibRY3k+jFTn10JoK2xS
	 mlMfVKSDJHBLTOROfgzX8YYgPVWQwP/N4FyFuHlaEilnaVwBPkbUpzaYDQ3LuW42hhrXy
	 uXHqyxgPv9OS/++6g5Zk7ScZBDVsLeplv+25AD5LDFmuphlfog8D7gwK4eO4ZhxjihGcp
	 5NFx5wzK5Fqgt54r6Bwc2TI9Tqhjy8y67KjEQua+GUFEBOcLgcAHPgFtNxVh3SdhQkLW3
	 FFrOJ0zr0ok1iL64xJ0wgvWA6NzjgUGGsbUEcct1DIzlH6m805EAhAJHVGHc6qx3K9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTdZVOpo;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B565560A3822
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B565560A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTdZVOpo
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-865d82bfaecso838169a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379428; x=1797984228; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=OTdZVOpoyAktZOW11TmhWz5X3hBdnok4p1UBlDPFL82yhatVMQ8sMwG9USILbilnWR
         cwF0rGAYPMhNtfKoxd3jMCneeq6C0noker82adekSeumCLUvwQjX0oj4cieFUGBhxNur
         HHgLyQqbEJAPC73Vk4PdpUXCdKcXYm+/v059XtvGi75hYRjA2ff6OCL+zTiqVLDkCmCn
         BL19z4nI38IP1bEPvuW5fynigFNcipjup9xnnxa/we6N07pR31xWHWX06jo7q1A8mEeG
         n2BhSBTtskGvX4a/uf4XfP6hjfOuNzQlP578AfEWXKFYYHQuCeRSNQ/0ivD5u4Dj20C3
         n68g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379428; x=1797984228;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=0upIXMJ4dwJje+DCUpBI/FlFntAmsRDmPcnMbB4IChHKbn7vrtenH9jpYoeBzolikq
         4HELkr1XWnAj9zhdwm7aKbHRhlCXt8I2LCHoMKlAzBwacxAnL61H8oLJFeM/Je4gH0BJ
         aKhuNONDO0ln+soRQWGTZmq+pEfCJdSAwMc0deWgATUgFKeBiWNqaVbfDnZw2ZkbLLdo
         et3pQdujBhrAFs/j5jdJvOvao6OrswOnHQ6AUnvCHB83pVUSP0sWMkPgUgqNlVhgQn6S
         /MLmUk5t4WA8VvOGidY8n87H5zBP+XQFz7k/SQgdr2qF6S2anlBTmljpubdNeO1sYBpH
         sFWg==
X-Forwarded-Encrypted: i=1; AL+hErHhEGn+QeacmOfAxhWfhk/2q14uceD+T7T3k+Ca0mwWpBQLQFzvKNtpOyFqGvQuUYqACq3q93/hJhuzlQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnrWVD+Rz1NDaB6besnvWx9tYvz4LKg3ntDmKQ4iXVWAxhQm1+
	ZzYTyVlddaXD+j5+PazyPClhNvgGNHOQcoYzQxDY2tKscrkNc5Fzu69kRaQ2ZsPE2rk=
X-Gm-Gg: AZFdTZfzAwZ9NfhZXYB7TUD3gnyQKdYLNhdJBgs3oHN5JNADEb64RO0Whqiz4hGnKoM
	HYRxWqjbMnCBd3NfRQmnFopCCEF8FYpcxhzPGkMujesQEJoyyBY2gjH9MxSEQkBtc48PaQXt0uB
	ZqnENACL5trtAV9ZxpudpqefGBuT60MC+NW0jIDfDjAoPUteyMzWLYNCF8KnWlPgKBAiVmPotQL
	nwDdf7v4pkGc+bIsBSo9cUARpZSA7Qcy2vZH3b7Tzqq14TuFTzujrbyBOKXkB4oyHkaWo+16Bkg
	M/M13F7OFOCn0VbbYgCx+kBW/VHhbnU0MwCreJh1hALrcLT4s6khgyrDAe78rqGKtyOMWRSvr9w
	9oQw63rqeEgJF9LPdGGU7zo5fMwtsOHb//RsjnIM0AsdloFxiCjk5emTTZmDn2y5JG3ugrhiyKq
	p0+73JuY9I4QP2ZxnPmc+c+g3UrGVbY1gd0wtvW/uns7IPOfsQKbA0VPSsVLdIDt6pLTqSqr3xi
	FUDqR9ba7+dJOtLr/Vr7IdEH1zK7oFKttKM6OaPrJ6iU2XxwhqPrhro6tA4G23Iq8NCBPfnbWqM
	LMP08GXilmwJDrLu4JJigZGsu6khLeVs0pK+KB+xLKGcv1JSdufmPKFsqwB0fLpOVdArtekaKkK
	n0LvyaLBVUJpes/qEr9Y/lxZfM7yshY1ROYUwrBOJbOvxkNAfkFNqvH7dCS+DxeTX/jUsayo5VT
	is3WaYIanfVHsxP91ezkGRSQfhH2+V324BuUKX+6MJdpQapKsBfEzc0r0WD+y+yy0gIl3huXyEt
	1E=
X-Received: by 2002:a05:6820:616:b0:71b:1715:7cee with SMTP id 006d021491bc7-71fefa873d8mr372842eaf.35.1797379427540;
        Tue, 15 Dec 2026 16:03:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:12 -0700
Subject: [PATCH v5 13/16] dmaengine: sun6i: keep cyclic state with the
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-13-71b695390a7b@gmail.com>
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
index 3d261c544284..863dbe93a211 100644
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
 
@@ -509,7 +509,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -626,7 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -926,7 +926,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1016,13 +1016,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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


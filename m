Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379422;
	b=W5zIL6a4aVUh/xeovjCQvhnCBFdveettXHrmSvsIo+gwQ8G37XUgb3r2HuI1JDFnXJ/n
	 CQPKjLMjnJH5ehAGhAozNvWKuDXdruDWaiv/aOyHNCOFQZLVpCZJosSPLxM63ZZumxsf+
	 tP82iM8UQ5bLHHF9Kr9qjXt3z9kyoGkxtCd/4ilozQNr8465PWnUXwoOBRbWYpAhXvWYP
	 pb12xGn43T6Ff1AbzGhbIby+NT15pDmRtgvCR06LAfzYnbN6Pm4Tbqo3ie/rPsyu95VFd
	 SrvVIXj9MzjlRVV11Lnq5Gn6NcG0PBhM+XWuFntM672hXDCFv9hpYbedHPmD/Ottm+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
	b=bRqpVAJe2SqSpanOiApuoCXYW4dgBshGmL5NvbcLfmUDslvgc/0kAE0tokMdvGJwWVsO
	 6WCFzlKzfN85f0WEiMFbOaMWdokxTnUhxdymL+ytr6a5VF4f2SF4FmrGu7E/LSMUpeeZF
	 Ybn2O7WZZMqUKVYOzJNspvuI7dErk+Pp9uHJg4jrSolN/mmbMXSUbnl1/3l5pLg3oVGHB
	 sVFpN/1fc2W2vIwINZo0ILVWY63GHXvQ+kUJgN7Eg9/Dhc6SoFnAcMPbN7rg9q/KliezX
	 LcMtYrjLwqMhVCuPKtE6WzJNysuoTyLd/YQka63gb5Af4Ce4BtIaKIqYsrHBr+gS+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO60ADZT;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6061E606A6A1
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6061E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO60ADZT
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8451a619da7so762601a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379421; x=1797984221; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=bO60ADZTxo2zKNkI+Am21ePbXBXwb7hHdRSn5HQj61Qm5Oc7rJ6wrA8Bn1bCQ8KcK0
         QG2dAfkBjGoedGU7UWMIwq8QarKSKuuqaPdlRXVnO906eosClIojI5EgxXyQM1pXmWgL
         dbvnD0mG0i/J68htu8ZPgyTdbiLkF2QupoAvfuDTKQbbYR9CAQTFWz9Pw5Y58H9tfIAf
         Ii6VLth5H//UuFDhVNQTS+Aoo9Uq9s3ip8I6xxB2yffr8iETNbo5nWO5Ar/V0SAeamJz
         zsfefpND/UYKxwzP1iq/o7gCqtFVQIgjDEuQgUBHzOD3tUNe3Pq7HNQtSiS5aAs4Bh1s
         BoDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379421; x=1797984221;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=FZEHUoesU4af7KN77zxMJr0TGc89EA7wh0izKDUZ3apfMLuJzH+HgEKqZajYZnPyLt
         fBO5HUYsfa4T42R+6Iwnktj+/xmigxHemHYlniJlZKkmhi03Bxr+Pycicgltq8roCshu
         FxVJlm96sn5cBWFMktrATBEwea4l5afAjlaqZ0WL/DOZ628VkP+O+1ed671naRymFmnG
         rg/uQKXPtLzQCKBX1GzZVCrOX9nX9/O4KR4xnSnZKeylHS/SF/l9mAUo4VIhjqZGg6Rl
         yUU7PuiZLzREKn4+lafWLWiFvvscvd4nqZt+VZ31qs+2ttsoZDi7JS9XG0HljOVenlgH
         1WRQ==
X-Forwarded-Encrypted: i=1; AL+hErFC62cMqqQGN5bOqSdsMnz/KcdlXQSBEyDCyp5M0PoUGfcl+daDaqk9E0S2VlQI+gr59hvXKcnTKw6e5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGy2Qf45/56L5ABYcG/4coWMG6ZmDhGLaC16Dw0XxXDimJlryQT
	AOMo2w38L3KUK+L7zWrBxK+wuVtZIpy6xq8qBVcHzT8JxDSE7Hf5IeDx
X-Gm-Gg: AZFdTZeKJeFy2miUXF4aAbPafU6NeMcgRVE2qWTT1y2W/9P09cZa6zBNxWuSwH9ySMi
	zppoRHIJdbKUlHmAAc28pF2NHBIhqBzKgJ909O7aNFJ0oGAjxgCXfroco0Cg+PtU8QZivk4sEUz
	KtBZDQFv98rPJRPCAcnCifbsthsGzKjasRajDfdkfgnac3ZDJPUH2lNuF3cy7t+raz/G7i5KoLf
	bGMp4SR40XIHGUkeuW/PWrtQedP46DrHoNhACw2Em7Wr4Q9bwqf1Xm8Ok8ikAXA+5666pgMxBKt
	He2Hps470HzIxAkdjoteJAsxTLny/LZA3Nj58KBwpk6b9yYAuHC1RB8FbTptrNrwJDHnZ79bEUU
	8yThgZBNai3D+VTy9X4bD/0UPK+FnOBR4o0FhkUX+qTqDXVkpbDfeV5V2A3O60h71G3zpgX+gve
	k0IRrM/hKU4dkBP6T8YU4dukLzl1sAJGY7KngcouwgVaCbcT6/6WMLLTCnym4UJ3FyGxkTzSQss
	Vx8v2G6RBlC2j+dn+XX6jxegm5Rp8WDnG5XnVWKCZ4OqY2KgxyRM9G3HRstktwIkfCtMhEuOt3+
	kkdAjONPcjOg25yPaDmLuOByBw0U9+4Z6hCz8bEQFH3RnZBkdsJ7yO3A/8jz2LJcEgKKhk1fg36
	EL77QJBxuC160TgP+/d7j1eTbm5VEFIWl5czrkIJ4D+gvZfPZbs19zJBoetfcUUcxJR8NDmCSn4
	mPSxJf5dAtbEjmiSMKZLuqYN5uhT08uJ7+YENMLL3SIibo4b9fLhbArmgE+Ia1+oh4q6p4duwhX
	o+ckfoExieaWmV9rilHyB98
X-Received: by 2002:a05:6830:3d8f:b0:864:9b84:7a88 with SMTP id 46e09a7af769-8661ccc19ccmr293008a34.21.1797379421267;
        Tue, 15 Dec 2026 16:03:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:08 -0700
Subject: [PATCH v5 09/16] dmaengine: sun6i: retire interrupt state before
 reusing physical channels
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-9-71b695390a7b@gmail.com>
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

Termination stops a physical channel and drops its owner without masking
or clearing its interrupt state. A completion latched by the old transfer
can therefore be delivered to a descriptor installed after reassignment.

Mask and acknowledge the stopped channel's interrupts before releasing
its ownership, and clear pending status before starting a new descriptor.
Keep these register updates under the same device lock used to sample and
acknowledge interrupts in the handler.

If termination frees a physical channel and another virtual channel is
waiting, schedule the allocator under the same lock. The waiter can then
start even if no further interrupt occurs.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 18a256972a67..9273bd438764 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -503,6 +503,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -987,6 +992,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1008,9 +1014,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
 		writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
 
+		irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
+		irq_shift = (pchan->idx % sdev->cfg->num_channels_per_reg) *
+			    DMA_IRQ_CHAN_WIDTH;
+		irq_mask = (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) << irq_shift;
+		sun6i_write_irq_en(sdev, irq_reg,
+				   sun6i_read_irq_en(sdev, irq_reg) & ~irq_mask);
+		sun6i_write_irq_stat(sdev, irq_reg, irq_mask);
+
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
+
+		if (!list_empty(&sdev->pending))
+			sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0


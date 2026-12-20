Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730025;
	b=g/NtE/8qSDhf0N++HIrcY27QAUskGU6KpvoCc4GbMU3CPqkGYwTzS+cuig0Ac3uEfzsH
	 1RauWSMcQoWjOSzHacxh7JUeZiLyezxkWmLMJ6yix+gqrfFOpYLtr3offANeUtHqdukNO
	 nph/pJHPgLpWxAOBsJsrT3ha6tQ2Wl0+GY8JXP1jaG996UD0YmMuVw7VOlfxGMs3w+nQc
	 0tEOMeNnDwLJRtuWFsC5MJgJ/J1K1JmxuRf31UI6Jw5vuysRmxL9N6Hjl3M1Hh+lAobi+
	 kTzk+dQfB0UhpOXS8DoSqiHuJp21pTvBbtYvLvoiTW7CBallgxOma/PquPtihDE5hrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
	b=iLNhC3frrjMSkR9Q4leHHNSFTg67ROPrjFJA+oTWHpcSqaytwzxnjwIbivgtKd9MJOjl
	 X6KGJTGo5ywv4q54DqVRYIyn0dkLYOp+dk7uUollv2SHzFbw4dzLHsQwsmF2oOIoWKp1W
	 8XK7Vup4MEgSXmXbQx/KwOoxTHjyPUDOYvEpwbakU3UCdyDQx70PSxFSY0wDHIefQBKcT
	 i/ZnEDfvnsxjzovGyneLm/F9mNDHXux9s7q4uAueM2NiikGJJYjmSmKdtsai74Ml7fVHI
	 uTqASKcZ/5mrpDYITBgnUMJ3sfIsBNSp6ka74zm62daZBo2x7+cqlM6nW1r31UwwNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr7MQpl1;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFC2606A6AE
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFC2606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr7MQpl1
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-486f013db83so1189822fac.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730023; x=1798334823; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=Vr7MQpl19rXwHDrbB+MTZ4AwrDpkllURQgVVQJldvF904vfclxV7t4FfydR5faxAPG
         sXWOZc9h2GqqxjxatRCzdb17llTLhIiTVRoZIOM79CUlzqL3Z5vfFJSnQ0bWi3YteM64
         vrb7AOdGoI9nbCFAbwCBLzVNhgsKWUsYyHQBgd5Lx2X4Xo1cPz01jMzGs7rfFM1/pBNE
         KLB5N8W6cO944P8PKJpIWHlo8KvVunrLF4wAAFfph0GelRTFogfIoYTndN/0ZCQUleFb
         ZxKstnwfEffiWOg1S3gmVYcvJ2RlSRtfbFa1yziFB0k9qsihp+G3XyBCmIVWDcvwHWxP
         6/mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730023; x=1798334823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=YVQaa2/leF9MjyH9wCShbBZuUhasgl14ly7U9/XlAW2f3hDu3mN1TwljhyCnp0YLBI
         Ry/BDOQ5JmACVEFeXyyFeSRsu8HZETh3DXZoMl9eJ5PUPePeWAyAYcDaTLbKuPkl56LL
         GKEJZ+XTbhJy18q9iuvehdglgvkuP356+86ZcLPOCLYPVPB8EDJfoefR9NB+Hmt4iXgY
         5GqhKtYmJWEAZLHPyRorEI5Pgz/6IPS90RKBf1x6tG5qA8DCrP7WdsZYrLFIwhKY40mt
         DsM/QBxDO9kFN+wxqC+q16WVH37ovl+MIgqOaZQcPOt6H9E3WkGHueLcERNzvZOdzsOO
         KuhQ==
X-Forwarded-Encrypted: i=1; AL+hErHUI4N9Mnhkus38b7aiKllLIa7GkKcmxu8BPGCD+AzX2obiDu42tei46uUblYoJdB61dRnhaBoG0AkYBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPS+59d5eAnR7VMEU+Uv5DGo7K/koJmXZgGaNrH6ZXM4xYzPQu
	S6whJ4JsGPfJUYFOSeaJM80Xgznhqc+E6esjKqsYuNxugXycaWQqy4Aq
X-Gm-Gg: AZFdTZcQPExKCkS0dia9Fu8aW88bHIZi4kFkbvBHE8naQ3tVtwoeBHwVuuJBpbCSQWd
	rhTnV+Fi1esClZdXYjCnI+VTT5dWIrijTQhBfIV6FKigYY51i30sk4cuRQbfltnmuXGfRc7enkT
	uxaCF+P696+3p9EIrFYKZkR+rNMq99XlFbj3zdnlHBtJntHZHErB0nGV8U6nHVAjkfC6KuyA6jP
	SLQz9T1+mZIwcF3bWlrX7EiALEDh7O5LXWfWo4OQju7tnxUspX4s20MvNyeu+qLa2zzqVSO+pjs
	wTv24mcJLQ7Pa1y6u+IWeQeLwY6t2T1xxyMGB0am0CFpuWwUYlvQsZwg3vrdUCBsB9yc7hEgYlz
	wV2upi7WZEMOCevqaCrtNOCuQnC0qdIfmOG0BtgUmFkUXTleStTAImDvKGDAj0Xe1Ltcfck/q5h
	KoCqbbXxsTw+ihbqqA6ZEePPPsSp/GXY4Vhoz855Gb4gZfjFez65shZbqNuLbW8Rj0UWgixbHhf
	fMG9doB4++mdK8Q9ibq2iW9GkAyHl+KnqDs150fr9aQHD6S6PmjQXxdbdhAG2IeaWopPIhYXI2Z
	tpPjqu+KkxWlJnwhKrGiKLFiwB15xiRTvrjeMUrPeKjRsksjcXb38jfTI4GmF7LqB7DsvKufBc8
	bLBoGy7J2EZ5tydexngBQG5lhsliJVhM33+wfYG/qhE8TAev35fggixG0/L5M3S95AOaktf1B6D
	XpduuUhMbYPESck7jIgbcRaMkmMqdLY3ndCm78s5yE1+uzYY3Mt5xa5/DdjFWCZo9ja6A5Ab6St
	6b5
X-Received: by 2002:a05:6820:c83:b0:723:4736:abf0 with SMTP id 006d021491bc7-72edff56b70mr1711042eaf.43.1797730023523;
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:17 -0700
Subject: [PATCH v6 08/16] dmaengine: sun6i: retire interrupt state before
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-8-46216713522a@gmail.com>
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
index bb867ddc7175..a03ceeaa6f9a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -509,6 +509,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -994,6 +999,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1015,9 +1021,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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


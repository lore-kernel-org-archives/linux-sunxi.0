Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733567;
	b=BdenSAxhwg7ZbLkpFUAwvCKcQEN6PRHr8QAJkAh1ECOTfGlNuLxNztFWccFB5zqtG254
	 WZy8ZHPuH8KNRx3bNtc3+y7FwDVI4eWiRIbOzpecgLruFO7mVfq+BjIsbBvy3E3sfP+2p
	 qdNyquscW7v5VYDWGVjyWg/fmlC1D5/Gx6oQjHm2lozk0nKSNVMAjzme/kKpl11d015Pf
	 IL1mI3nJplSC9qGh6sq7X/3M81pnHXaJrFunklEgSLn2MharyGiwZ7P38N3WM9ygr9CX4
	 OcEYPzgAbD2ODGgUKsiWAhj+05tJelBTIHt7BycAshsbrofBsf2aVSZefmS+CphVcLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
	b=F29/NzEWGWy91hSr4pMQMAVrUJ7rCUcw7seSjrE2FCj3CKoB2Ts4RuEUF7JiyD9iEAf7
	 Thw0YgJ5V3IbT9Qp8b2nNqYD3Zh8+J/+74m+0TalrOi6UTQLs1oraeTfl1VPery3PRlSx
	 jKGRAwkie390MvAP75NiYvT5dRftb6erUd+XIN1+T/666xYMpiUuwde7zVyM9kbBgNtoo
	 nJSS8QpVZrcND1vb+j+5thRFU4lAmJvZ0dBtMLKsFUSF/Chs3tn4EwlQphvE4i8TR3xyU
	 /1O8ePs25rtpduYpaUXSAG2iNBhDXe3vvv+VBt3k9FDSqvkQzhEWmLqE2ovgsy92MhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MivHsu7m;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D40606A6BD
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D40606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MivHsu7m
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864d8135184so4769447a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733565; x=1799338365; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=MivHsu7mjiWLZx+mW2zZ+eFvDRwwnrYgCu/0AJBZxYMVQpNymBcxAvUclyKdg6E6qE
         JgBW4xYF6dYiwcE4L8L8g9wNNdLmbnkXOae4ooobLKhntmXuuwWikNsJQlJi0sGH+vWu
         cEwUNoktIRHYwDnib2bxjEOqfUJIa4qaw8FcctCh8nzg3/lwzqXPdEFoHfWr92szIlds
         pLLss0Ws+5nsyUvraOju+GzdvpnN0jhSvkTH0fdafPVrRxv3uEQyTBB1cROOuP4JMEZH
         9IlLJrsSzcADbTshP6cfU9SH8f3S2wNxoAjJ7F+swFaXA1Jyx2Fw5YNvj7C9JkEXGsVN
         vO2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733565; x=1799338365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=tripiNiubro25aPnm1nswZQpJZDm6eJ65IETeul2J5F3mdagHWupREq0Qy5hbjozlZ
         K4k3CnxknT3G0LOJWNryElwzvfT+62h8E1MJ4UushJ4e9dfjqhBEJ38PbhCBg7EUjUiO
         rTnZvkhtqd8fovJnvrquRjra/3b6TsybO3JUa3PxRWumwz7L3DOsPlofvTbWGXD4csbm
         8vxp3Vhv+++rzAwMHcuqr47sNCgVXse5eHVHg32/oyLnq5Z/WA9rSipVYfGqK7RJtSm9
         xUYpYkyX1+47txt3PG62sNAbqgCdet6ptg3Y4GU0ODo5xnJ6PzDr1UGHANpi4U9v409T
         RUmw==
X-Forwarded-Encrypted: i=1; AL+hErHDUtXPiaZ0JxC6u6pBV4NeBf9exEPHqA87jV/tPhsxADmM4meNpW6cerHGjV/8RF3WvLa5PxLa/LeWjg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEY/IZVTJDdcCV++CEGjBARnWUAf5F+9DxyY5n1GThLQFZmwF7I
	+t6r8w7eJ3cHYEXWhYuoVihuZNsrxriSS+FlYRcFwT9gwU+B0zzw3MFe
X-Gm-Gg: AZFdTZcj0iCDpfoGWwjh1xcOkeWXWYBC1DI8wAVsPdM+4ydb9Nip97DJDeHTdudWw7p
	DIqKVGjLOMzCBLYG/n1gZpb9D6jMHUJiPTnTKjzphqOJtQMZBGmOFo/5sWAhyogUCfy6j5b3usa
	o+flOdTBoxzZBLKewipNGx34DMfLBFeROgP4Id1HUBQGldOZIhwNTCgAYiYo491jldQczpaCV2/
	qELUOpaElJxNzsghcmD/uVe6wGTJbnwgg84mqvR/4yqcqj+OguXOScGWXOkRiT0nA/4aSqj4rAb
	lL2/d5/VsZKxCEu2HoXHjwntbCsuVwDxBZowQMZ3tvWXqUH9VlqGmxPDOb2IwrPJwvYeXhlMq3u
	jxFTYBImXksTSohJMZqdtP9Ho4vrYtrTj0wwmIeMyUcgUFtxZj7wTv+FMpqIZINCQokZD2Q9+Yh
	CAj+3PL1N8W8UsRdvhVajSGTc839omUUJnn4kLFmgkHu6Jma/tCo1G+2/IW+XQSKVRzdet+XOdl
	jIs71AVCJY+bgHWgB4ls+5kNzY9kxBnCuPB+f5GaQ95iDGX5rFWU519ORti3i9bW7ITDz1oXpWO
	07yhTq+vGV0JSY9B+ThirMhGqOFnD8yhdOJrIgBZmTNWsOF3w1We3/jj1UHlFUqFQssFNa/3C+i
	Djws8vss+QiksbTu4KdxyQbu3dVFFOKnjIrVHE4PvcvYpuHbsq2Wm2Q1ZnmG8XylE9fcOcvguvL
	4sGy26ey2XP8rV7i0p7ONukRvLQbG45f0MVGyI0ojLpfKkbplPrZU03F9oLC4iYAjFlgRp9/1s1
	sSz
X-Received: by 2002:a05:6830:2695:b0:868:7443:f83b with SMTP id 46e09a7af769-8687443fde1mr6809876a34.8.1798733564992;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:35 -0700
Subject: [PATCH v7 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-6-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Detach the active cyclic descriptor from the issued list and retain it
with vchan_terminate_vdesc() until callbacks drain. Then use
vchan_terminate_engine_owned_descriptors() to cancel any pending cyclic
callback and collect other engine-owned descriptors for immediate
reclamation, so repeated non-cyclic aborts do not accumulate them.
Leave prepared descriptors with the client. A non-cyclic callback
already running owns its descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..5c79645f4fc4 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	if (retained) {
+		list_del(&retained->node);
+		vchan_terminate_vdesc(retained);
+	}
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1301,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491693;
	b=Jxcdt56AGbrV0jrzYo5TMH1GnHEXTUGyBQUv16pLX4Z+lPiZInGZSNFBrHLiNcDr0ezL
	 dKzM2xvTjkwpfSp3Ek4/GWL1Ym3ejRdBpN3oMLBgIckHdDZyjw+I/xFlvARRuhn72+YXE
	 WlIr+gRhZiBhtsUZ4kQE8oSKx3HykS6TCHvEFNJ7MXGbtE/Of9aur1ABX9DdFYpUaxGhE
	 m0ggWJx3TLkCCX6OO9YsInbNrR+3JZ32h0zKWBXIgg3IUdj6m5zNe8BS+2bBcW9wozePg
	 xlpjPXBnLKzRnl6650HE/AiAfigrK6Xhhrb0Mkp4lnEn7mD3oNVm/+3RmmXHmB2ZWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=ixTK7jfCkQBNa4tX28t6mGJkXi5uDNGZzhFZBBXclyVLhH7qOIdcY0xvG+NIvUF9GU69
	 AI7eOO2bcj5a/z/Fj48p+1ghwwRa8hJYjg6+TLoczBy+znF4bacNQyPbNjtuJ0ou93a3t
	 6r4g6IHRgAD5DRzq32RD5qDcp0fCA9HiomzZztElgMXheh0XFnI3zI8ST6NoC8GlMQUcH
	 xoTKf6/ie2tEjjA8hUo9Cmft3QJ5Xlgp0oHeMSapelrCbXqkI7gZerBc1ytqHNeVOnQ4y
	 WruxAtHBPmL86Yo+eaxzx+vidBbxWTvKdubr2k8KsPy/3vzDVHCAmK4mqW3J3yod+QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjyOo6mk;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F409606A6A8
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F409606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjyOo6mk
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-721201be263so2644356eaf.3
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491692; x=1799096492; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=QjyOo6mk3d/j1GVNl86jO1GcuwI+pj/mZJ45rxURfrIdBcCTAztYoTJhvKIDdETr+I
         fSjvnWQs//44OutPLY3BK3TbpSlPy9Y5zPUPnSXKN37YDxCgIf5x5fRi5i43/0bnOpJj
         ApizeasTduttnMO6x5xlHwha03TMAHVsD2RcSLTPUBmT3C4s7C9kQ7QpWbdR3hHWVmHc
         Cw83DoCxEs/bRfuyCOt9c0LA+oxLcLmZLeoJiFOe+I7HZOIoqQwrIAUBgEzRFxeRDhiu
         xS4RLgx6rJBavRmOUXJ5lTba3lXYcdS2CFimCMn6tG964F1E3IcCE7vIk1bPDp9DCCP0
         3SKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491692; x=1799096492;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=MM3waJFDQ6zSCSDJtJ9Tu7ZtRaw6dYNwPSf92zLfGmtIVFmglNXfPoE/qzcMsZGUhv
         AHVrzFLp66LV6RksLMBfSlWcnM+oegBTVMi3754PJFI1kHdG6WsR1fJgmz4w9jLo7ISg
         VCxAxKqMy4asddrRqNHdTSk4cPN7TFuHQ07tEfXoPXwOnMrIt22vd8xEo/ugkXAP6SVj
         X+esfJ2PlnmNBgvqpAyOLRudbFX1kDvETmKK+jG9/tkleMiz7zVXc4bndm3zdwi4VFbd
         bF9zVue7nVrjBRokR7AyG8NkEbX564J8e9uSMwdHEULJlxax+eV1bcQ9+1uKVQ/EZvGT
         ZN1w==
X-Forwarded-Encrypted: i=1; AL+hErGpCZvd1RNRUY5jFlMOj6iALLGmAZi1FR5kolugtfsF3Ewfjk4Yi/37mv85fSvxFa4qWHbciXuruZz1Hg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNTHAF/sHPEwBgti46B8rr/7YZGq9i2j3z+f+SSPO2ymfKTPKj
	rZ0Uag6fWF9qC+qdhZaE9EsnQgiReFH6sgKRpnbNz4RbQ0k6FQRy//v5
X-Gm-Gg: AZFdTZfG5U3OWLE7l6f09jFhKNdnaJdxrBBMDpdPtJr7oj2d17k9EWQD0clAYRNv99P
	J3cAvhcZYhhleebOaheRKE7bC/kb6h2YXnek2YVfBN2G0Ba7WUfYDE21x/4hbALdRSiKKGfsSrN
	MbNurUtOGQbgU+ZjFOwPnYBTGgj+Jkzp9svEQHHZGJlFHnXTFdfvykTP+OjK+7rBPA77UuylgC6
	52w5h7kVyAB0w1P9QbzgdfQL8t/k+4BH5amOaqhS82/i+yN0iFKtAUE5QflRhbcFudOoKP630fA
	R2KLrMn/BFkvSztjmhj0z1ydkgmNkF2XvrBpMB4WKW93L6SNbTHybnoaLK3KcSyRXKGM7OJkQOK
	vi01rBAZxfdqNSzN5EXUbhIsxs80m/KWh//HHh+0Y+WmXQ4VjdJN/ibi2DIlHFJenLNA58w+pui
	yb8QkTuzjF+0E+loq/37M+HbCu4uaJVzBM3egub86uQaL21dTAIW27BU/+S5M2QRHQ+UkF2LZ9P
	L7sn85bsP0Gjhcg6F75ZLhQwpa64SuXB4Xq9zg0sAFDCm4tVTcwWyko4ZkxOPgQolCjgmKR+EDg
	Orcls0ou2WrpKqm+wdTP0wwqJf5qK88vjWLNfJFy54XZb9M40+m6S2PxpSjptyMAMOJBR+maZJs
	H+pjNu+Xr0WBPsYEqQ/7lX042mM+enTRfwLoXg6VuVOHBpqKRtJvztoLjurcdx3eb0IpIioJOfM
	C4gsHs3ik20jUqE7vwmZdIZFrtwdBEBtFSsNt7xj2W/24lEIvI39sBqjuxSxUFP8XFOYqk2TmvJ
	tQ3
X-Received: by 2002:a05:6820:c708:b0:730:f716:e8c4 with SMTP id 006d021491bc7-73ac7bac866mr10480316eaf.86.1798491692094;
        Mon, 28 Dec 2026 13:01:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:02 -0700
Subject: [PATCH v6 6/8] dmaengine: sun4i: retain cyclic descriptors until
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-6-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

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
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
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
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


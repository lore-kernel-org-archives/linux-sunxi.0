Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491692;
	b=GEhD4YG4+WaQI8bbbEhsp6l2SzzozVAwJTiwUw8w8qcMVN30gBD107Q2YoGMiU9xFVcu
	 AbTjW782e1sVamFTl1dHJBnHIOIw1eWUxa2kNDeNsSqnFta7MG9dbobpqSOJgIvUrr7tK
	 tV8dEMS9fosfu3Ck9ou/187fPHZ5AKpF6pB3kADvhGyp5m5ZVKS7gJRdIQxtkwfw3VOg8
	 XSfTxMjw/2Hhsx1EgTfaENhI0fs0bOrvzstcsTDh69kOdOdW3egiLdVpRbRqYfjyEPS2M
	 1zFVqMN9pDBS1PxrPdGFTmaF51fHGc1FIQC3nhMfTg9oBorWQICpuvMgICyV59kM+Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=3ZU81L7aNvxaTP/GLjJ2GAhP10CGr9gxfM3G9wZQ1SyQM9+MH9BiFRampOMM+1qL8HwQ
	 RQ5iLRWN4KXUhhIf+fJYQ9IrP/XBoaXrDGkeeMm4yfQEl3jjyzN5fLKcEiT+ky0PMhIen
	 oqblBD9LQUgpSs++xH4T87dQKmf2JRB9/pca2XPkor8JkDCsxCQoS/OK3sixRPdAFxAyj
	 +Uwov6sfFUPGVGtp/9rzb6KKOEnGMG45zwmj5fJTLR5YolG0PJesa2+uhbMKfMdEiMysS
	 HwS7DzwGW+lLAUszavODavSNHiZHiSGc7HtPNsnncQdMlfZPgVpaQNc+LGRCm/FCdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ctc3p7KL;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC4606A6A5
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEC4606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ctc3p7KL
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8665b74fb4fso3455954a34.3
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491691; x=1799096491; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=Ctc3p7KL6XYAeL1TIzw+wtsM0h0gFGsMnwahZdBWAOEA16Ai48I3/Cnb2hKzPD7wOK
         lYtgv+kvLZlw2dIAbKI4HCwmX+atjeHc0ohvj+Tp0/of5V6UEPfPrhauCYSTz3y66xEZ
         sSYfwEsieRQHcV5nOtu9n6Wi8DAM5DjkrP63DT4J1RHy+ftidXRQM8jsLeGV3mRRzMug
         iv5xTEgVzh0x9oGff/aAnHmS8Cps9lKwST/85rRDdgVgVzEV6MFsjvNLx8PsWw2rqHSA
         Y00ldsxXv8bGHAkci3vQIixEvHO3LNIY1Zn7QBwrofU+T8XZdlgC+d88ZmbAMPHR2EXc
         FsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491691; x=1799096491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=eia29M3a6dXohMVgTt2q7dRViT1a1+1UIDgCVnWc3xfQxBY/MOjwZHvcXxE/+4hXlZ
         46mkKjKtDrTD+vEvXDL5kSWGc/apZQu76bihz5/En4ZPgdY5rXwimI8lwN4N9VFQZuxf
         vXmOzFuaYKdk1zs5EVSesScNS0gf9s7o6A+ILKpzzGQJGe3qnwS+6k7OKvkgq7AXkJiJ
         SVQjo/hvUqS+9MUv+hE54w2Od6O9+Jm2AXm9+pCTPZiV43vDcUVjLMiBsD4cgMo3TtUp
         /3qB8jZp7vX2szCbTagYdzB5hPbRlSb8A6zFI0fydorjH1bpjiOCEPhPlDCnlMiuc8UY
         ve3A==
X-Forwarded-Encrypted: i=1; AL+hErE009kr7L9Mseb5ytZPqcx91rzgc6cHwK6DE6KasywU1lvnSNZ22ooCtw1A8k1W5/aRkdvyDUWwMp0Oww==@lists.linux.dev
X-Gm-Message-State: AB4q+uGp4BGx5xkz9Nphjleu4U5mf7u98xk2thbrcPOkMk4WQOqd3zIU
	ipJ8Xq6eSpnE/VLKfwjGRz78Paapcic7DCbJMVEUr/Eq3t4kFeC5VgQA
X-Gm-Gg: AZFdTZea2F1dQ7/xGBFGhX/HVDwpTcjt8oxss62nzt3xuwgSwJ0gaDvdCSbSe9Ys5LS
	76R5inNnQzmqdikgkwEGP+6T6SDhFs2tsu1zXTVqAx5tHpFw/O5qr1qfPeC0LbTNObGJiV3rPdJ
	Sevn7jGfnTPQadweay+754lUtXySyWkPQqxWeSj1m0dkfzs+2xndvSsvHBY+PbwnhrNona/bX50
	WDlyefFdAtpFmnHGCOr0zTkjQaAeaKyxQ5MtQw7AObDQniZ7EAz8ePa3fBfVMKw1SkRIfUj8lNk
	F1BITnYbE05+y/lWA7cSAomCU2NDkl10g3xUeZSYKGPzkCraC5bmeWputPYtfWkpcCU5gG1n9DL
	g5oZUJTcWHAz7RVe3/N0KPWb3NrwmZDLGgZ3aa9JPeZ6rR8BoEB4zkG9uNhs/VPOVphT9PXCWqB
	Mt+yNa94UGOgEKTupUqpH9Mt78HXX33DDrpNuTlQewRIx/nbgjqUsfGoUxF0trpA6jEppnyKVGb
	VcXFNXt3IXx78CHCfQ4Q76XgqeuDrO8StjEY5fdfCkxheyD1C7LKyB6bLAsmNeHJS65cj1LFpTx
	r0HvONnY0wdUF4naolrHYPEykQGSKH/5TZvMOLrk1n+g2wUaZ8amnect4VR5/wBX/65/FeIjA16
	YFOZlkhX+Q2x37jlko0JEhMRXg3dTayAkc0GBtidtdWJwGm15EZ84uqSDZqrLJJBrEsghAAQdUt
	rGP1TlXiXj+l4/6TINBpS6M4QzrybpGm8bK6IeBmGn8LsJJAX6VKBIJTSnhOVcKPKR0DBt4XRda
	0bt
X-Received: by 2002:a05:6820:1513:b0:73c:4ac4:7ef4 with SMTP id 006d021491bc7-73c4ac4807amr16735189eaf.14.1798491691226;
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:01 -0700
Subject: [PATCH v6 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-5-1d58e487b30a@gmail.com>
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

An interrupt racing with termination can access a detached transfer.
The half-transfer path reads the contract without locking, and the
end-transfer path looks it up before taking the virtual channel lock.
Termination also samples the physical channel before taking that lock
and drops it between collecting descriptors and stopping the channel.

Hold the virtual channel lock while stopping the physical channel and
detaching the transfer. Take the same lock for both interrupt sources
and check that the virtual channel still owns the physical channel
and has work in progress before accessing the contract.

For cyclic audio transfers that pair two periods, the IRQ handler now
takes the lock twice per pair instead of once. A half-transfer callback
can therefore be delayed by a concurrent PCM position query. Caching
the cyclic residue avoids the list walk, but the query still reads the
hardware byte count under the lock. Taking the lock prevents
termination from detaching the transfer between the ownership check
and callback publication.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 390d9943434c..d811feb5dd39 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -973,13 +973,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	LIST_HEAD(head);
 	unsigned long flags;
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
-	vchan_get_all_descriptors(&vchan->vc, &head);
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	pchan = vchan->pchan;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -994,10 +993,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 		release_pchan(priv, pchan);
 	}
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 	/* Clear these so the vchan is usable again */
 	vchan->processing = NULL;
 	vchan->pchan = NULL;
+	vchan->contract = NULL;
+
+	vchan_get_all_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
@@ -1138,6 +1139,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
+
+		spin_lock(&vchan->vc.lock);
+		if (vchan->pchan != pchan || !vchan->processing) {
+			spin_unlock(&vchan->vc.lock);
+			continue;
+		}
 		contract = vchan->contract;
 
 		/*
@@ -1145,8 +1152,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		 * interrupt (odd bit)
 		 */
 		if (bit & 1) {
-			spin_lock(&vchan->vc.lock);
-
 			/*
 			 * Move the promise into the completed list now that
 			 * we're done with it
@@ -1180,8 +1185,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				disableirqs |= BIT(bit);
 				release_pchan(priv, pchan);
 			}
-
-			spin_unlock(&vchan->vc.lock);
 		} else {
 			/* Half done interrupt */
 			if (contract->is_cyclic)
@@ -1189,6 +1192,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 			else
 				disableirqs |= BIT(bit);
 		}
+		spin_unlock(&vchan->vc.lock);
 	}
 
 	/* Disable the IRQs for events we handled */

-- 
2.53.0


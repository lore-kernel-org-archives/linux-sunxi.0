Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665004;
	b=zv6i6FsGqXFqXCd8tTsrKeo2W6BKxySpEUf0owXP8WtnddQmJ9bcc625JHYfpCZrfwxp
	 WY1GxNwr0LOEQC2zTgBmYT7anYL3NW46X/FRTFPaJFwr1LK3CBulQ4Z2RM7qelBlGISoi
	 jzMflQiDZe7bnAIieYmLurbgm3/fXNPY4zNI8PXaGZQK3To6BIozqYR/gQpj8zHJKP3hG
	 eo/AtPp8qU8tmZBpaF1NHyPWT9b3AuWfHBauKU2xzvDGhs8vy01s/wz/hTEwuSoOFi5oE
	 Io+Lh2paJzq3Gz/OnVHnzytVJsSaohj1HqBFvyq337qS5p9p/bGcmGYVTayFoZRdWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=FoSkz52lFHFcrXGBNCKAO1UpGNIlMhR3m4z/f2zfa8yBEfE3R8Tq17rJ+joYXaTc7ZkO
	 i+AiO0NzXKb9v+KFIvFsd2BptfTUS6DK50EgF9bp5cXrudS4bDNj+5C3n3cOVDrZ3BDrN
	 5vVfjLaP7pV1llAiHbTORC04g+rbdOz2aqrwZlFbqb6dYXckzTeXJNBS6BI+sOtSmjNcE
	 B6zVi81OXwKRILlTQN0C0Xh/8a1lA1tFPa0MVsiSBOKBkFVuv+uWXm6UDaTS64EX3dMjH
	 OzmB7Xqg/mZ5vPyhjTliulzxZpWuIvlmqW9hJM6fn6SpsYJnO5+seH8dS+pTXtHgQqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1swniq6;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7070606A337
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7070606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1swniq6
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-865799869e1so1689544a34.3
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665002; x=1798269802; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=X1swniq62VTLnuf5MQABPnsZsdSRXjjJrjLltkaCOnBmeDVjTAV/WDpZ1QJpm6/NZj
         QYa3WDQRgSS9CeNSd4Awd2/uQkmXvuNm5Zx06ySVMcBMTIaXrICBn9ZeYWXyy5SH2660
         ZXjM+/JsXzj6ZT7g4A0v//1NXgWPuhfA2Fz9DEk0taJZUubolTdKu7b83W4nk6zh7HEw
         uwKOOTgUY6oQ0daReLA3dA3CDdMoTSVNWhQQ9wv6Ls+Ms++CwBObK7B5lvLxWj3dEOy9
         J9BJNvc/YgZTSWHCxIeT5Munyfdp08hxcIOC4++m+RMgi8cEeuNmbTj0Gm4LmlHq245f
         sXJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665002; x=1798269802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=ha1mx5OGbRl2fJCrbGc7aGW+HunPb2KmFKv+4Zfw/yBt7+/Vg3KnyX6y7i9VXvF9tH
         TQkqcuP56ded+4PqTG/bbl76rpU+X+XZ0+4CjoWr3p007JtTjYFTdU7JJ5UtItjqghHl
         FuYKxtbPidC2EEi8AVnksLDsaNnPHdcJs8dP3s1VNfgFVBJjWECpMn+RX1rqVEPuAUab
         z56qLrAWnm5zYNZnLILGExityC0+hHo9y9X5gxerxHSAoPuwa6awqWGv2UO85E9wzUNj
         sLih4txFNs65WUMj67WsVVRCr7RnHhfZ9V10wO9w8mePH4rQYFUavVnQpidDZz+gkvWb
         lBug==
X-Forwarded-Encrypted: i=1; AL+hErE+88O7pPQPUr4cGocY1NHvuTJ6uaET9caA1TgS6nCaFhLPA2xA2PXcZpm6DlrcgmSUvH7yBFmncFf8LQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgyQuXkf8ulgSSHb9A2x6EXdyxMQQp6IKH7qzZSrIYGWYCq5yH
	9XEzYFM0q8g75aXNNbwpnWkQ5ED3VAAE11+1XNWTHwPHrogdibkn1hfT
X-Gm-Gg: AZFdTZeoDpbjktherWH8a1ZjYDu3gfjne5vetpijeZh0Iog3zudrjcGziXNp1xFPlRb
	Uf713HQu22zzYe4K7+FgCNkygCb+M6QWlH81ukWiqEd0mCDcY+eDSkNl+PuJwnzaww2IM0LNYRR
	anrJ6LpNeOlxGSyyeDDX/8SwrFqJ6wDNgGMBLunv51H4fHZ70EXBPUxt0VupP5OcVlThff7yhkU
	p7oJpfRTjareOQIRnTYq+uGcy6thy+38VXFVxA3St0eOw6k5rwkRuMsT5FbUa5saPg3mmYBt7ly
	QF+CJDpQEbaSc2bd9a9fGRQP/Jv47Bq7NwVYYqn/CQSh8gpOfSKd1WGBw44AS+JvwtsQ6dz3pt+
	HqtYfHJ3p2Qkn8C0A4sqfgOp31Z7SvaR4anWWlUrZL2a6MSovI9bX8KvgkkKEwVzWBV7AIYzvIg
	ZbmmbDoVTF62TI3Sy9DjlZqwk9W5HMqV/esAmTy6yG13hSqJt14jVBN5v/gDFWNeDeyUwqHbKT5
	YvRmQRucZW49MQFsJzu5mhfNfI+bW+0RebAJqngs4zN3iml3PW3B6lEKd7WlR7cTDcW2jYJ4QO/
	jPZ/m3S1tGDSNAuATNBIQVGkZYW/w9kqBVcgVIYXvpMO0WfwqfVmgphmzWyCYkrN7pvELlr6T3e
	jv1pjsiLYhnjFiZjpGu/SM5u/gWhOD9pdjOwZ4l430+asYnOJRPn1iX0nn8mcOeEmive4jNgLUw
	AWL7z7TuK90Z+hnbRtvCIUsiSX6QsDeyi8Y6d7Wc3BxL9THvwePcmRP4yAwpaY8ervWR/HkEcLx
	/g=
X-Received: by 2002:a05:6830:25d2:b0:864:9d4:8397 with SMTP id 46e09a7af769-8664ba1dd56mr854273a34.7.1797665002653;
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:10 -0700
Subject: [PATCH v5 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-5-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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


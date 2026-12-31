Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733565;
	b=RtmGSpYTenMu310NbOxQSzIWSxpu4BWuWVb+VVcGCbldpTDuIt+nBz78e5Jc5nWGGjaf
	 rpX2NrMe7W4auU0IwtCTwn1c+pgvVGs0nwZxsHsgPPjfNksvOgIqckO7CUwibDFTG5MuC
	 /rcd/rNkox7G4jH6/dDzY3o2LynblByeteETuoPJoOilOTjdxnpnSaRZVrVFIO3I3dB44
	 tJRisB6QtGwBuL1QmlnLxGFLXnJJjPr9ZTi8c1cdlnDyXIeb7Es6rpTDuxui0EVhndHKV
	 FtlJynVL5rEfAX8IEqX2M3fSy4iGHg80HKK8JqzcJYDjF5QFYa/DC0ofiQpQ4Dgfg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
	b=opvyi4MXNOqnZYb+z7hSqq5RwC3tChGm+p4Wn1wjy011RCT4eTIjL4AUN0frYWpETk1f
	 364vb1PbkM4McS1rIFwPJ83H/5eyWSh/24CABjZFb6FRNp5MOak/FRtd8Wc9GCBN0/FMR
	 j2ZkIpRJAtyt9c9YbCNxLZFpX2QXbfqXIVQf+ukko1x3gUkEEl6yfxBbb4eqXsHloioi+
	 Fm1JqbNX9niK9jzBTiqejz/2HxNX3//YnBQNk3YhxxDBdYGrIeBpIl4t9c2izFE7HmTjz
	 TuKPi/5ai/LoCgAJ0533RRxIE8X1wIL0G8EVZ9yw9FVkMsfOe6mMI9QuQyc5bHiNt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HROnFFB9;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11870606A6B6
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11870606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HROnFFB9
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8664d69383eso5785655a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733564; x=1799338364; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=HROnFFB9GxNEw5PEZi2dPGIKPVEGtb41rEazOjt1bJhQopnfDAo452VI+ivG+qVcSG
         03tYyjV0xQ0wGLKK5J1R4vmw6RBzCtUvk5CA9qJ1650dz/DBFUgaFOjICEhTNdQnB1qq
         aaXgUyIKm7KML6PX3+ErEjXFoi5Dqt5R9nE1Tzkd+9QSIUJV2Q4monlohE7vBUYtY5Gd
         lZ5/LNdFzi10V8EvCUSz0MNR+fPOSyDu58DoAscd7Lw23SVBpDKcxKX6k42fr1pqRNEb
         f7BFeQZ19tR+7YpV0fryg4KuNviqqv8Ek+SdlAESjJZ6qZhovxQAxo1MlGQnWxkPQCQt
         EmRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733564; x=1799338364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=OmYdNVkj/z0maY7gkFPkwYrRGObL0el86TAYbjBGSHKpmKIAIoSZf1Ja4sywQoINsN
         +QJIP4GAWer6freoXaN7Adu/aAudCCq4YLTHMStslAb8fKoYkujGZYRCbCfxQ8ur6PlV
         7Zif60ZMjEfljG/6QwsT+yhqsyT6MMREPLdyhjjFJos1b84Fz/LvZUEfkFdWFqsRVqbv
         I40AmTpgSU4nuaMKgrlaU9gN0Gp1/9HG5cQ/nU8eQkQEEO85y6K2Rg49w4nV0z+MoONP
         b0mZphafZ8pOW+U6tiZNwaEwu7dJtVR0ojpo2nZNNwO59dhSProGTZCc7PTmVHRR9976
         zrlA==
X-Forwarded-Encrypted: i=1; AL+hErEKelGKZJSUOF4OiBn5aqJEYBnXBjS9y6C4r1joIdXqujlC0Q/8Bke9fUBkwKWm8z4/J9L+Pklk3KSp5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHJJk84Z4W16tS3in/XYbzi0kFE+hLsWUQT+J//FtwOUaUsPh8u
	66QZUYmCrBbUceGYsp+V9HgG5Wpv2+IHqY2VzxXzfUuOx9qU/02rxLXC
X-Gm-Gg: AZFdTZe67g3jDX1DfIBchCnaBVFcFzKXvH2mj4QPvZ+BZKr7hMUIyXFPg1Ge80ZoVDn
	9xN7GUMzdUgdwa7oO20izMZ7unoKWHsRDaayxEajPw/FEtOTmTdCgoO+jHmkqZtHIooV1cbrGNn
	gb5V2druA3eN/H7I0VkY4O4AU4Q2TuN4wz7Su5BZUeOzWyO9tqPtRIX7VyVWRX+onMYEJMtgfOr
	/YHQnS0WQI1CEp2b+So5i2Mm4DGIKg532lCJLQe5x3P16siyEQkCJUMwms8LrIIBgAy7pUAGzwo
	HfwkL9K2R/Gq+AmSR5bT7k+8PqDj1qS5t2L34UoOKNwnLpkWRbg+8AS0sdYGNGK2e9aCrufVAc2
	SdoP9dFcNHOCT/lzVLDh0INOcYcJT0M4rsxSvK2bVyuUj221487vu+tadBAtv/g9iRM9CT7NYDP
	kM6IKSvZXt0if89JWCB1LmZRo3mDZdjS82pqdEhAwo+WBK1TM0OPwfrdLlSU4Zom/7WEr7bO0lg
	xUY+nSFFXz4L0n4PEPG+s7msE2jVfFsczZvsGoHmBBBP5pEjGUP3PowfamDrEvjrdaP9B2TEJ3u
	1xgYUn1qf+ZAS8Tv7ny6QcA0Vx/mMBDfv8mdWlxqrEaRYuug4TahOIybPFBO5LZqqX+xp+PucI3
	CBs57iyxA1ZmmHN98Qp/OrEKtUKgCMJSQrq0QpQyc2ZcxiEtS9UhcnsGHk5tQOj5vsGYS+y5/+S
	b+/Qdy6Ps9h34vuhiH6TxTMBGZ6ME3WDUriMG8NtPE9FvOXBneDyWDAWN+wLcA+GRlB12Tw+lob
	hA2
X-Received: by 2002:a05:6830:90d:b0:868:7318:bfad with SMTP id 46e09a7af769-8687318c051mr7415230a34.10.1798733564102;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:34 -0700
Subject: [PATCH v7 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-5-3f2a538ef0fa@gmail.com>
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
hardware byte count under the lock. Since all physical channels share
an IRQ handler, contention also delays later channels in the pending
snapshot, including cyclic transfers that need immediate reprogramming.
Accept this serialization so termination cannot detach the transfer
between the ownership check and callback publication.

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


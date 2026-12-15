Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375357;
	b=113HQhfujuPqy2/3CWhHex1VI+eFfK17iPf7ZkHESZoiGPRD8CXDsvQvI5FfoFKWXskp
	 Oi5cEKDCSIWTKz+iPsWvQszKUjNuloxPf+zKbKdjS17mQe/RkkI3kEbXAXHx1SaABXIrR
	 gzPDRBozIWPxruO6jGh3oj7CDexh8XFwGgf91Y1PSRk+C2ec9MP6STSOQ8JmHfcvllfxx
	 JNnRfZHny2K+7JZ22EtNWodpe2Hax4zEGEDnAYrcrrQtWPOjYDSV/BZVrY3Ojm6n4+tEc
	 GXbUVX5hf1ZF2/QjOv+xCCOKMieQobC5nNxZqJhsjL42px3aORXB/cigYXfl5sfh+Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=RRY9A5Bqkzc7QuNLhY5HpKun+LAtvO163nLeKgug4A7xIeUpxPhhOR2vSoUkvFZCfMSU
	 IuFLf3GLjH+lISs07/A1OkfQZ3TpZ7fPbkNB+G4OgAiiJb1igBqHdF7KOd264iD5TwyXz
	 wM5gWaAOAjFgp51OjsiENcqKSg+ENZRYdOMwljCeI6JD/lUvUV5OuQlgea9bbqXqz0B8p
	 +7TNE1K18zlw3m3Kfp1D/bgmVMCDhfWCxIQEKforMRRsbyOndH/CvbAbo9TSm6y6Y43KK
	 p/VW208pXMu4sHl+P1QFU/b8QqeStEMYNzIS4Q2P2RLb97AEgIaOucEBkaNImmSACPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2UwjLmw;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11418606A69F
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11418606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2UwjLmw
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4f14642adb4so785754b6e.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375356; x=1797980156; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=q2UwjLmwWFJ7d58StOIz3wEhBkgHQwzKD4MPuD6m1N/y3jyxC3teu0hwox+VNgfIz8
         7hQ0vfglxRwiA4S1VxGRz0L+oXW9qh2PvYavTQm7OjwFqkO9XufJ5vqC2e7SqQznAfXj
         AORSH5Ofl6pwaekpZsRRxu4I2Mmma0nNQZ3/9UCSUR0I9i2xq7cmyARnjQY0AP30vYSJ
         0PvenBCVnMvvPvmpognDvY34Vsxqkrw2+W95gJu62LgRpuzibI/3+QfqPojKiNnfjcj8
         QKfrUrA9b3Kj5VnkuoPdh2TawrIDGQqplGy2R35RSdvCVlk/rxJQ5UWwyjiYkyrFpS06
         Z2RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375356; x=1797980156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=Ep+vfVYIK8pkFTFLpEkZJkqoxiK2Z0RUkwM0gXUKPhIENgQ4DYqcnT7Um8gG6y8gSo
         G/YP5vmzPjrxCd/MzL7s+IxeS6xeQe7+cN92M2LltDBETlIvCDAk04VUuoDbCXHqawvN
         7HnLhgJq04syH+jEIBxXG3RIWQT6JXBtHT+yVWRNewt49AuhqG/HHc3/O33I+uUSjkHp
         3AbqauGMAFREExWFFo6HLFTr5oy2q2/zUPJjfgnBgvkashthGf1b98Tyb072ysu7igeY
         Z8NwuqKiyxcOkqmo5gPNJ+eNRs9K02FYv2+9kOjBGiAGZYVWOZ+SRtcZfdfhUkxKRI4x
         lQWQ==
X-Forwarded-Encrypted: i=1; AL+hErFLSnI08xbYl8yfx/YaRHhGaw/M+I43+9fgjYyMXvYdAmooMh780GHs4bBCDtwkEwcHwOs9XDWMSGcXYw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0QAknLRc27OuI3DQ+M5aBcdAsp2ERvQNLc1xlSsEMinmP1S63
	uKoDVhm8CMSRkVsHCU1nwABPZrZ9ZJ5nwWKszg2HZl9QfbJDpWHKQ2iJ
X-Gm-Gg: AZFdTZeZCXURmcG5gY6Xz2Ji6QZcZXhgjM5vS8gm/V8CTp1RVS8uViZ+UdFxyHJoUSa
	ljE/2pB7jDyauXDKQm9viVPm4YsoUgdDlqQA2WPeSvfke2102CKGbmtELd1HKA7p15YJ7gB0r0z
	bIARq7mJ2lfCbejrm2lCI1ZUzGoJoLeIzz55N8qXFvvAUlJxo5PGqP6zqZLZMOUt5DklQJnHenA
	SBqTP0ZYC0VIn4YxSXfMEWAKPT5KbW5f2cI/a0wyvMhJAYrCsAKSZwyBuVJ4Z4i6XNQlxmpU/WJ
	r9WYNrUpKnvyvvsxLOnkiRwsRV0sqjW3h6HJ/b7DA8+PIrDoRcbHCukKJmg3sHDnySocCgkt+ud
	CHT1C2OL4A698b/5ucgDgLMwb19jIPS6j/7V5GsLiXcEeBeNS8AYjwo8D1Qoox01ibtVr7YQn2N
	0MDkzqMxM8lzQWPVG5FNoRO9txHaFlcx7itGUckKJZJmtZwAIH0ZY/zk2FDWL6PXPXpI9mnk7Df
	EIyu8TiYHiAbJm1G8q4WMqTQy+m/VFmXJJIhWnhpavW3EmISPpI7SUrGkIj4k5aVaKihxf5WYYc
	W5wWYOhHp6tMsK2son/WJkNrG5hrWSwub/Y2IN23VgKMo2kHP0oSz8UjCH47T2OhNU8kg7CoM1G
	IjzoV12F2/ryrw1P34+8YDpBuxYlgJ9Bmdei5vONVa3zsTbGE1aCmtUQ0jqWc+Dvddeo+lR1zsQ
	2lIKmhJ0Fh5RVJBaOQAln1If9zt2d9Am2pT5n8uuofDIKli9+jmdErPJDsQNqXiz82PBYHjzi14
	bG+i0WW5bDcnq4UHfqv8odJ/A==
X-Received: by 2002:a05:6808:3198:b0:573:8745:a983 with SMTP id 5614622812f47-581f1e3c289mr1267852b6e.27.1797375356042;
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:44 -0700
Subject: [PATCH v4 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-5-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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


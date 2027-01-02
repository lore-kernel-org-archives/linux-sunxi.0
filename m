Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913829;
	b=ENQhaHKfGUSlmFm0CPKJRu2G+SOmvGIFCFtkv4+i96dyxWnPhPZfkgCX4BkFYvnbfxAv
	 SMMbQXvs7w+GQCd2wrI3LaRUnVIlkY9XETEWGqF/7Fd0XWWda7LlHVtbi7jqCR+FJmZ4w
	 6IrmGCc79vULR0IwamHZ8WiGRonUaEnHvW9YF9/rO1bnsL3B6dqdoY6Bfb9R2riPVFHkp
	 mJTMk5hFPlB4JSl8sFpoJUvQccGCb4/4hSMDtLvYL3sUEynN0lcjVBScbLWlPToE5CNS1
	 Af6D3ZVb3rasyZX7MBAx3yDUVRoWnA9WYtV5kPeKZOauAlkl7pwhcNa5b7Ftkz5juQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
	b=oCN4QPUyzdwmvWR8srmARr7j+kR/PrS3hIOBmbOXlvUgH6vJTITKNwHZqdwx1Mv1EOJb
	 T3pbbuxRyhNQF9R/k9DohZ7rCDKdErabodoBEBqGV1cAOmMnlSQHuB1XdHCZlu/DdMbU6
	 QFHAwOb0GqniFDTcnsOMSqLEB+IqZDzTAegL9u2z5Ki8WRvxmTSu55GoeLl1EwFoP1T4X
	 Z40h2BHMB5TCSklDM/z3BDTkH0Az7mI+RylpLXt/jdR/meh7KkqPdAQ3hFWSGgbInWhpL
	 jrN4YU5EDRRf9db10dmEo+OoLOQ8armCifX2lvNE1b2z1JGG+JD02N7lthAnzPSaC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onuEESTM;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C89460A2601
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C89460A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onuEESTM
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8665653f0b6so6830984a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913828; x=1799518628; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=onuEESTMbUiOATkCnE/u6P50lgaM3ch+6v6/q3S4vXvLvFqUkKXJ/VvLC5mfzOwjM1
         H8nDyd7MC3haShqohgJ7rEvUM2JTJctiCVDQh0CvwkCJOw2I7BETs8WKo4QrMvEfMyu1
         1g6bn/jXeBBWdNNf0xzY6cL2JV3zVmYSOiTQMRFjnKxCqvo+BejUhAJnVto1I0OPaL+q
         UjLk5v8ChioYQh4ca5fi7G6Uou2XpFT0U1X0Krl2WU5Iaw4NEbzUkCdYmmTyIdqwRTSh
         WzYbTWEZvJntbBg/bE0kvso8+5g6c/E4aTft3hiGUOl1m+r1hLRr9BOoBatPQy3nDG/0
         jIyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913828; x=1799518628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=pX5dyWHhKltVF8889MqR+MzsCEYUe+Wkvh0MTcfKwdgXo0xe5KGEvk7onaRNQrgOmf
         HLyU9UztWtgJYGFVbQC6ymp9LpxNGuRhjbmxAonJjcpplSwM0KTYe1a6uTGZWmS93RVo
         aRL0dZn3sWttXvZsI2QlZdgSOGkYWEiWy+Rqc9GSUuV6/G3BrDq6PyKfIk6mZfOFzMPw
         E+TdQU1IUbYWEhOMu48TLa01S5tWaAQZIPw8+JbZR9L7K2DsDBPLnC9SJFimSLpzmg3X
         1JecwUF4CEK1SeFur39PHVu5YumH6iWgP3CT8m2J9tYEDDfwArmXVqC8sEo2Pu9XuSle
         EacA==
X-Forwarded-Encrypted: i=1; AL+hErFv/kmyDPmGEAMCBCQrHZEQun9V6sIemYPkCRGYrf9BYakDIJ3vJRm8xg5iFtc5ruZZOaK/nNSb/Glzpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2N9ObKEAcuznmQd8OG1leuetlRRu4ATzujaP53U/7MReF6FyF
	6Dag5+1IhSZIZ6E7syf2mR2oxrVlBU07Gik+mUZyEZTQlaFNgxCZ4rE7
X-Gm-Gg: AZFdTZdvEHQHLS/THNeuSrTCVMpk9zzOrEjtk1pgyDPvixrrnHwfLpgyyKzhGN3lcWf
	w1oUttXm2y8QjDQI5ND1TVRA6ys4GgxenkOuUtzEx3PZJnJ6IVia1EELoKSzIIEt/f0Wcx10s4R
	wpZUd/JYyQi6QWDbi56JdJPZuwwvRUcCoF4bfzzdq6aTAbd8690htXNehCgkVgaymDeB4Cknwzk
	4zPxOGOKOvdJFGKdJap3OBNvpUwKEHqyU1PPYCioeX//l868zRWV2KBLRnOqBV6SIe3Zwl3tICJ
	uVrf13ySe7nu4oSYprckBnVJZd7sPF91oleI3bU0DCbtD6VpN4MN2HIj9lSAYQ2EfydcnMEhZez
	y1Vgi/NPwC/Ki+5hROHNWwkY2syFW24ezskctPZ7Cczpe1CgUWXB/uUdhCxzS8ch5UotriJx2lj
	McL+gTvyI3QMf9QpKXaY7Ewn4eCYiVgaH5p+ngLFIQyeZRlK/GK1adsAfxb8rj4qMIRUMFokC7F
	sm8GxTh8TQjhnnWB+HhDyHQFuym4uLuXMzLtAfgrqkh76R/qrvDRKq5el+HzIBQy7FypEtIt4FH
	19Lfs93672mehkL7yDbUjxiO9gfzQALfwn3GDWwbDjT13F+kgoc6N6Dvdx0NszifO8gzPIsaq4w
	HhOER1Qq9OgBlT9jj+kZsykYfL4JAFNgO0RL2hicQpUC/XIgl+n9bXo1oQTWGmNI07Xdj+szrNO
	fZcRG9rmp2jKXYzn1qNxYa+ygjK1Np9GPMc/ugZfF/ytzcL3j4MHSIgvR6b1wZeIr5nDswuYj08
	sA=
X-Received: by 2002:a05:6808:14d1:b0:573:b059:4d5 with SMTP id 5614622812f47-5899c4c04bbmr32163354b6e.11.1798913828121;
        Sat, 02 Jan 2027 10:17:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:49 -0700
Subject: [PATCH v8 5/8] dmaengine: sun4i: serialize IRQ handling with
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-5-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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


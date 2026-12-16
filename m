Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379417;
	b=u2KrVmQ0tKXP97YtZavVJNJsPzEkPfBYtp0bEb9tCUQAlHt/TUwhUqRhRX773qh5s+Hw
	 lUzXcDP322PkqFommLoCB733mSEtNkni0JbgVnyGoIA/2sluQLSd+FK78K2swc+ZhdLT/
	 kxEFs+sXbrtOP5wDHR1Zaa/Q3loo9RiEImjjsrmfR+UCWz/tH7aHbRtOl53ln3NQA+vfY
	 yL2yjcRcB0PAUM2QF72/7oepy1Ez0ptlG5J2S3NHy1p9IWb0TjdpRC7qrqXmKfZkd5+Mj
	 DFMwOU8vVysn/b8VphhP0eTSOGLjxyFrN7YAKtpkalFzhdoKhc+1489zwdPQJT0TAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
	b=2tEO8dKn4LTUHGQvbD8hXfCtV9YLjzXh7sglS2LM/4TQf5nsFTxpthtDFRhfGo0vRF3c
	 9+FuFvU7Qn5QU7T7ZoeCKt21aeFwTT0w3fagI6TqQqPtEgooXgFoEc5PgVsi1kGBX0aol
	 yfwyZ+WUY51rKwWEswoOKFDFzMeB+OM2wY2y4vdekHph7AgKD839QA7D+MYwDoHjz8s94
	 pqgaSQbm5LTkiU8C1qesx+iLSKKVztbK4mF/PiX5HF7FRj1o+pFPtJGTjMTx3208MdJeJ
	 0W729IQdl2uCIBzgRF/NbNzNBL3cSnQ7AmRiki2d/hVrtF7ewWnh5mQiDQ+CVu4p95Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISr6xsby;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348C8606A6B9
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348C8606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISr6xsby
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-865e37abe77so843285a34.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379416; x=1797984216; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=ISr6xsbyUBTdhSOvowK6b93+P7Xv13Bn1ANiRDaB0Q4xGFp75CQWMz2HEXu31wN3Lu
         Plt8wd8ygYgX/EK+PyJXBiLXYq1QVOUioJrSvYKLaEu/UZjWOT2GqIs5rs+1F1nhXTfi
         bypZoXBoeruXAoroeTWnI2n7QoD8CbxpSnMA6jUIGC0QDHgPW9N5NEHjYOw40NYcP8pk
         IHy/fXJGulX/2Tkv/HoJHYHn1U5NxK9oPpd6FhbeVE+OGW/ipxIbK198V0o1Zz5bM3EA
         wGV2sj1OZffpr7KVzk4Bd2+sJSixTU+SWui2koDRNQosxiouBZLzB4izajcx/u3nH+fB
         VTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379416; x=1797984216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=ZTmCCd90eFJkZl0PAUuUm4EV+sHpAsk5QXgcm7aJUSY1sfLdwsnzD7O4ZJVGG/Wu+j
         EaWcEqWQcRf/Gy7JGoowB9W6IJYZ0HacTi6Jq8QvjwVsnKbtw3ahU7IBARiHKEdyCs98
         s7GIvL5YXtj2Lol+WJRa9jAWPG849TgJZZNCFaGlP8VJPYmTCyfZgUUQbQ+NvJO4H9+u
         9WRyVvBKROX7KXPLwgNKGtb/sArxX1CLOfvaxkaAEoPuQZFy13SsT4hfOAePl8K3jBnh
         k59SjosuhrLBsIszdPbzxFGLQeW1pbIX870BTlazPecQ/+RCcJPcIV1IpLx55t7GR//Y
         D1Jw==
X-Forwarded-Encrypted: i=1; AL+hErEo+lB7MMsWkWVeM8GjYmS9Ns3mQs4S4Aqho0uZFeXeqYU81nShdYHy1wxBw53A4svEKDzhwx3+mEet5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcTHMLvhQ6tLWg6tzJADlAX7pNUW9HzXmNoAHCRJNBV7JoWLiz
	h0dcjEdKrVKwWl0ussafSKnwZozLPK2o4+HrrGhAD+V+6Y53hdGby7Ab
X-Gm-Gg: AZFdTZc1yQ9oh9CBohUUZuwPskNgZFg0XVe/3HUm4RWfUJXODyZd4WV43xDgJv0fEPO
	JKodfpK/x8ssbFC2R9Smknw8KAXyEhGsZu8pxIvnCOH4/CjhMURn2mGKtCwpDERdceclZ4kd5Dh
	YKZCNSTpEpmSvTw+kfNsjCyMv5ug4P05NslzUytZdtO/z0p/f0yurlJI7Me1yxrqhp0PpkS5M81
	7LhNhjZ0QU5pFJHE7GSH/v78s9W2Vum7cKFzfhQ23hV2wRh/ZC+OlsaAIeAcshiFtnrp6rTPMK+
	IPM6MM6LvBNQXUkHGI0cvxPlFhdG5bznLuE3Ug6dJJWDN4E1tR2NoeSo+zAhRWqnN9TzPSJcAsT
	sqENJ1w3cVi6yGW1BgiVYun1HsEB41dp7OfLupLVVXwOkiXBrPlBzobw9WPZ+3079UyZtLpnc74
	7PXF13V3k8nQJNJxnYsGfDTJtgTYlPATkXPST8M2HOVk0ZdWPicA7Ov+8FozihmjC1pEcz6Hef8
	uX6FY3+UOJkUZiis29rEcyh/T7z6nBuAp+zrrHDY5897MBNQequUi98S2eqsLqrVCXBxoh/ivrh
	FAdhNqXzf26XReB05Gc00YOfQceNXggF/DcP7NLrjlh3nl7UaPxSvujei8EnFmZOcJt0RXGC0eD
	w5LvcDo2lzU6+zNJIAKD2ViYsM5WCKHZfm31yxP606FbPFngVOQa9ruyQ+PKG0g43KKGkHp9aOJ
	HT6bbWcJw0bQbthxB9/+V2zdF2Q74R2a+HUCSyNxT6lOFVxKTsxZQMEwftvDqS45rRQ3NYti2Im
	BYUQsvSmRyFMgADE+MbL2HGJg==
X-Received: by 2002:a05:6830:448b:b0:862:a901:21fe with SMTP id 46e09a7af769-86619745d74mr1010234a34.29.1797379416026;
        Tue, 15 Dec 2026 16:03:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:04 -0700
Subject: [PATCH v5 05/16] dmaengine: sun6i: take the device lock before the
 virtual channel lock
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-5-71b695390a7b@gmail.com>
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

The pending queue is protected by sdev->lock, while virt-dma uses vc.lock
for descriptor lists and cookies. issue_pending() and resume() currently
take the device lock inside the virtual-channel lock when queueing work.

Take sdev->lock first in both paths, and inspect the physical-channel
assignment after acquiring the locks. This establishes the nesting order
needed to keep allocation and descriptor startup in one critical section.
virt-dma preparation, submission and callback processing continue to use
vc.lock independently.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 9533f3bdb949..0b8e5deb2252 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -954,23 +954,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: resume\n", &vchan->vc);
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else if (!list_empty(&vchan->vc.desc_issued)) {
-		spin_lock(&sdev->lock);
 		list_add_tail(&vchan->node, &sdev->pending);
-		spin_unlock(&sdev->lock);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -1058,25 +1059,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	unsigned long flags;
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		spin_lock(&sdev->lock);
-
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			tasklet_schedule(&sdev->task);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
-
-		spin_unlock(&sdev->lock);
 	} else {
 		dev_dbg(dmaengine_chan_dev(chan), "vchan %p: nothing to issue\n",
 			&vchan->vc);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 }
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)

-- 
2.53.0


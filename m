Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730020;
	b=etv/4vQRBEF8mOBJXgb/Vnoedd804u+e1dnxPHDrFicrVLgRduo6uDyx5ywh/SgpX484
	 qQpEpNQmMxY8q+B8lpVoe8UodbCpp+OCLfgHiPnnFKVDRgvTrSO39ttmaN8gkn3ru9CU3
	 6geDCBwlBdrF99UE0/t6TZFgdYbpkopHxkmvgFLLANoYR+WZuHYZDsrTEYz5w0ImlUlni
	 XOvWDXXhpQ9PLK3WQ0ecTsQ27FZSS8fWX/8DpOrr/pzH1yZ2R31+Bb6v32zPa5MYM9U8/
	 UYrJGLWJ4/6zLxaC4UuiDuzBCI9bTqUe8i8SI8aHJVyHx1N7IIl5rbSSwofpO+WYNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
	b=3nmfVxQ7qTbmlnD5ERIyzBYZgpTNwz8wFHV4SkFGBbwOS9OlyT6/Wo8i8wRcsCVEMR1w
	 bcujNiggp4hzrXoRr3XgGPe1mNuUkYy/eEyd1+fjPu4/mCY2se3J6ilGm05DlrzD5JhVy
	 LE+MesfLNqEAjrbwFIHvYkcMo7AfwqgU7l5idW5h9licoCmqXpRMcAak+Qsi4IcYUG/ug
	 NgJzMsRRwAcRbm19ywpjuSZAYzULoZPvNI4lqS30cuSBfhPhdSGPCNdqffmx+G7JcDrIj
	 7EIQ3Pfdrw7ZBUHENKQyPUn6id7HLUYMJbKZ+efmmqq/s1vd1lywUJJqY6EORQbTuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YisymX6i;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07974606A684
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07974606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YisymX6i
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8665653f0b6so238430a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730019; x=1798334819; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=YisymX6iiV/143xWD5n4aUl7fzUUC/PtIzI8Odp8jUqrir0yd53o9NLVgXhh1dqY8L
         iynHtdy1SK4rUJ1UONM93w0jvmgpA7ovJVOXjcJwhlA2wrg7PYE414IN8dbPuDQXcDmQ
         8oYtFzbPa9VFK51XBW6sY+Rr0g3bSHuSIPbA3bZ5n9G7Omm/Pax6M73e5o+zLtfhNvC2
         Ojm0cXAeDGQc/7y3u55BIHjEZ7HMPNJHEd4R/e3s+iKC7UGMDOOSBjxNUhmdEPgotHIc
         NZ5nnj+5G6rqDn6t3j//uiIVFF8c7iK0UXOJoDmGXDVASIjt1qQjM1VojQefXTS/ukFE
         FDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730019; x=1798334819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=z94+ez0sbZc7NQ1T74x4MkIfpc0sDlwWANxZdzDISS2IFA75ks1MBwgG6SUKv4HW3p
         45HsCntwBRCoVzRy1mupcAOHu+X+AjWaNzDm0AwKaZksJB7He7RXgKHDRayQ1i8Pu+LB
         FBdKNp5ZTrL2FQP9DCp59Mon6D0RxiYdhGi8Y15bWeLa2L6TNtuOhCpAzWbbuL412hm5
         +qjsDYXiocl+j82mlbFSjhHzs8xDXQWYMUgWA8aD9e0CDYAIhRzjPhe7cY1iThAoT+lw
         rYUmL5Fl+Ychk9A0v8GKqvlsiUjuO7kslc+NcsdCGBlx3oAsPFKE0C5mCIdaaMEb0TcJ
         f9ng==
X-Forwarded-Encrypted: i=1; AL+hErE47Oq++2JzVz+FGqFoyiY7QXtbL0x9qbHY8s2LgYR0nsy4dGtU2H0AMPpUcANFuw+zEc3Y3rVKjMeLfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFpycbQ7j0gNkpg0FvVyxMvQUPc1i0JQIJzMYNNsDSVSAhv2A2f
	ZyLsjQXxFyVr/1yGVBFOXOCasOwT2dtxP8pV+qIlH7MVK2JmiP/1HOU/
X-Gm-Gg: AZFdTZdnB+CIfnt2++1No+p/gG1377y8lxzSKC5bxwlarE3lcEvIRcOtdXNFJ3A1SLZ
	WHfShMruYsWFrJ5LCF9FADNmsp1Ge2QdYLVBiZfb/jEdiSrThQFt3ubZjj75pskTwBAVaTy2lwl
	33uDFwzyKTEOSrXJTRqXFR+iZkhCimlWcccQ018gFZsLNZ1jpadlYsz/b3bTflzJFbA0ewZ8nuc
	nItF6PQFbWPAYjXQ4xmtRS3TSRltl4GdyUbRWJp83vXYNUSkG2nt0qGGu2POZN3/iVpT8412PYx
	mFj1kM7/n6iKjPKvm2Eu4PiCa07rPG7QAuu9RMnDW4ZFj392WHYSyQusjkGT7by2qoYMljmSPkv
	urNjYOaKCJIJSSn3UIsr4N+0TDcy0aRmh80rc0BDhsZ0b8P5VkqfUDrVZkyrVRcujpraNJSm1+w
	V5k/FU219Kn5R/TR+tkrefggLzBIdhOMfZcVWvFu5gKREmlL1RivPNkqg6FXWalzLB5TT2TAhtG
	5ARObDzvy1LQbdFtVUPiiJCFFdX358b3ccIO3LwCAWhN+UBe0jza59/NAYXj3XFKns+P0XCz1RP
	TV/hKADZKFE9XZTspw84xcfddLPf2hil0KKyDMP3aC2pxbUPZcL1Cp1ZsaIaGGrkh75z0cKwXPy
	P8PmpKmFHGs48Tb77bBByExVYnyOJPskuWOwz2pbZ9/iE0IY/AB14Tfg12NBSDNUu4t0/4Bgzdf
	Cyh4n8t1u4T4QAUWyEMsW6mje9hxTLBysmqLR867iXa9YCB2K08W/Eea7EfQfX9RbukDc7p2qIe
	wHO
X-Received: by 2002:a4a:e913:0:b0:727:f320:2101 with SMTP id 006d021491bc7-72ec9ab28bdmr2167600eaf.29.1797730018980;
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:13 -0700
Subject: [PATCH v6 04/16] dmaengine: sun6i: take the device lock before the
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-4-46216713522a@gmail.com>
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
index 14daf3662aab..b7f2fc6c7060 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -961,23 +961,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1065,25 +1066,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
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


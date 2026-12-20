Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730016;
	b=3aBPmJK0966tCRVGFFHu9OmsbqfNikuwQSAMASI5g9Hmtzq3zEp1xN188+/Tn1PyB1TT
	 FaZ7dkIE+/OBxVFQ+pzZUuvWBPyjX6TRv+gdXIpzZJIp9Bg0I6rodZYkqFa6ln73QJ9HP
	 jioS19prWVqz6CD9LdJBtwztI6owv3Xsa69V6Ol095n4ytetwOpyfS7KSd7Mmx79mJNug
	 S3LJFyC3Sml51lTj36bP/cs19yEBijES4aoPH4K8IzOZ+1tkOGBjgWXI92TasxmfeX8LM
	 nFfhCXOq2p4CAK1/QHXt+zl7SpuKT/k/0QP8VNdr0+EEhvStzZabK+4qXxOEHKUVT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=4oGDxX3ZMPLzPRSJ085lnwnfopnXDcI0IrrdHu7g4IZ5gCY2kT7BTQTCTa9WTf/pjLKH
	 58jAe+3tebPbLPSvDrS661dRhqxP6T7ftRHVS6KKk0Aie0iDDMZN16WVoibOe1ltTbjHA
	 AeZkgGbnK4PTz0PkgCugnBb7L0runW8GwHzpBNc9dKd6OQA1fq91R3SkshtoXBXjSoWHV
	 N6NmygVmjRSvn+wr6cot5cTaIlkrnPFqXeD1j8+033R9bWNXXsfUazWH5J+p5cMZsI8cz
	 uE8JD24Odx9sYuev2t6vkJEc+3cBbSLxOBJBqQhgtYkvdn4H0UJWmhOyFImLo8KNT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3cYdWwL;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC14606A680
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC14606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3cYdWwL
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so256285eaf.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730015; x=1798334815; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=I3cYdWwLXA3OmNkP3OwGxE7UIDCKtJlE0Ojw/2MNaWwXohJRmNTvph2d6tslD4Tw1h
         /QvireXvnaucBzrUAT/xTGp1g2v0wyo98f8kMsg08Egc1U5LLDGAWG4v++B6dZ8TMPxM
         Aqf39QnOpzLjznOBOtNmIizycRjk3cXnGgaTnbgJyFEvCH1OpqRVPHWbv2sGhbwaD2RZ
         iEsng158YjkDZtFFH3+NMpSy7B7csl7De40RxM4atAW1KMFb974CK1gBqol4zNEOFlYa
         Q7ur9h08btgRxp4KuZaRNa8qAoS12tSoKvBEdXRW0EljaigrtBdy3COgxEiIXjAqjr4k
         FEFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730015; x=1798334815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=br71NlrcyFgBrEmySjnrWvzj1o26XzW/kCmerh+840yUqlNYejLJSxr3/AyIPMlg78
         1fkIMcbpjxSpvGxmeV9cIuLokOLsNv+dTI/FsFMUCj9EWB4lIZ3iIORMbQkChi1n00Gf
         Yicj6ZBAKKlUrtbbg7dytsc2AhFF+lYpsTMCs9wgoKhB/fdBnJG9VyhGR0Wg6prcLUzC
         FqOtwPzmYxDmCOWE04qA85zi2uxBS+td4jXcxsEF6lNffQXYlqA5njDxc5uU9Se5h7YG
         dkdxHLnU4lg3AzHiqqMdUZLkKDOGJh5Yf/6bo2URSqpDMmGcnV3w/Dhpr4heY/UWhbRC
         os+w==
X-Forwarded-Encrypted: i=1; AL+hErHeaoA1WZCEHIv9qwVae7c9RN46uu5SI9Cwi2/BdGmSfp8BCD2tR9R+3rLc0pHnZbB5mPua4E2H5P4isQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEV1afePqzmePcZgwaROpeGqquiLHYGxlq7Wt5XbqiAcpBTYLUD
	0l/h0E5vOSIbIPotRncCNnt6e5eTluL9OLH8fjnZC2qHj6II/ayicqej
X-Gm-Gg: AZFdTZfPHbVJilIJSh9ed4fc+9rnZdkjT51Zw6q6ikEKSMWz7B1tL6DIMi/qgolQ6D6
	sPei+ut40Xm0U8vdTMwfakEDORQPbZ5a46rN2YkVOJZKJGXOnT0crqYcU/jg0SsrCIHzellIhRj
	/KiVM0vZAIo5iRz89S+eRyIKeLQBIpPXVY5Ok0T6d7nHERsun1LamTBt5z1KyBJGrKXNAhuoFLe
	Pz0bCKA2RyBd2TTrsyolFHFdc4/kCKGJv2pi9uwf3XyQ6S/FEoUDnMZG2sYmU4rqhvOwmccKWoy
	TMtfREAE/ZurNNGQj65ti4/KOajADpEOFIM7cHUimVKLDhesdoKZWsaeBq2QZg+xFbVGJeFdhXE
	nesxIhDJLpLcz9HSdYdLGRG5jVRK8iyipQKW46WQBE08bI2xEjigOOqo3lWgUXalSVxgJ/+en9c
	FMuZR7m+FRAH8TQm+fn3mJQRpD7srvJ9A93ZvAeS6Sl9M32MpxN4tlpQ6YFjadbSpIujQ8Wa2UK
	+IX87mJzDSK/rogpYf28Atp/XBBtTtI46qgO8+xCOBc7r+skyNZ1E3cMfDr5zYBAZrafjFndQ29
	OuYPLuyS14UQdliVYkTCdVK7aB2fGvoG5Ak3NtnTDwFRsRTJJ4Xn99QGz0TaLo9Tm5VsdCRvwU7
	XfbSKD5kkyJJpMRFbm5Ev4Z9X3PvjSphQQhN7y8ywdgONNWS79Ab6bREyfIUZFaKT5UPAzh6ys2
	Li2i5/Lknoof8Xrp9+epT2383lNssLz50LQPNTgDIykfKOG/G60wHUgbPp2Y3/I1J2G3hpkukkU
	eUg
X-Received: by 2002:a05:6820:a1a6:b0:71d:d780:c58c with SMTP id 006d021491bc7-72ee231aeccmr1570635eaf.85.1797730015346;
        Sat, 19 Dec 2026 17:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:10 -0700
Subject: [PATCH v6 01/16] dmaengine: sun6i: Fix potential deadlock on
 &sdev->lock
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-1-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Chengfeng Ye <dg573847474@gmail.com>

As &sdev->lock is taken by the tasklet sun6i_dma_tasklet() in softirq
context, other users of the lock in process context should disable
interrupts, otherwise the tasklet can preempt a holder of the lock on
the same CPU and deadlock. sun6i_dma_terminate_all() and
sun6i_dma_pause() take it without disabling interrupts.

This was found by an experimental static analysis tool for irq-related
deadlocks. Lockdep reports it too on an Allwinner T113, where the lock
is also taken inside the HARDIRQ-safe vc->lock:

  [  299.389380] WARNING: possible irq lock inversion dependency detected
  [  299.411196] c7109568 (&sdc->lock){+.-.}-{3:3}, at: sun6i_dma_terminate_all+0x40/0x2c4
  [  299.419137] but this lock was taken by another, HARDIRQ-safe lock in the past:
  [  299.426398]  (&vc->lock){-.-.}-{3:3}

Use spin_lock_irqsave() in both places, as
sun6i_dma_free_chan_resources() already does.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <dg573847474@gmail.com>
[tien: rebased, added the lockdep report from a T113, Fixes and Cc stable]
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Nguyen Minh Tien's notes from v3:

I ran into this on a MangoPi MQ-Dual (Allwinner T113-S3): with lockdep
on, stopping dmatest set off the report above in
sun6i_dma_terminate_all(), and a small test module set it off in
sun6i_dma_pause(). While looking for a fix I found Chengfeng's v2 from
2023. It never got a review and no longer applies, so I rebased it on
dmaengine next and added the lockdep report, a Fixes tag and Cc stable.
Chengfeng, I hope you don't mind me picking it up.

With it, lockdep stays quiet on both paths on 7.3-rc4, and dmatest on
four channels passes while another channel is paused, resumed and
terminated in a loop.

v2: https://lore.kernel.org/20230726051727.64088-1-dg573847474@gmail.com
---
 drivers/dma/sun6i-dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cf06cd9bb385..495bf2e239de 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -932,6 +932,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan = vchan->phy;
+	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
@@ -939,9 +940,9 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock(&sdev->lock);
+		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock(&sdev->lock);
+		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
 
 	return 0;
@@ -980,9 +981,9 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	unsigned long flags;
 	LIST_HEAD(head);
 
-	spin_lock(&sdev->lock);
+	spin_lock_irqsave(&sdev->lock, flags);
 	list_del_init(&vchan->node);
-	spin_unlock(&sdev->lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 

-- 
2.53.0


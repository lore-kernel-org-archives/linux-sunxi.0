Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379413;
	b=bsnc4KVrNpmHcdWvir9eutk9N2SChC8CFjJaddTcNOL87nTHhGCLYQFotR9Em/7SOaFP
	 CVYRKwp002FZ2znMyD57KK6hmYeQIpuEBNcuRjg18ObV18XUGgk5cBMrLZHqNCSuGMxZI
	 tCSgS8UwWoSY9wMtDxma3dCHNVY0DIqVqV52vp18bwRvvud1M8Xny4F87XsBXR9TeVDvF
	 nAiBlD0iorvkOG3mLvYIgkSzkMiXB7t/bhLEqv45uJ3zDhSO060qjZ25KjqvwCv2CBCEX
	 0D4xvN/NGQc3c7sg4DMiDN81NhUrR3FLrLsRRTuBhJmHYd22zsY7D7QGlT04cw3PNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=wk3pVPXslQlWDpcY1Zp3ylN4gWKn4a86WqiPHxIVP2hUobESFozzb5zg+lmibg30naAT
	 Sgi1ut9iGKm/U/d2rCAmQnguZ7o69FuoAW+21E9YgDnl9JU3nQFuNODTTrx1GPebP2stS
	 8gPnkBFkFH2xz9sCnrJHkaHKe165fBSvmwyOBzrRRanTo4zudMEqkrjForLVGC+0moLWQ
	 qwZ4ZDTi68R0VO0PR/eEXhhzfp4gzabnhzS53gnvrPsCu0qemXDnTHuqlJuM6/D75U+3W
	 BFLiTKGVs6/UKKk3klHYs9I2Yv6D6SqsVVC4Ar9Q21opxrwriTf6QBRe3S1HpMTg7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDuf20ZX;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE91606A33B
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE91606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDuf20ZX
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c3e90bf4cso989361eaf.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379411; x=1797984211; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=jDuf20ZX0aS+9xEbUGFgjVFKONVavi3qvsXhGbexPrObfZUSMbt1xZ3Fhl9srwKDTK
         Ywli8QDXPRRqF0C7/3xg02G4mBYKEvyHhrxVjbu6q5Lhv+gskR3ItwJUQYt9/sm9ypFM
         NWRG9D9+RYcifAr2e2HRTyAGy1JATHq7dE/dmVpocvUUT8rxJdEXhWD86hllXI2fDwsu
         0ZYr1I1TwZ8F2KBVgqmb0ezIO/tK4k45dVY42qwtTttMfShruduk7zYl5GYD3SVd7Xzm
         SrD3gSDob/fV55hxO3NCzeTE9OSGkd+y7dVoFGKpZqHCvPENHhB5nR3QmTfqp3+ZW47z
         6TLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379411; x=1797984211;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=2ZL0woBzUBw75lMrp5GB7V31cdDIW0pOgKEvZPZN449gqH8XeHv+Z/q6Mb2FjOVbUT
         xpiWf2ehwJotXMM+CDWLaIoRScTd6vDI6vIQegqZEmFxdd5i3MnsCyoFsBNn1SH74QWf
         RegqWUuX/HdUkOMgg8dCOouXJ8cm8ozMmdrCJWQhz1wvarDt9cTrs4KWpKCD+Yhs3+eK
         U4Ia0S5cj9BThnkqZ7qOQYjukbUZraO0+Up4nTqjDvG7Qo9xSns0MKPs9Nl50QUrnXLr
         pQgQS61HrDRXAwsEhfsb/A5oR0T7Z/Hw1t/Pv29KTzsF0ii7phwaCExw7XrYBdrI0o9q
         RBdA==
X-Forwarded-Encrypted: i=1; AL+hErFYxpimYxr7eplNrxqonMXTX8Bf3Po4AoCfLIj2y8dIOPCOM6B+CH/uA2+qG4MpUU6N57r9oyfvmnsmSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF+hEDqoGfJ0Ope4QKhoVUsHKAFbDKtpR5LElumkvZ7zbvpvdoD
	af+Bx/8mCZybE0LvATZzZNVuBN3GDnHW2PGEuINoAeJqrR9aK7uqUspm
X-Gm-Gg: AZFdTZeXOj7JPyu59+y3oSVk65GC+OHQFOd2UY79aOvD5OE4HkjCcL8c19ecqc1Bjaa
	br3PV0qSlWX/LtNgJRvlb1kpmTL3Sj0eln36fy7VGPrBTVxrRlDHl5JxvuoFMD/4B2TH5xMzswW
	18/I8r33fkW729izog7VlrqHKdgYuTGpu32zD6lIPvSQmzBlsyUwgRgmX1OJeu9XBANvWHqF4zB
	ggJF6il9dP+UzQuB3g0NhkspCJ2sz6Ln2n28mMDDHDqA5xTkNX0LLKjFr6tWT4bgtfuVl2ScvIS
	EnvWX7uoyd/tdTVSVMoYXBrQI6SlCo96FH5qg91336fpDBDtoRBPOrkuQzfGMC3fYSmgAn6Nca/
	oqVO3Q8s84S2OyoEVjwDMgVJ2ViHXL3cchixVU3qdd67QpY9rTJYCC7RkTKzVprIFIWoUiBT60y
	lg3izbWFyOkOAdGxsiq0HpuFPiDAO3F6/0AadTaOvc9bgC7cwfgXwv+qca7VXikWwywv4pulT8Y
	T17/M6bpwIJAEfE+UE2FB787bN0Ybq/SjOOVyzSzaJxXRI18Hzdv04RL7K8Dd/tf+HFg02rumAz
	6Pm7Zl+bS5e4ov6rmTe+HwH7W5I4Ur2N9lvgZq62FL2XzTckplkEQ95ah3QUlG+E+/7QUZ9Dgh3
	B2I6jCo1lweuRVL4rBKK2yINDUkJa4i5NZK3J8X1sJDS6LrIapi7hSSSYRPOMsbrPEPh/QmMHcW
	eQYP7Gt9Qj58pZy2yJbo9GvX1+4/L5QQd0hJuffmVrXG4zPPqRE5vHo8iQwyTqjCsrMGkMA+mUb
	WM=
X-Received: by 2002:a05:6820:c748:b0:71a:f2a0:a9c5 with SMTP id 006d021491bc7-71ff0dcf466mr284770eaf.23.1797379410772;
        Tue, 15 Dec 2026 16:03:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:00 -0700
Subject: [PATCH v5 01/16] dmaengine: sun6i: Fix potential deadlock on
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-1-71b695390a7b@gmail.com>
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


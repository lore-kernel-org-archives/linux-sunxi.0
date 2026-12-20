Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730034;
	b=2OpLcm6FymFtpU8tfu0d65l9e8/Sg1Uw5URuqJVegqQg6jFe2EynH2CqrH86iPXpSWLu
	 +Escr5NvfUm66mYkCnIbbwA/w0NYTELQfFi4lGTQTH5Gikr4+DjkkwUnMJoQ6h5+miPnl
	 vIx+U9rf8GkqY62YSi5DdhRCKH2wa4281BCqLwH1wkVXI3ttJO1zqPOhX99eBqoj+Gxwb
	 Wts5J4zu2SFY6BeANQKuG023Fe2nvmss0eXZAaDvOUQCfq1Pemiw87U9R90D5DQ53Pc08
	 HOYx6IZfoSgaBblQy/mKY2dU7DT8bbXx3PXn6/pxJjEZWzJTbHjxqEWQR+m/vLzYHrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
	b=wNqfjJh1+kl1znYSypg1WNfiiEEjVB/2oM3BOGs5oEAAdHd+JGIHXO6IHR3ug+0jJLib
	 JYOGKowv2VvnL0yoZQqShws5tFTv7LZGg4wPWvwmrzl9TbD5/wW5PXWTDoh5YuF+MZltJ
	 5mvizE9mGCQySfb5+RuJ1CuCELikXlrQHjR0nbPQna4YuxPCsClqj40C6sQVCvSVL3I7q
	 zry7bC40B4nmtOFf8ZzNPPeumRt0z4L1y3oFXQUydxsp+bS/Swwa+b0K5lybozq0wxLLs
	 bVdAb2CQp3JkVMqV1exzEGZKeZcomdR9NKbcZ7WB1W4KBMZ8PnL62KkAs/zp3Z1wBMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMEy6NBa;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E60606A6AF
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E60606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMEy6NBa
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7324cbf4783so61506eaf.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730033; x=1798334833; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=CMEy6NBaiqkmZUaBdPVKXvWCgX+OFJ75+zZ8sfFrDrzLND4Wo3Uyn9xkmG37EIEp3V
         5Npf5IbT/rehQ04THKL6A1D3jvYmK1EjaZ23NxlSYTdq/0MQX6zuORta9pLNko52s11l
         shaaXBnk7+P9Z/nQH8Fx1svHXdupS4WiTFlqPQyBOJUd6dmyhwtpNRvCq9JAxGaVuAef
         C8jKX54+/dxMTFZ4mZRIw4oNRoOF9tB/HLWmBiCe3IQ2iX3pSR1EH+61iXqupmqjs5yy
         CT9/1YwAuwfZZS/xBoWaTPvH1Xs5gCk8jH/VWcDxC72zdPloAJzMSxNgra/9ni/pHKcy
         DHRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730033; x=1798334833;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PzmtGzoVanb81iJon3UFZnh56F7RiugbnQO5Nux8gc=;
        b=X4HKRwnfHcFmMrcNi8hv52UYRlZwbqXrVdPsYvLNBn6oAGc0Fdl3W5HS1RA/yAy3z/
         TpmbhlsEwVINjJznX74txUoDgYEVbXd7avCtbfq7Nb0Ih05Lv95x0C1mD2a/fWOzZoHk
         efHu96lhZlYdGTeRisHvwTI73uYX58x3JHDobRRCF0SRCpIwGhHnCfyVSLxoZggZqNdS
         NauSHTPevBTcuz8WCg4Bzmj4pMNStS7nOr43zE0/G/NUTsImrMLpTQ07vSFUIXYUNHWQ
         Sidz8Zu4SaSygp5Gmf+SjNkUT4z+sYH+rnoWoF+L36WNkg51GXvcBLp6yP00mt1VFO9K
         lwgg==
X-Forwarded-Encrypted: i=1; AL+hErEzzNz+qW2jhslYJNDmD798i8i3nOtKLhC1zCQyNnLINh3+FhTznxxAut4DW1WCL/VGXc0T63jT+Dmg6g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAqlU9v/+22BDdLvqM6cvHP/5UeW7N8smk/kpGfW8qdHMxbOvo
	RKM8Fu2A8/ZS9emmDMFjBcwgi8r0n+TVt0c4FLSbJ2o/7vuGgygYt53h+HHKNmSYhj8=
X-Gm-Gg: AZFdTZc4CfurU7SfkxFsOJMU8FLhC5tIF+/ya0u0LE3dBUxFJJwtzp7DSQ/ufMKTiDy
	wkOviZHThZHmhR56Ltrxj2zvXWi9XvY7bXfEXpeMGRn51kkYS2avwwRo4Hr79SsX+R6MuIA620y
	lyO1B83kBpX3v9/66xBDF13j8trhYOsfDpofuNBTTkWvYaXEVxcW2KWDlkEHqDHpidprUSmdoQa
	xlaBLWDF+qlrJzH5Vq3QyXMENpYAW8Mnl9HOSDrwG00+ExDnOAhoiKLVTevgi5Dz+CYYEPj2aaP
	RTCusFlcaHMWnSXIDyBcYs+oXWQPkC2fMy6keA5YKdfx7J7YS/i65kq8qj9WvRxXOINrvP1wfUH
	vMbqi7c9pUgaKwde+Pqwa9IPqPb1qq9ZXfZnGD49dWqIkk0qLZTdAgHqlO+m1URY63i2SEP58jY
	emgYdjBRyN76JASg2uXIcO6EWTA9hF/lebUvjStlNx3zxeyDDYMByunpgc0k1hVGwU9sZ/bz7lz
	dG2QzAv1XFb7fF/5aJ13MYWgt92888Enkar/90hJyavAb7vbdTrJWLrAJ+1IHk/eGYw12z3za85
	cWEiFD8OfeFdVHN9foSJ0Ssahi7DMna5d0CGVqCKwVy8r7WTLst9IAK5MF0QV1u48hp3ZQAcQTX
	gnbnN+Tcd2rJnR99ndPJk7lO30X4IIaCS3sosU4WZuwD5fk8+dguNU6z5w8kGipeILtA9JHm2ZV
	dSnOsXjDfLmUDsDPgks2wLCfFI1bwJS+s77q0K9XfKWL+Fd1ro22zIyBB7c9k3JIHjHVXJH7Amg
	e38
X-Received: by 2002:a05:6820:1899:b0:71a:fec1:da41 with SMTP id 006d021491bc7-72ecad222e9mr1850713eaf.37.1797730032971;
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:25 -0700
Subject: [PATCH v6 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-16-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 71761f549de2..9ca4d32db6f2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -973,6 +975,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -983,6 +986,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1094,15 +1098,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1117,8 +1119,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0


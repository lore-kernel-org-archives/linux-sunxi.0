Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379433;
	b=vOJUKcrMjKxXxvpbjf1oGpfE4KSfSJfgoocxE5LAt6j1cWBuTwpXBAagViFZxpKHdGJ+
	 G0uf+IHrljEkJU5ycyqyqIAdAltWAmON7bwfXt3TOMj5mRclcGhXhbRUnQ9CmheB9Hm5F
	 n65DJ8+BfCuf6/PRUWhkTN9BRGS5x13zw43FTlV9alW9WbZcC579fzHr/2cP9EbtIDaPs
	 CifcVdEsd71frmYJvIPmAw0znQzRYdyk+Ny+rOYUs2btRt0x5n1NMXs7HD6K3dOCKud31
	 3/kCs+xJ/yKcdTHot+NI+9N72Y3sD484OZBf3MbSID46JHek8+LyzpWW6ZwOzyRAcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
	b=wdm8SzZhsnt9nZ5/fzWAAF1fN2gToOX4IGq4t1AYF1j0xk0mZqcjKc+pokNaPNy5KxJw
	 0UquFf9JVJs/ixeUVoo8CEfsvZavKky7hqS95V/5A+YkC1tuz5YziJvqJjT/LVXtcW5Ob
	 0uFOGjB1YsQYJDDoXFTBVdvxn4XAAM5iuu/LKjGKvaivpNfKHgkRElTD5rMNab5wMaki/
	 HhBTPi/KoBqObRtgEWRgL0kc/lHExi73sDitBy8O6QcuWaoJcMuWzAU6tGY4C8Qa3Fc97
	 yQ6vraMa9CO1LeGqJdbL2gYG2R9/DCZ2WTGA3/xkZAzi7X01OQCxAnx41wyqEqzWHyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTmmZLZd;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2B7606A322
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTmmZLZd
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-847ac7ccd85so1286170a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379431; x=1797984231; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=PTmmZLZdT2oJTbISD62x+4+tlQCUtM1m6DOgd1ytPZtJZTJFOdOvJZVClsqIayGDDj
         kKbvSSZm3lVh/NKT2TxoC1Y0J5/sKGlbmupZlBtYfbj1/Jf+AeAGd23o6kWL4kVidCX0
         uaDGutjuEyp6Q6ul351e1tkrXzx7u9R9/dJJDtXAsuj4GQ7oIVqNkbT6dTJj6zSm9cTy
         /xWrBqQvaqqaYTtsAeY44LdJ0/DoHaI4BS58hDyWnahhvUt+RvPxKgqeZbTHl7FpazrG
         Tm1N72wBymtwM+MD28zDy+joojP3RqsAqzWRVhmKalMz2mPyFzKFqOtLhvOb/m1xpuBN
         /sGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379431; x=1797984231;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=jz896gPrgRmX1dCzGn4dywbyXkkfVYxcoa40VgaN78Zaw/JvEBRuXB+b5kwwTJFAvX
         5rGoBMBy/6xmePJr/uAlRVzOeQp4Z7PpVcl+K7CmD0HBGv/73VK4V48cBTTho800DMt5
         l+HinbOhXHSS7YR7hC/I6cm+CMUGtDnU5FRzIPeYgnFN//16ju+gIfHQd5YahC/W6Vo1
         F222KOTu+wJd37/ad6xDAoAY1wBF25eDN2GZl8+93KhjuEH47mbsaRRHg3g9pFGBDn9a
         FcREXRox8mm0U+8vDmFt4w6efXlc3JyBURhBhBPzSLsgfWx9XjJlRMbtAymp4T4tM477
         PrdQ==
X-Forwarded-Encrypted: i=1; AL+hErF5xI1UyeuFnU9fzlo7vo9zbXSdrwaCO+o4f7jkZFDeGYM4nDd6wHmaOVKsgUJNoAofPlh/XltSa0DNXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDwn1HsAvC3+ceip8SM0ejQKqtyCjqTUHUKftWx95nm3dkMukk
	3TEdep3t6WzLyH+DO6JCSKAXoFpfC+jfRk2Y6KJl/ipc+pSRvuWWy/iN
X-Gm-Gg: AZFdTZdWlQfowRfLHGTcbLvuMCXvmJ0zv1leQi/qx5ImhZOrNQBP69uddPL32IEjZ/I
	0g0ZRvY/vZg6jtjerlbGx7ILGu01BZ37a7hRaMlWteQ+Wj/XsLz+QYKCzChuiJO5iz91hfqDeIS
	YPWPDpic7SrY12Bmcap6DzvXIKbhE1hg3abqwizdefTLvHwCri9UBKznlIq8GigwaBvd2Sgpi5P
	UhzGxUiTvW9xAj+vR10mxXUyHS4r7ECabvXR3783zz1kwlzUjmW75zhj6Z0D6GdWQi4/5SvGKUT
	Czi9nqxvkI8IpUlN1ImaoO5+zXicTfodJs+L1HLkbfoinbhitel7avYOUcMdK2BR6Kl3McIQg2o
	eysGVIc7IddZbSPDSyZydP1GCcM7+SngWHqLq9MRiLaycK283iES8KBlnspCLQPggiyeQrVRn0M
	sGKk6EeAVZfDKLnLt0L4t1S3mo10EXfbR5/OQ+mlfXVMZ2r4BxUOO9LgvdOcKJQPuOtcUliSHkT
	Eup1JoAnMCZWbGzLQdNKJVknZIWHjdCa/l5vuc8PyWdPBAi2UqoBzRhlx1a2P443JbnkypjCDO0
	zOkHGfb2SEnPvOKIKBle8hv3+u+3980LoyMACdrbTwLdE3hVdpmKEYKKkr2S3RURh1k2qkJ/ZGi
	sV/+ynkIjuNh+u0SxVKEqhK1q/KGmSeTZC5PwkQJLvSddpk4PuY1nhquldgWDFDFzNHYVLjZ/vP
	F+iVzsnDvnrijdG3P8N0soVjYXFmrgiHqfOsWQ6AW/WylbwzCTPXV5tMhmjk5YYFS9nhJYeM92O
	9A=
X-Received: by 2002:a05:6830:3488:b0:862:a48e:24c8 with SMTP id 46e09a7af769-866196e6738mr1195704a34.14.1797379431254;
        Tue, 15 Dec 2026 16:03:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:15 -0700
Subject: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com>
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
index 0f71bba0cc4a..bac82b2bc527 100644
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
@@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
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
@@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0


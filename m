Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379421;
	b=oyi+/sZ5z8/mFQJBTeFQkgVhb6D1ou1a2CyXhGaSUA1VRG8SwFNDxjA42ZxziFMj/OuN
	 SabNBko6Ybw5LsLF4/Ci72RHQxlT+m27JskgiKgybkK8eSUwvTwBCchq3gB29cfssN4wy
	 swwEY8MbhPKbqf+Sn/6dyEliey/2Hx/swr+adtbKaNhAi/wZBsLHGiRqoeFIVq7Wxjp/1
	 sZ9+BsSBHpO3G3xX55Ie4E+Rm+q6Fzs2+6I0tistTF1pRbu/UkgSGbckdyK/h90x5MVnZ
	 I8hzH1F6h9ueSFVjckSimxZiKW/jBXDq6RWh/qwupH1RF+TuFou7V1EgmA7E1n+6hSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
	b=XV3XzqQeRfu3LiDCPoEstPOaocRmgCw41pubE736S7PQF3KifQ11n4VggXtudmtsyFFp
	 oqYYSCDm/MSKaa/qmHQ0eUvpp322x8xMfrlq5Lh4rqQoNOA/NNqoj/Y5+l+jwR/PnxrPH
	 sgp4upCm9JxB4u8yNl3hj0CSxMuYnXYR1m6gzw6EUXnN5L6bs6Hecovt6I6FyXVCtEb2V
	 GGbo2gtAwOeA6g/tSwsYNmjX9QAce2ZfyjKsq5qU3IB9kux7G0tDpS83dFQlpYn0DdrKF
	 O6CO+Et2C2zkLOwbmQwdNlq3pQz+GpbdPV7OhwFlsCmZkf5zQ+0CPwPRBJL8hnT5GIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vd4Pz4Px;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DD260A261B
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DD260A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vd4Pz4Px
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86473d9d91eso677879a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379420; x=1797984220; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=vd4Pz4PxI7E1CDM/YoP4QUy9F+FSAewtQz9SUhVguqGc0tho5MLWA8zioueFbEHQBY
         8I9PaWUEMr50xoqjlwayaktImp6PtK+TS9LRsT/fTHJB7nlAavYxFjsWm5KxKfT9IXHf
         f17AahkOggDQmRZ8oY0BLdipu4wHTRycqQn2ckhOamksCfyufG7+702+NiiZf07BMwqc
         mrv0v3ZvjEa3K7slFdqKqMI9UKJhRfX8ohi3V3pVag5pGdNSDYfdFH2OE6aRWpZAdiBM
         VkNEstGaX7gpuFYgmma2Eh802MSorVavhbauXJOg+7FW3jjH53VeNeTP9uAE1vr0kqls
         fXDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379420; x=1797984220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=WIwAPkROwcdLZYhua8/0IHzu/MVQ7NyG763XkAYcXRq0woVMqqQt5VHCkxF9cCOXS2
         tpOf/HBfKbhLJC2kzCoWS33QId+SIk322WQaCM3qW2l513XkhNvWthXhSO+uRSW9GjVx
         wo8juBn/2wLxSWLHds1NmmKCp+fr5aGb29fOlFKK9Tn5mZDcEODT6gnm6+BUmAXEr127
         RmU+7Oe9mOrUypajQA3fSnJfXRpjwpCgJnXTosHbDJzgOSW2SUPHOWLTIjSQmrpEf5tQ
         YLXJ/UyxRMgeVxfTscpHeemiaA3Fu+aF1GQh7qEJD5t1nFf4IWRZ03TMmkT9Zzhtyk+X
         MJNg==
X-Forwarded-Encrypted: i=1; AL+hErGeGHiGBkSuUDiKKQsdIEoNF0ZOoBXAZ8HPM1SqI1qUp7zlLUrgkEzSVAsS0oU+zXMH1UKGshcSfVrKiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPVZS5CFMCIE2A790gwXiGs77bkQgKjb1vo8/2q2bxBBC1reUL
	tJ6+lpCEUlqz9gwzz7MqfKQ9QkVkVQMQgyaLZFGPWmSyZ2ddfsDlmWAn
X-Gm-Gg: AZFdTZfA4qmxs6GCYF4qhv+cYQtV675UfEzYDpaL4UuEdujfeNfrPV/pxjjRSsfXpEO
	X1m5eMwxZZNPQauwJWvh6mgz4FxY1LFubAe+bCGS+il76FY+6AlSff0033/uBjnyjDl0tZZHakS
	/67ZFDM/U+VQVLRzFb4jqZR64fDwY+DVmmMe7Z8iPxyolZiwy2aGEZ+PuIeq9r7FA19vKKPgV1r
	fbJpqpmW5ga9B+LGjl4av9qglOlgeZC+sjko0IR7Eldb6VaBig8lDHaaUIm7Q/0VwL0U0Uz0i7R
	UEutpcnzX5DQ1WubOXdo1Av25HhRy+7Jw/3E9pGmk3NxSQsYlbUs1bhC3/b/vEmQBZMuaC8N2iv
	x7WmmLMcY6+p9+P4Joe6+epwY+YrS1q97aNTLo0fG7O/aunh9MCe8ginEW5ldGUxUH7N7Ivh1Gw
	Jyr8z35hdnv5LUgvg4v8pHp7J6PXV6frU6k6pG4UJdE8HmxeWfJRm2XHSXwmcELSVGVvTQ7NHPB
	oyxKuPoFBHCgN1YJrJKUIK1kEXkG19DcSIjYuEuWRVfoOPYhFlVjwRT8qN7oFVaxaLtOvd/gJmy
	OQ/q3M7dKZ/99Bgk6ZiVZ4XqpHSS2KReZ6a5xUwOqYh1NS2Y4VckyW8Jm6IEHBgrJdrqcpFV93f
	n2hSY6C3UhgmMyuaR2xMlHJtyhbSwjufgs5DkDZc4/l5ofPkvgUidc1i4QJw76S21BAGs2ewpMI
	eZAXSSejYv2ChBbmPqkncuylovdPGwFzRxLjU9CkP7KCOYmduwcrUO139f4w11CAh84oBk1k/bj
	8TUv2FiXHYbO2ub6mJNkmzp
X-Received: by 2002:a05:6820:569b:b0:71d:a6cf:9db9 with SMTP id 006d021491bc7-71ff41eed1emr316139eaf.43.1797379419852;
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:07 -0700
Subject: [PATCH v5 08/16] dmaengine: sun6i: serialize allocator shutdown
 with channel startup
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-8-71b695390a7b@gmail.com>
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

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Check the flag under that lock both when queueing
the allocator and before it starts more work. Drop the lock before
waiting for the IRQ handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index c30e244e50ea..18a256972a67 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -223,7 +223,7 @@ struct sun6i_dma_dev {
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
-	atomic_t		tasklet_shutdown;
+	bool			tasklet_shutdown;
 	struct list_head	pending;
 	struct dma_pool		*pool;
 	struct sun6i_pchan	*pchans;
@@ -520,6 +520,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	return 0;
 }
 
+static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
+{
+	lockdep_assert_held(&sdev->lock);
+
+	if (!sdev->tasklet_shutdown)
+		tasklet_schedule(&sdev->task);
+}
+
 static void sun6i_dma_tasklet(struct tasklet_struct *t)
 {
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
@@ -528,6 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -615,8 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1061,7 +1073,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1110,14 +1122,15 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
 	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0


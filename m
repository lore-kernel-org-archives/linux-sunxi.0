Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730023;
	b=w3XUDx2YQzh2wkSQFu00BSdBxjXWPo3OKwQx2X/Sra8mkF9VjPQnGlCFPEu7MCEBNkp+
	 8KBvBFndDjlW+lFPvfjQrL2UL6UxiXZ3NgFRrHiEtiMm7GvQEug+GXPH8vqR+bQTX1OVt
	 Lq5hlGb0RvS9PQqQ89ymaDWtws2gJRtG5NZD6PSAczcWbkurvEXXdNWf0umRcOebWemYE
	 ZvTFp5zDkFFXP/JTteOr+q3BFDqGtDau6/McEN/ZZewftpqYswd5exTNeh0L8dbf5cX0V
	 zw4GxWRxP4eD38bNtwam9ecFWWRVd+whbX31cqZGURhOmEkf461fWUc4XSrhtjtNcZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
	b=vqS05BshKYrPCi41Z8vQDL0DuCJo5GnN7igDYw0IEDD2ZDzJhbPkAvo2g+cU0MK8/4XR
	 0VOPwng4eV4hcYtlHfPxhqZRXbqSrgrTudfCWDGKtuymLHaTd2u+oL1faH8R051eCtBeM
	 w3afzZEk381HnaWsNXYAUQi8mv9ZND80VA6PiPQMwrlud0KSnzn5A9HBBdQu/A5u/7+Ym
	 errlI+NRFOnZagbhK2YxNNk5pl4kRmvOYvhvKTjCFWd782E+lhCGlMEtPbuZNjSuW4n2r
	 a4TqToswg1G54BcPIZVwWhpR9OyY/eqnBJE/E1MeFiHEeukZtaAqYbuQ7mv+Zku05jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTnzCtT0;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A1E606A6AA
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A1E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTnzCtT0
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-702fd86d674so2855859eaf.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730022; x=1798334822; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=kTnzCtT0SFs2z+/kpRG4ArobIs7NKq1yYW6UgfpqDBOVqW2a/UTA/pvsM4BvEV6V/U
         8q5Ao3mT9GhlsnJ/C6/fAbACmDwxddDMkXAjDtNrxDENso3T39J1WRuYo2fwJlFXmJ8H
         +Zs9HZ/Eu8A8jjgJZCvhId7gLx/r+4Hg1aZ/4rQfPXBWXP2erKKRKxmM+RFC/7buiJUU
         bC2bz9WSJ++QUHvVE6imlsj/Kei7KlcnGHl9A8C/Vhimh+yckZdXYKVo4LnquM0Hj4eO
         ubI/qELrM/ies0p3f3uxFeAN7ZzIxLkAJJG5jQTQnqUIK4fI4b6Y/SgXRc7hDkGwG1Dd
         zFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730022; x=1798334822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=Uf0Rn4CzZKlY5U6WKVZUUyjEj+ZZ8Jc1hw6OaQdelwmVxi/wGgP/IDQjy075cDr4bs
         zPs1d80mlKGDZAxfHVbjqIgkFyu76jhOBldo6VtKpPvKXRkR/371m+lFBHR09KpBQqNg
         1DULzYG0GuK55+5vFDRrj9za2SFXhRu1wstsFv3dyRqw5Kdde58E0H5caefb5t4mWY6+
         xSwLe5iG4dAZTzmhMOEQDh8nDe0swVzPnJbrCjZX97nMpohJrMmP2FMhE28tTQD3DHRJ
         1sp/H2rxRfChlmVdAb1q19Evs+YOVm3+XmPZNdbY2UdDzKf255NqKcH1jEK+ADAXb86f
         236A==
X-Forwarded-Encrypted: i=1; AL+hErGmvy1Z5XMyQ4rPMoCHQXqWVlWgRv0Y7jNd7Q+ulJFWRN6RkC5t3sit5AMJAcn1rYioxNiqiIt08Oco+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1x8zNPg0kQ3BKF1Bc7At9t5T4VUp3vE5qcmn6xiIMkyFh6wMM
	QO10YXjsjk0S9cne58CnD2Vr7+OqTIva7tN+16Y3fRNywVZksutVGvYN
X-Gm-Gg: AZFdTZfWLjR0WRvRSJSX9RGcRnfjwGCv+OXwsEZt+ymxKWiwj9QeEUhNJAqA1Ic+YjR
	/MIGrVMh+RS9eNVY5HTtEkT/vVblBLvbVzt7bfnqBBd3IEufBpvvlpGvrVmdPmZuk9KmI1Z933C
	fhN9mE0CAto3Doa7Bf9nRFvs4tmNdcCTh4yil4dHMThw8bMPhZz4zEdMf+7sgni88POnUt6Vnvp
	tPB8ElhJRBkJKW9EliySsDtAiLKgKH2/kipr+Gakcs8EOnIYeyW2j7s1NCW6aOAE1AjkE3sJu8I
	Oz2V9RnSj9v1OfpuxMqQRngBJcJHSFz7JvlmVOuKOtjA23Tl9aZHzzO2w2F1TbbKVy94EQHv2kK
	O7kn4lENS/nJ0Mga30cvpaaqUZJDxuduBeDApanI+T+/SJj3aZrN329aRjTF9rEToJpWWu5m1eV
	i9Qwvvtw3z8uUcQiafvZF4N9YH1anNcY+XWT8TUMg7sYKtJHiRYLiS2KAnk4Pb29l819Tbs8G8h
	elYMtzUIt03W3Ff0OiaTkVOSSpANznI4waDE72x3lsr3zpurYjgvyyLOtvv02NXL3VbbfHC06Oy
	WdLS5kCNDecUHWfvEuodIQ4iAFkA6GDLEyhfYnd6r8rEEO7Bzt0A+d82GbosqYSmixwdXXi4PtV
	1CZbt52GL8pPUiQuj911y38nVrRVNrhcvOMUQLhocvvM/u36/1qKSzesDxy9fFK90qXJGxIMK63
	GzA4lruWwYOfsZVA9VwhT0baoyJI2oVw8FlFSNjU5Mgqe1bwtPwsiVBbEeVRzF0QcejXJ2k7hIO
	0Bg
X-Received: by 2002:a05:6820:2d85:20b0:724:ade3:960d with SMTP id 006d021491bc7-72ec7f9bf87mr1674574eaf.46.1797730022300;
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:16 -0700
Subject: [PATCH v6 07/16] dmaengine: sun6i: serialize allocator shutdown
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-7-46216713522a@gmail.com>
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

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Mask only banks covering configured channels,
keeping the existing upper bound. For example, the eight channels on
A64 need only the first interrupt enable register.

Check the flag under that lock both when queueing the allocator and
before it starts more work. Drop the lock before waiting for the IRQ
handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cd5ab3524891..bb867ddc7175 100644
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
@@ -526,6 +526,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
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
@@ -534,6 +542,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -622,8 +635,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1068,7 +1080,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1117,14 +1129,17 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	u32 max_banks = DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg;
+	u32 banks = min(sun6i_dma_irq_banks(sdev), max_banks);
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
-	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
+	for (i = 0; i < banks; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764108;
	b=4w+y90gkDZJtnxjsc8RxYkTW6amTLyztE+40x/iF3RntMpBzw7LTBMJZl5xUEZTH3Z9d
	 DHCELLIOgNM1Dm5hOhuSPZk0q6AWJAJoIWugygjiO0ZTmctvrcN0A7XQwCmW7orIVlXkb
	 sqxVgwdfEGIL1kqekvuaBgh2WcCO4oRzFVEIrtLgDokTLa5NUoIRbVYxLI4E8YNtxKvlV
	 qtViO6uyqhSCilrGOmgKBCW52obs/6NNDZxtcJOo5fsUCyPHQuuvZ0/6uHMBIUtZgs77S
	 zMCQMNnyOxlE2vJc4vOmLuOKw1wBZVhPN4Ny7QtblUrMAYsVKBTQ+NUizRz0h1lC9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
	b=cqKz46KiV/zALZ42ddnmiepsHCiReoSStMDZAXFGbNBvXVMve1jnEJISi8l1/yhvMYN9
	 Otz7a3pxM6tEGETQZyWWH0TmusscNKc0o7gqaWsAzQEot2UDUiyzXfGFsIv8uwOj7uRV1
	 izoFrBSymTdDHUasySZlX7fyyAinqJiVd/mAB5RfOCgygNfV2Tw2mnwTD0sQib4Lr7ZU6
	 7U7cqWwwPFuLgYR1OzxDnFNjLwK/jxpUJQWkBkwLBM9DL/Kc45eo9x51/eFi5bbLj1S59
	 kzn8mnXWThhbfXNdkYJF59pSIbgsB/SFtc3jrQTzff47xcBYtHFHVNpSY2rk/nPH0NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE85QGQR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99677606A334
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99677606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE85QGQR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso17149255e9.0
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764106; x=1798368906; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
        b=SE85QGQRx8djY/WdW3zDKhM0f/gIcGDIR6l9LtDebtqCxHm9H+UPkzvrkXZrXVxETc
         oi1RTCqyp90ZwonwovCg/Blqk5xB7SDvK1qY+VfO8aykgsJFXWyKmzUswWxtzgv5U8QM
         g2J+NBhN6ZjStYJCgfp8nY0Hva2yimadvZj3KT4k8ekqkYkhb77T1muF0You/AJrtk7a
         jKzJsA0uOpdoDhz9DF338m0+k1ncOd97Q9dcrixUwOF0yIk9pb+9K9FhNDuyFPhVdQIu
         0vRdSoTqED1P7ey213lYDdO79qzioKdfT3assIUpIcMSjqsx8DnT2lkG5LUBgz135frf
         r1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764106; x=1798368906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMxjfPxNTKr7PrNOpvfmQlO3VUju8RUVBfcQ/mlHt/8=;
        b=qFqXzuUHoMhfQ33UwQZwaWKoNLNG0nSKjU3Vi8aytReZwyDSo5JwT1SuuLVae/ucQ/
         +xU2W7vs1KA44FTQmJBBqqcWUIvjMtjdLIoSmrO/46+UY4cGLbC61dFjB4RqOopiJkqi
         jiO1CiOq9jQOsqNpjHMCT/rop8yazBAgLKhTIlOj7xY92MOVGVPjfpIGrFsXshrMQoxw
         tgZRc8qNLgAPqIK6Q51UX1s0pxBf/mmPc0kE6Az2lhsnkpTtaclTC3i8Zt+0cgGUbkio
         UDmynMvFZL47AJsYN0vAL4Q3Es+uBiFD27tGD3v2ynYEertS5U+X75m9LZg3LfmgbgOV
         EEAg==
X-Forwarded-Encrypted: i=1; AL+hErFpa3KHAhSzC30cnVH+xqDzpoNHSPnwN1fUCkyQr8RNIyPNOHXMGB+Y/0DYhKObKZFcLKMkiBwt8WHhWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEIEpO0Sfznq2ocAt6CRSIFsaRh2egz7yTFGPkKvgM7dx37XK+A
	nbEVp9+3xpt7q/hHyrnJ3w4/a1KgahTuLSKqd0BVfSkju6AiTKT0uFfh
X-Gm-Gg: AZFdTZdJN+8Ao/F1h2/St/WcJvuWMd446Drma/cXQMz1GBupA+Ysz3oGbUcnXIuZI/p
	NBMscpaKzFV7FBMM9Zxsnide5by+ALjvpxiLfeZrFHuFKUIcrB5ClkkGsJpqGc6f5GFKW2mRV/0
	j8LyrcLlLC1C8xGo8zVHJKFZcdQh4Jf5M2XFtN26BiNGTsIf0UO9qhOvnctPpT/powI15n3rphr
	7TalmwD3SVfK2FBmA07cWvh/CtRYI3/beEZ6C6f9PGbbCH4f7NsyaVDa2WJwy4S4gK04Rqe6kAE
	yfTRmWCI6kYQkiWpbkfNMG0F9J50/Oc1tkcgAdof0JtJgv6rKp2RWnh9OUFiFrGQMx0DmVgIvrq
	/KqF9fDtXyt40fGSrlxPnVE3ryhR0xGzSh0co57reTfzjtOMIiEsCVKqAd0a4YtmeiYiKdA2ksb
	enKee9AU8bv5KFb5T60YKd/3dfvdQx6pdKa7n1ELJ8sOP6F+ngKP4UorH6Zl+lxiG6VEFqjTuXA
	O0VWSYIEl3cQ3U0wY0eJn0qzREFObSHRGTpzvgZGLN6kEZh4zuvveAij7+7zusswfHrfOTxZdUG
	H+qnsndPh/3vv7MLBf8BrYA2Maq0860Res5fFAY4VTjg7T1+EeBuVv7nQA+x6NT51gOD0uOV
X-Received: by 2002:a05:600c:6dd6:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdade4813dmr86925805e9.7.1797764105894;
        Sun, 20 Dec 2026 02:55:05 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v3 2/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 11:55:01 +0100
Message-ID: <20261220105501.3650171-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver has no PM callbacks. If the interface is up during a system
suspend, the controller stays on the bus and keeps acknowledging
frames, and nothing stops the network queue.

Add suspend and resume callbacks. On suspend:
- disable the IRQ and cancel a pending bus-off restart;
- detach the device and wait for a running xmit to end;
- put the controller in reset mode, so it leaves the bus;
- pulse its reset line. Reset mode keeps a pending TX request and the
  error counters, and on resume they would raise stale TX done and
  error interrupts;
- drop the frame still waiting in the TX buffer, and count it as
  dropped.

The clock stays on and the reset is released during the sleep, as for
an interface that is up. So the error counters can still be read.

On resume, start the controller again with the same bit timing. A
controller that was bus-off stays bus-off: it waits for a restart, as
before the suspend. If the controller doesn't start, it stays in reset
mode with the queue stopped, until the interface goes down and up.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- keep the clock on and the reset released during the sleep: resume
  can't fail on them, and the error counters stay readable. Drop the
  netif_device_present() check (Sashiko review)
- pulse the reset on suspend: reset mode alone keeps a pending TX
  request and the error counters, which raised a stale TX done and
  error interrupts on resume (Sashiko review)
- keep the queue stopped when the controller doesn't run after resume:
  failed start or bus-off (Sashiko review)
- call can_bus_off() after the device is attached (Sashiko review)

Changes v1 -> v2:
- use can_flush_echo_skb(), so the dropped frame is counted
  [Marc Kleine-Budde]
- on suspend, disable the IRQ, cancel restart_work and use
  netif_tx_disable(), like close does (Sashiko review)
- drop netif_start_queue() after netif_device_attach(): attach
  already wakes the queue (Sashiko review)
- keep a bus-off controller bus-off across a suspend: resume calls
  can_bus_off() again, so a manual or automatic restart still works
  (Sashiko review)
- don't read the error counters while the system sleeps (Sashiko
  review)
- if the controller doesn't start on resume, put it back in reset mode
  and keep its clock on, so a later close stays balanced (Sashiko
  review)

 drivers/net/can/sun4i_can.c | 67 +++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..2879927aac210 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -911,10 +911,77 @@ static int sun4ican_probe(struct platform_device *pdev)
 	return err;
 }
 
+static int sun4ican_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+
+	if (!netif_running(dev))
+		return 0;
+
+	disable_irq(dev->irq);
+	cancel_delayed_work_sync(&priv->can.restart_work);
+	netif_device_detach(dev);
+	netif_tx_disable(dev);
+
+	sun4i_can_stop(dev);
+
+	/* Reset mode keeps a TX request and the error counters: reset the
+	 * controller, so it starts clean on resume. The frame is lost.
+	 */
+	reset_control_assert(priv->reset);
+	reset_control_deassert(priv->reset);
+	can_flush_echo_skb(dev);
+
+	priv->can.state = CAN_STATE_SLEEPING;
+
+	return 0;
+}
+
+static int sun4ican_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+	bool bus_off = !netif_carrier_ok(dev);
+	int err = 0;
+
+	if (!netif_running(dev))
+		return 0;
+
+	if (bus_off) {
+		/* Bus-off before the suspend: wait for a restart again */
+		priv->can.state = CAN_STATE_BUS_OFF;
+	} else {
+		err = sun4i_can_start(dev);
+		if (err) {
+			netdev_err(dev, "could not start CAN peripheral\n");
+			sun4i_can_stop(dev);
+		}
+	}
+
+	enable_irq(dev->irq);
+
+	/* Without a running controller, keep the queue stopped */
+	netif_tx_lock_bh(dev);
+	netif_device_attach(dev);
+	if (bus_off || err)
+		netif_stop_queue(dev);
+	netif_tx_unlock_bh(dev);
+
+	if (bus_off)
+		can_bus_off(dev);
+
+	return err;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(sun4ican_pm_ops, sun4ican_suspend,
+				sun4ican_resume);
+
 static struct platform_driver sun4i_can_driver = {
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = sun4ican_of_match,
+		.pm = pm_sleep_ptr(&sun4ican_pm_ops),
 	},
 	.probe = sun4ican_probe,
 	.remove = sun4ican_remove,
-- 
2.53.0


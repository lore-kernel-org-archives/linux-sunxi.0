Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756273;
	b=5cLGII5cp3r/uFSQDd+0aU+ZqnwZ3c3DuSt27/UyEjymtBQT9Dhj9dXO/V9n51x7ny5B
	 n5s/Uz3D+mjFY8Cntc1ljBH5dlhkXMhXcvLHmky8Ae8kyWPesaTKQLxj/GMLFAJLnzB6w
	 jf5LEMpg1evQb1aq1L4wJNqybT6DffUGdgcoKy13/scZVh84nH0113NI1viCeWOrMzFL1
	 2rtkvDjNFfq7zKdR5WQLro6CcrJdQdjBlLqA6whLVMgTX7Pl3PQjLlLTkEC5FOtOYEzFa
	 7rWPGAjTgUNz6qP/dBuK7wXhK/bsmqfdb7V4eJdBJ6wrleUGcUfOpv8lDmkzVLiS8oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
	b=MpbYKVrRrIJJPhcKaet361CgiBcdhfWik8rRWvwTi/EKojXg2VwwjYQIlSGr2arsxlNC
	 gtrjGguv5+7dJnckMvTSPTWpoPxs90MdORkBiZJYsgPpJP2ShxaZRDA1TUU+dyQ1zx8D7
	 K1kXA0ZBtoQMgghBUJRxQUWfs4GzSvvkEtTdUnv0doi7o41Ws8ALcaKHUjZYw9ZhxzIPl
	 Z/U2gdcZ3Jpw6R7sRsB3SHm7JnTPuRZLk4QrE5yNC5thkTcmRHjbFZmmUfxr5JeKAwo2i
	 PX10x0Cp1ofS+V1uNvcDBNVht2PtpXCdbw5urGb62TlSo3yrWyOEWaU8rdIkAoL2i2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNz2LRpY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17C5606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 08:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNz2LRpY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso534661f8f.0
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 00:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756271; x=1798361071; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
        b=HNz2LRpY3q+xxvkkVRayaIAAqOCQ8j4Sxbld+aXmEwknFn9CBEpLOmQqkVt0kG1cU9
         +4mcBugk/Lqsm6h0fpGxVTZqiBziDu7RGWuHJ2yJ4GaxPjtFe2vZVWJa+WAyJ0E2L6iA
         6P1nQY6rOF8/dw6zYlSqKxlIM07kfrQjyv24SJbhnUR7QcUw8TwHkJz2F5j5VHdrO29f
         TaMFO4jjrC7qNLzQY4uzNY4eKBex0IdrjS1v7DeTsRVl4BA+Rz3BsNDefxIPpC7+ozij
         8EB8523OxA5NKnGfjbLqhq9dgZJJrlh4wBE6uLiLwrVVIf8PY7g5XQMcJWFPtT/F+fQC
         Xtcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756271; x=1798361071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3PJ/CpQxcZTS8gjlNeRst+dxWGMZvJQl5TXopqvUJ2o=;
        b=Lh6eyr8yJ6GchNBGq65M+P3V6dHRlu6JPPzgRJ1b57EYwai8oGZP7oVZ/QEOgwYDaS
         jFmBYmdBV8Q55+OFnfvsDy0VvxKk7jA/hk+8nzyoBrKExUPK34vBDQ+U8GNCE3disDF0
         HU2OGcIH4UT8hHJUWYCQ93zptrmvslCgJ+KrnGSZJXh3WhfGJbNI1H8ksli0D7qDMjnn
         qoyKyfjKaHNdGO+SLCqGmwxkEZS8ZfcIK9JNaxGAWQjQ8gG83w/dwSexLlt7NxKs6Qqd
         eJhHiSi7+RpJk5W+5v7YqmazUK/lQT2CJnU+e724QQsenw2xQtFUQmYrxcH6giyBDYSa
         4U8Q==
X-Forwarded-Encrypted: i=1; AL+hErGLeD1fYITC/VUwM2r0zMeRD1qr9Qa1L+KO5Qr1Rb7DrdHpASt+Az5XjI4XkW1hcfW2JaaTmgtEwpHF4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvAuTF3IwHpUiaD2WeGuhPQJoO+e2iMAJiH5eHLBUT9nMy+gqN
	3h8CrEvmEKINPn4V/xf5zG7OFvfl2F7/o+ZTEaIG0Xo4PcvMRahBytem
X-Gm-Gg: AZFdTZeBYoZmc3KEoNrsyMO+dUqLSO/9S+VAMWHvTN0MkHsAsP25yStzm5a6T5Bvr6G
	eOIfXfIcjWO/Yb0AkXWKIP2xLy9tFos4KZCt2u5mZ/azeC41QAEY3NwFeO0bAyKmrUeue5LlfHc
	DJjJ+frmdCybhwPPjT+OWucO2NOw8qNOTGdzpwr9LEjqXaRBxiDQv028cYLP0M1ejSZVBH85S98
	p9uubruPQD5EpfAIHQo227ZAD/mBN748yNSsU4/2ldaSQHYsadqiwluUHT6NjF923SVH0Q991Z5
	fn1e4rOTTyRTs1qWcw06FN5ssgoy7Sc59QfSYDRS/vBJBOsfTfxhEX+174OB8u0XUKkkxhuub7l
	4HzqOpWhUM2vBPW3FfaEjJZCP5FAKRTv5GLmiVVGOXf8YAvkL0e2Tz/EUD1LkVnP8pzHZSeZK8V
	ZwdwcsOLa5bWn2Mojc1WZa0J+avOUETWjvY7GwsTXivNZCTjyJXVuK3ZRif+rjm79yRMfhkw2w8
	xB6hCd1f6tYPJiXFDrO8+q5my2oJ9yenGuxrVm2JNBwUwMt9+hGYCuxnJc8AjwgV5ylLODu+cGd
	Lrm2sWIeuz1TMMQQx9OHmqPcOxCdmcR6/6ooZoK2HjRqUjMq7PhG1d5Eg47ywbHsdXkgMsgA
X-Received: by 2002:a05:6000:3c8:b0:492:820d:1e with SMTP id ffacd0b85a97d-4eee3104f37mr6474996f8f.11.1797756271241;
        Sun, 20 Dec 2026 00:44:31 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:30 -0800 (PST)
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
Subject: [PATCH can-next v2 2/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 09:44:26 +0100
Message-ID: <20261220084426.3333841-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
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
suspend, the controller keeps running with its clock on, and nothing
stops the network queue.

Add suspend and resume callbacks. On suspend:
- disable the IRQ and cancel a pending bus-off restart;
- detach the device and wait for a running xmit to end;
- put the controller in reset mode, gate its clock and assert its
  reset;
- drop a frame still waiting in the TX buffer, and count it as
  dropped.

On resume, release the reset, enable the clock and start the
controller again with the same bit timing. A controller that was
bus-off stays bus-off: it waits for a restart, as before the suspend.

An interface that is down is left alone: it is already off.

While the system sleeps, the controller is in reset: don't read its
error counters then.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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

 drivers/net/can/sun4i_can.c | 73 +++++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..aafc9108d0b63 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -312,6 +312,10 @@ static int sun4ican_get_berr_counter(const struct net_device *dev,
 	u32 errors;
 	int err;
 
+	/* The controller is off during a system sleep */
+	if (!netif_device_present(dev))
+		return -ENODEV;
+
 	err = clk_prepare_enable(priv->clk);
 	if (err) {
 		netdev_err(dev, "could not enable clock\n");
@@ -911,10 +915,79 @@ static int sun4ican_probe(struct platform_device *pdev)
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
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	/* A frame still in the TX buffer is lost */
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
+	int err;
+
+	if (!netif_running(dev))
+		return 0;
+
+	err = reset_control_deassert(priv->reset);
+	if (err) {
+		netdev_err(dev, "could not deassert CAN reset\n");
+		return err;
+	}
+
+	err = clk_prepare_enable(priv->clk);
+	if (err) {
+		netdev_err(dev, "could not enable CAN peripheral clock\n");
+		reset_control_assert(priv->reset);
+		return err;
+	}
+
+	if (netif_carrier_ok(dev)) {
+		err = sun4i_can_start(dev);
+		if (err) {
+			netdev_err(dev, "could not start CAN peripheral\n");
+			sun4i_can_stop(dev);
+		}
+	} else {
+		/* Bus-off before the suspend: wait for a restart again */
+		priv->can.state = CAN_STATE_BUS_OFF;
+		can_bus_off(dev);
+	}
+
+	enable_irq(dev->irq);
+	netif_device_attach(dev);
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


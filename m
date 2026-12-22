Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937035;
	b=aoGFOqmS+YrXJsovxPzPirgao+XCX2pwrZTdV09jMOGsdJpwNIhqjISaXIOfiQKWNIMN
	 p4j1Mff+hUybdXRETQPIayJcr8w+LoXNK2eAmDPbSYadxIfYYuWEhD8jSr5f3kZ1itvgO
	 S9ohvzuq2uTiddPd2J9+djLpWSc2JamNL8l+5UoGu+1baCuiZbcLYEG7inomRcXq05Kdw
	 fQ9/f4qsvtuSyfMFmQ7ec03m2X3U2ZmaAJF2A6zW4dNnzGNWmpeMRT1+ZOjtCmlWvuxTR
	 cdpMKXrZmog2gWisseUQkvk1mABA268lw4tNFsur5QaiCMW2gmrQRlIzRBnXOqHcgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
	b=mhzs8/Nb9Dt11UKKWM2EtBMb0VWg9vN2GQJdQ+LUbnt/sOAD8m7nYKb3/WJNLNj11V+x
	 eMn1M9/3ry+iH52cQI06PgBgLDXowouGn7rNIQuLSAlEblu9dIpDcP+6vdKtttYTK6X9y
	 Q43mdXYrS0rOXsqw5dV9wXDPvd0dcAKPtjDhZXvtAPqPvBJsP8zI0/U1xHswhwNkPKpno
	 XvsKdFiCJofVtKRE5d9T/wYUd8A2R/r4PKThXM4YniDytSpGyKqx3Bpu/XxYPw6chBw1s
	 EVHMnTyZ169cPAn6/M4cC1abACbS67CzMpY2zFOiRM3NNYrGRHcW7Mb01metY90ZN1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqzE2gKR;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33183606A337
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33183606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqzE2gKR
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so470801f8f.3
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 02:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937033; x=1798541833; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
        b=sqzE2gKRb0YaTVWv5eQffnzEBF3F3fY/Rt0JEB+PhDkJwZETcGkhp1ocH6zkvftfYF
         05n0Da09J/TueOdyn8O+07YmUeXpKZIQvDTVorXowcOA7TsmGCXkQa2CvHiqaRLb7+1a
         xF8NMbiH90YnRuw25Pk0K+XFXkJ93TqsNVaXNhuNxpe7gXFD2WGkO21+EImaNDLZrpkn
         4ZqKFVrBcH43mQPW+zVI1Yvg4TreL6HGsGwMZCbMwhgDYtH3WyNBjrHenkHrquGTgfZ/
         CodE8x+qFVil7TJsnGnidRWZh+txxs5nNnDzblcGv6LkUhJmNQMYIsp120VkneSDtUwX
         mJtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937033; x=1798541833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOQoqEOURe2TUzwmE81Larlww8fZCi/C0mmqQ2romQM=;
        b=DAfeYbdiaT/fejmJb+V/xBwmNsJIRht4QTGOgM4CM/QcGYyqWvkHKajaonoXdEUICS
         CuwKvQHEOnbk4SN5IeYXdfAEllhDG0xbSPPY/pmDEh5zjgUQWa07a+7Dr19oP8BGsRmy
         UHwsT1XdSKTSZyU9S21fnx2AD0tWthREaCn4/KRdaR5CcMAwwdxztEYTY22CSRDuual9
         CswPMjqM7wg52wuvZ4jsY2504wfzZFY4WguH4ZddG+uJpBjWmqamJHJXOLj9VfotjyzL
         pspml62oio5jhDig5zfMjbKfZ+fx6vsbOEtaqS594FTFEHrr8/vFnH7bQq2NQB+DvN5i
         WIWQ==
X-Forwarded-Encrypted: i=1; AL+hErHbQv4vtyguQJcGWQpXCNlwWufCSH5/3dnrTXIpdkC6MCgn7RQyK15U/SugUnsFNJoeXE/9ZFgpsatVkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEDuLEfZ5SOyXy4LGX8PSJZQTiqCqbTNu5v3RnkuF6H53TeDZrk
	x0hEx2tps+076BPWx7/lSyS5eRXkEXQh6HGfHfs0Nd4y0rKU4MtkdjaB
X-Gm-Gg: AZFdTZfG2HC+3dZMXpU48t19joEiz9RWAWme0ncdtHUKx/udNWSvRdDuOOI17aATB27
	VI2qsd+uIAFfiMD0SFCupDuUycFIpp0mYm2sSacGQNJwf74854b2SmK80ZWQDbbHXVVnScLo/S3
	0IAmYiIvRS8R4M4ur6NXgQlYLNVKvU9wE9GWD3hk9UkKyTM5WEWyv6gNW7Hm3y3EsWSf6O1V7Ld
	rjhilpn08WGlcLQyvcUBcqaAKQLK15jb5V2zZIULZsLODivoRwL9CRIInLkbqrMR68QneGkq7xV
	GQjzFhEIRtQhZYjRbeiY3EaKypX8zUnnWp0LFZe8Ei2s3p0Ldzdb2vXsNcabi6Z6/IVOwdHNVyU
	e1LvjHbBU403EoV1h+Exu1/DwNVr7R4PTXWmf88X/czG5rTmVpi12aPWzas87kxKkY616n+45YA
	kQtOJp8kCftvrOB0haDeX7G4bS71B8KndhdUhpfNS2oZWv0CYImrECseR/PUx4zOEM7V78xGsAC
	7TZRd6EDR/hUWhRNWvL+hUaYqMpOgWesoFmKrAxi5VYOkeYw27NR0eJVaWiZcoOkNZFbIjI6pnd
	+ktx+Hjg5hsButCmHwRS1vyIGQ8qfaT82i0spuj+XNT9qNhvwf4htLkLa4efNL6yGEgNlXWx
X-Received: by 2002:a05:6000:2005:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4f00deefe33mr3046619f8f.45.1797937033506;
        Tue, 22 Dec 2026 02:57:13 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:13 -0800 (PST)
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
Subject: [PATCH can-next v4 2/2] can: sun4i_can: add system suspend and resume
Date: Tue, 22 Dec 2026 11:57:08 +0100
Message-ID: <20261222105708.1119102-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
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
- cancel a pending TX request. Reset mode keeps it, and the controller
  would send the frame again on resume. The A10 and A20 have no reset
  line to clear it;
- put the controller in reset mode, so it leaves the bus;
- drop the frame still waiting in the TX buffer, and count it as
  dropped;
- gate the clock and assert the reset, as close does. The reset also
  clears the error counters.

On resume, release the reset, enable the clock and start the
controller again with the same bit timing. The clock and the reset are
set again on resume, because the CCU doesn't restore them after a
hibernation.

A controller that was bus-off starts again too, and gets its carrier
back, as the other CAN drivers do on resume. If the controller doesn't
start, it stays in reset mode with the queue stopped, until the
interface goes down and up.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
- start the controller again on resume, also after a bus-off, and give
  it back its carrier, as flexcan, rcar_can and bxcan do on resume
- gate the clock and assert the reset during the sleep, as close does:
  the CCU doesn't restore them after a hibernation. The error counters
  read 0 in the meantime (Sashiko review)
- abort a pending TX request before reset mode: without a reset line
  (A10, A20) the controller sent the frame again on resume (Sashiko
  review)
- enable the IRQ after the device is attached, and hold the TX queue
  lock around the attach (Sashiko review)
- not changed: no rtnl_lock() in the callbacks, as in the other CAN
  drivers
- not changed: resume returns early if the reset or the clock can't be
  enabled, as rcar_can does. On sunxi they don't fail
- not changed: the sun4i_can_stop() error is ignored, as in close. The
  clock is gated during the sleep anyway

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

 drivers/net/can/sun4i_can.c | 86 +++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..f846293fa7131 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -57,6 +57,7 @@
 #include <linux/interrupt.h>
 #include <linux/init.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -911,10 +912,95 @@ static int sun4ican_probe(struct platform_device *pdev)
 	return err;
 }
 
+static int sun4ican_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct sun4ican_priv *priv = netdev_priv(dev);
+	u32 sta;
+
+	if (!netif_running(dev))
+		return 0;
+
+	disable_irq(dev->irq);
+	cancel_delayed_work_sync(&priv->can.restart_work);
+	netif_device_detach(dev);
+	netif_tx_disable(dev);
+
+	/* Reset mode keeps a pending TX request, and the controller would
+	 * send it again on resume. Cancel it, and wait for the end of the
+	 * frame on the bus.
+	 */
+	sun4i_can_write_cmdreg(priv, SUN4I_CMD_ABORT_REQ);
+	if (readl_poll_timeout(priv->base + SUN4I_REG_STA_ADDR, sta,
+			       !(sta & SUN4I_STA_TRANS_BUSY) ||
+			       (sta & SUN4I_STA_BUS_OFF), 100,
+			       20 * USEC_PER_MSEC))
+		netdev_warn(dev, "could not abort the TX request\n");
+	sun4i_can_stop(dev);
+	can_flush_echo_skb(dev);
+
+	/* As in close. The reset also clears the error counters. */
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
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
+	struct netdev_queue *txq;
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
+	/* Start the controller again, also if it was bus-off */
+	err = sun4i_can_start(dev);
+	if (err) {
+		netdev_err(dev, "could not start CAN peripheral\n");
+		sun4i_can_stop(dev);
+	} else {
+		netif_carrier_on(dev);
+	}
+
+	/* Without a running controller, keep the queue stopped */
+	txq = netdev_get_tx_queue(dev, 0);
+	__netif_tx_lock_bh(txq);
+	netif_device_attach(dev);
+	if (err)
+		netif_tx_stop_queue(txq);
+	__netif_tx_unlock_bh(txq);
+
+	enable_irq(dev->irq);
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


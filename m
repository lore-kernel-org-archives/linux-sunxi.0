Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700552;
	b=5ndl5E3Gg2P43JGZHYCLVmYtpWfomGaoq1mf4LpBRygdJnsyfrYOUKZzIF/KnaYXdbEi
	 aZqZ/IZnI6PDb7WswH8YZX1yn8rk5Aq6Qo8R/0Kab7IApByRk0Qu0JnUfVOb0OC6z1Cmx
	 BrBu3dBHLeXRjTnbxS/D2uVe9jdWiiE9A3Zlpz5OFnGY+DwpWMjMKUX8EBtNakf2rsrmN
	 esc088MgR+1sgHsmt92XVXeqPfMWMkdav+kBpqvY34kg0Zuv39COnutrT0C5/TleL58i7
	 6pvxlecF0kiVdyz2cAwd60g0/wDnyp74x7R54ljLVsY7G8c+vv2hJ9Q6UAnVNNlzT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
	b=ri/nELvCNDU71emCP2ySOgHwVKf25+htdI664z++z1yKAs1Kw7i+eiotswcR1PVyT7y+
	 4cTj+OCcdqkZlR3Z06cQu8369ISQbnLXMJTxWXTWj4QWzHuuRAhOZFepp93lzKd8+V8eW
	 /NITVZvQR2Fuc0ysdGDsio/joIhAn1CoNwxvqDh/Gog5ndsjTlEsVYcFAHTNOiqymiThF
	 sud2lz4OJ3ZIVv7kyM6lAx0zX8b2lKEpaSUwWVwXQ+dyUgI1rXRwo7uBkPwWCvuof4JrY
	 aSNb4XXLg5GsscNccmGttfxRb+gteNuZ3bh3f+WAD3Eqoj1ufViM8aE7FHOgF7UJBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psqgwRv9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BE3606A332
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BE3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psqgwRv9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd81927addso23446025e9.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 09:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700550; x=1798305350; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
        b=psqgwRv9p5Fc+7/2Wwn8vc7XSw6jfHBc21bW468cYF1wD1HheOmuS3n7ONBQ71k9km
         0u795aTQBn4EVNiiAWmTdp4434wX3+IsTqzecLmtIzhEdXIVzK+qa4lA2IOrtPhyoEFZ
         GAflhekdAky3zyAU3mdjaXQ4t1kydFjCiduqq0d1JkaWNI/h/2LICixE2znvIzJTNKoW
         Rjlx9s2T1bKwSKZCu88ayb5MWC0CPlvGUUMkm+IG8LvGaccy3SVORgbifOIiiLjQw18A
         f2/+hZJ1j6q0Q83Ql08YsMFjw6WnAMDc3fxZ3sb2oDjShrrJ3sHkr2TzMBePGC7PY47K
         /rvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700550; x=1798305350;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L51oT3pMPcV7UNlWOR0I/QwEgH1ICuyCi0YhOkPF9OA=;
        b=hG/UkQW25NchOeQwsP1YIFsygv74dXAAzOzNy9fK0DwqWZR/DsaH/UwgTF0VuxTKS+
         /RysIXedNAG3V8bw/9qpmUE8VCDm5X3MR1E5PRzsHyxhU0BM3LiYYpbpViM47I4Yk+rr
         NJWbhcZMm4CIYJOtHfoIZahKhG9j3Y5mqk+eL/McwvhdNOyYCwTrEpSoaZEnU+27MkSS
         YB3b1tOvNdBOP4/OHbTWisFEaS9vJY4yEXmMvrC39XC1V9gEliTIJ7fKaRsKaFmbY8Yv
         K1Le+R8d+krun0mvJ6+YXoS8HGK7bwT6/7LyLxpV/YD42B4H1NDO7bSxMTHCUiofGUD/
         bR/w==
X-Forwarded-Encrypted: i=1; AL+hErHXCzaWjZKSm7mS26VyIExpJpGfU7Jjx35r4QdCLWKZN153joUlubtFNvzlp8Hsy+rtJWj4avT0G4nDLw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHCl9Ab7dQUZWtHNhwPyGT0T5JVto0EqoG+V0q+c+pAj7JERwCc
	Hiq8tDX6lz9cX9zx93TzqpZFZkXNgUIy6tN0rZcqG61YzhYtfPyDQItI
X-Gm-Gg: AZFdTZfcS5TKkmaT+U3maWr8rzBuvF3+w8mcKHC3boyGxcNWt+i9io8WFx21QbyYCUL
	3tXH18o6weYu1d3so9pHJL7XSb86N7flgEv/oZJIefLjkKXQkQ1o4228tV2gfOPEX3+YJE5QPkh
	pFrs4cyruhJpQ099n2+MNNzTI47NTWHsy7jXDwJWrm7jFVHkw4SFkKc27uPNrf3rGEi3BPNHI9l
	d0l6DTQ4tiBZ5Tw2CVoNvv+EiDckZJStrxWJhm/eFjcGWgSVnDltXNLwpXtmGgyvWlID5HtI+d9
	buL4P2ao5Y2Eyk+kl7/n6xunKUnmR3YjWjAi/uku3Ck1w215wHMZyO//lJW5SL9TeLL41SK6IX9
	T2Mdcr38YpNUwFYoLb13Z7nqstj9RHLaFANk83bg7/gBqC0QKwx40RdRHZe4vek57pdWl8fxZYb
	vd0WshemS1j0xVQfxytwqQ74ctU7o1YoDOJpb9rZPIjxMO9n6xOQogAFlf1dqV1ojv/Ei1akhsi
	e88B0rItW1UZ4p4FTYM33oQuUS+7uIONPSVIhPtxpH3yn8WEhxdWCu93pcWzyAmmbgUhhyQjVqZ
	QRvpErZQXbQdg16VM13823zmbY6uOTrd47EwruwNANnG6dUsTe8wp1R83/4kIQ2epSY1XfF5
X-Received: by 2002:a05:600c:a010:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdb2557865mr36902055e9.18.1797700549859;
        Sat, 19 Dec 2026 09:15:49 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm38174735e9.4.2026.12.19.09.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:15:49 -0800 (PST)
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
Subject: [PATCH can-next] can: sun4i_can: add system suspend and resume
Date: Sat, 19 Dec 2026 18:15:47 +0100
Message-ID: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add suspend and resume callbacks:
- on suspend, stop the queue, put the controller in reset mode, gate
  its clock and assert its reset. Any frame still waiting in the TX
  buffer is dropped.
- on resume, release the reset, enable the clock and start the
  controller again with the same bit timing.

An interface that is down is left alone: it is already off.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/net/can/sun4i_can.c | 66 +++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
index 7765f4ef6ac89..227d0e7bac98a 100644
--- a/drivers/net/can/sun4i_can.c
+++ b/drivers/net/can/sun4i_can.c
@@ -911,10 +911,76 @@ static int sun4ican_probe(struct platform_device *pdev)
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
+	netif_stop_queue(dev);
+	netif_device_detach(dev);
+
+	sun4i_can_stop(dev);
+	clk_disable_unprepare(priv->clk);
+	reset_control_assert(priv->reset);
+
+	/* A frame still in the TX buffer is lost */
+	can_free_echo_skb(dev, 0, NULL);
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
+		goto exit_clock;
+	}
+
+	err = sun4i_can_start(dev);
+	if (err) {
+		netdev_err(dev, "could not start CAN peripheral\n");
+		goto exit_can_start;
+	}
+
+	netif_device_attach(dev);
+	netif_start_queue(dev);
+
+	return 0;
+
+exit_can_start:
+	clk_disable_unprepare(priv->clk);
+exit_clock:
+	reset_control_assert(priv->reset);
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

base-commit: 018bd271a2e3edce570ac5f9f36f2ada7ba3c1c1
-- 
2.53.0


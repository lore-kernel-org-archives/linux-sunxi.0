Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798207935;
	b=OseuJtToZEETPIhHvCFK8eXyNgLcHzchNKb4lyijuRun1plsk4nlZ3hXU+4yPbqHG9GO
	 K6XaPHLhBeseJRd1ccVel9zZsGKGhfwn6N6s4dL4jrPXjpNbRybqPnh+t21L7Ox1MGnVm
	 sGLXEOE+bCF4g10bJSp0s10YymMAk7vg+Wzy2zyBLbKY2y8/4FOaVQG5H7wgwHopJfihZ
	 V2Vcu1EFJlSVE0NX6IVUrs4v9jnqI8s/K73vw4nzv15P9N3LkYBAssJf5Qhf6M7HPKtyO
	 cABrUsih2sbV3e3+uxnGzrXV/33r3LSFtaqbOtOmBxqpCsGsrlCujuCv4IZh296JRvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207935;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	b=18Qfx7IxjgmFmTEAMkH8N4zNHsXCzE2bbQL6I/DVluwzX7HpTVVBdEKXLPB5+oXFfeW0
	 JQNAI/XH6JLHqkKM7WfXrZT+CdiMOhwuyLuwneYBnQodyg5s3xrSdagc7UQLCneh7oyNX
	 2E5bFCiThC8PkBiC0r5616SY+n86riQH9JkR7rpoPbjINPY+b4JfaHbvXjX8OanaA+PGM
	 cRblTp4rj1frmoeq3OAOa514lm72Acyr3fYAziCYjNY1lup4Wz1cHEFoXDMpQksTlIsza
	 BUUCdGvHDXHzwOzeHtYfaNSV3bMGGgPR6zobHBcJeC31BN0CUlQEMgrzQP8Mt6h4Eig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLsIe7kw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D359606A32A;
	Fri, 25 Dec 2026 14:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLsIe7kw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798207935;
	b=M0YGWBU2qVMIeTcmQ8Jcpa0D5PpKUj7Vp22QOwmLj/LKSAhY8eT+XpUUgsfyDQCPd/Pt
	 ADQ9mR5RaqTsF/uKslStU3GrLoMOXmAJsgBRU+w+GloF743ZcYEBY9xPlo9gpv+cFdPE6
	 DGd4JKEl4ZKehVtvXPnPnZ0gURbWS2yFDFGzt/5fbD6AXl2LTbKsxQ0eSVEfDbW7aCNfh
	 cKZmv7aIb8bamLkEaq+MwCRznRQwKWZaOZdYNLydBqTZed4KPMfFINtPWme/L31zWgAvq
	 zXIWx01DYaZUuSFDpiEo/zcJUfDZMWSDPT6zjkGuzh+fsyt72Ezy+4FoS3v6QdhURiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207935;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	b=SyZZ/tQZN6qgnk5yOFodXqfDmLBtDQI+XBWcwZSLcyJnYOLHdSVaXxGkFhhQvZFziXwj
	 vMYxDDwBIgZNiwajMbo0ImgRvyYjCp7VvqXZyXEbQKgIuWibLQJuGwIW7mbmahqKwG3da
	 ii9+vd+mj+RDXHXHSUTysyzPA+KZYg7QMQMnbRKCiBVNCYAhe2TXtNkHa3JbRS3qxQ7lY
	 PU0gaKcLTLBGS0wEKnPjeosm6FbMCQ39FU6yhZhm1Nf01Iteug+O9uO7546ODJgf0DzSa
	 Le+VKJmREtNzLds3zyKfnjqFzW1tSSBZzr8F+ODXtEIhY4VydWjEilCoeskSzipxpxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 280B91F000DC;
	Fri, 25 Dec 2026 14:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207935;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SLsIe7kwjAI8R05WeZDuI8lrehhB/f+g4rdqDlh1q+D1PIkJxAknMgznudjRC/VXd
	 OVqxCocOSBC6Oz6r3gNtv/OVdiKBlTL+MkV1j+MvPPR2tEC2XZklCylZuwjdolhOUR
	 nUSbZiAdXSAc7Q5A811h3ScxQUPdF09NrmyxVyl165q6YWjx5+6iIYTkuG+u7REk9G
	 26sNS54m3939s5V7OcnoIYc6zJ64XuQcMaSsJ5J4febuo6OKNJCfEChOV0Wc6wFII2
	 JqzDZBDbAGlcYhCfl7tJoNaGvBY5TWOyxJWuPsVBblA/GllqMacySWjcmjZAsgKDK2
	 6mvqlyXUdu7lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC067579B1;
	Fri, 25 Dec 2026 14:12:13 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Sat, 26 Dec 2026 01:13:23 +1100
Subject: [PATCH v5 2/3] phy: sun4i-usb: Assert PHY resets in
 sun4i_usb_phy_probe()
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
Message-Id: <20261226-usb-sunxi-reset-fix-v5-2-e1f66b70555d@roadbobek.com>
References: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
In-Reply-To: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798208001; l=1976;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=Jk67JGfwsiTmSjZoKbf36Sv7TFnLCu1BtW4YMaWyuNw=;
 b=PZewTSu/pq8Qux6ST9vAPA7Jl/PVY8o811ZF/CSybtcRfoDKBW0zAGmn8CeBZIDy+Ql5jzkKw
 Nx8dmaZZLMtBWVrkQ83fMAc08yX0ZPGPY3jkfsvnNOMGLUc4rjnlUSO
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Reply-To: admin@roadbobek.com
Content-Transfer-Encoding: 7bit

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

When a bootloader initializes USB before booting Linux without first
tearing down the controller, phy->reset may already be deasserted when
Linux probes the USB PHY driver.

Because reset_control_deassert() alone is a no-op on an already
deasserted reset line, stale USB PHY state can persist across the
bootloader-to-kernel handoff. Asserting phy->reset inside
sun4i_usb_phy_init(), however, could disrupt active PHYs on SoCs with
needs_phy2_siddq (such as the Allwinner H616), where PHY0, PHY1, and
PHY3 depend on PHY2 remaining out of reset once enabled.

Assert all PHY resets in sun4i_usb_phy_probe() before registering the
PHY provider so every PHY starts from a clean reset state before any
consumer calls sun4i_usb_phy_init().

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Fixes: ba4bdc9e1dc0 ("PHY: sunxi: Add driver for sunxi usb phy")
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0db17e..0e9593b8de59 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -855,6 +855,23 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 	}
 	data->num_phys = i;
 
+	/*
+	 * Assert reset on each PHY before they get deasserted in
+	 * sun4i_usb_phy_init(), in case the bootloader left them active.
+	 */
+	for (i = 0; i < data->num_phys; i++) {
+		struct sun4i_usb_phy *phy = data->phys + i;
+
+		if (data->cfg->missing_phys & BIT(i))
+			continue;
+
+		ret = reset_control_assert(phy->reset);
+		if (ret) {
+			dev_err(dev, "Error asserting PHY reset: %d\n", ret);
+			return ret;
+		}
+	}
+
 	data->id_det_irq = gpiod_to_irq(data->id_det_gpio);
 	if (data->id_det_irq > 0) {
 		ret = devm_request_irq(dev, data->id_det_irq,

-- 
2.53.0



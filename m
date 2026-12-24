Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112125;
	b=OFT9YKzhRmTCEwGUihYY0+9SPp2O1IrMCc4AYaB6Pv6qzQXidDhNIwbs34BJDYnb8nWx
	 5K4qFv8ui3PZrv2MCZ2qjl+Gb5TfleCxOQDTo5kriP7WYFvJO4L2wzpvzLw1NjEDXlZp1
	 MS+u25dUlgLEHc21lLbCGvBEuDV0/vstpy8BuddQnLFkh/9WGplOtWWNpGmIbi/gt8Ult
	 YQSQUDWdXpHoovyoqGWzn6MMCLnk2AGpIBJNpR02VFWG/TFhA8ELNZKSyACiKD9Sz4F+w
	 3855+hK7CtV4KWQgwLYGzD0PI8lSQgXzuccmGgX4ghDugQI3ER3g66unUKkC277Zb8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112125;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=euyI0gXdItaKYOk+Wyyi/UA+DTtbGZ6ehlTsTMdzMyQ=;
	b=A9b2Nfj0Cq2ys0wkuRPWcuyBXj1MOKL4282FyBijx0NUIByrSJxOS0Ln+be2ZZG7Ggtm
	 fPdYQkb2NFqAZbQczb+089GLBHzjCW2bhNZYW8Q7CJn28GSkzTWYHHsPVWsDMMm8O4bVU
	 bXIwQsEUWlxHBuzYg5yd2nZjY7sKDBOPpJO2+Z/wsRZeE+UqNOuTmWlZtvma5Lm/u9tIx
	 PM2jOF7fg0wNFcg9ZUSX4b119zZSxSfnCahVqHq3Sd55CwXtq8LwEK22GIkW6PnAtVKZG
	 67cz32C1ovqd2+W+BKw9d2DFf+Pq9mrY37XD8bqtNcwnWnGhonTu2eTOUv0X5QwAccg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz2MD3A4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA53606A333;
	Thu, 24 Dec 2026 11:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz2MD3A4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798112125;
	b=LvJbQjymVVQpMMOtaz6HicOSMBaLji+LTGW+ZR6SbHFpacZbdOCL0yyPwtrZfQGEIzha
	 FlwvpMv4vo1mtNwKehUhFEyMJQMS2ueGdGIlXhsb7mFPE3k8HbavPpflKzAfNuRTYgEWr
	 6uXMvhiLn+iKoc3cH+oI+0yySb+0hQ8Xv/r3CINuLGHMrJwCDXAslVwrM9NWShMI3uDYE
	 FBH0v0au4DjlbWwzFAKJL2xXYNuZUksY5XGaq6BEOiGMxHRoFsgzU8rCTmXJqEMc10Yka
	 E1JXQz10H+zzQik6akINoZQ2+m/Acnv2ex0kNlveTOaJDbYNCDLrOCJatTdm4OI+8OA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798112125;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=euyI0gXdItaKYOk+Wyyi/UA+DTtbGZ6ehlTsTMdzMyQ=;
	b=QPW0nbmGLbRMfMCOMgf0/4q4bVcbIrbvBjjtwhG7zTckSPC1Nv6UKT35Ca861DSomR1C
	 7TcyG3vpjacCiaf980qeygxwsO8bu2VIWtBSiP1GaTOr4klwA2lRoo9nGUCxHbnOFQvGa
	 0eOC8MRA6wpjT0N6woOk8OUAc1gvxoHfm7efX8HbwN7MfU2TlDOy2TeWebd6MvuDnTHHF
	 I2V5T2lbdT655aZWhnv+pOIkXXB6iWlMtCd1owTcK9jbUO7Bw8xrgghv88zaNiaaPAlE0
	 ngSkPy2TryBp7wTOXmnFGTxk6LhxdHtHGw5lspqXwb8uWGDZtyeLypHTuMLd6IlINkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B441E1F000DA;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112125;
	bh=euyI0gXdItaKYOk+Wyyi/UA+DTtbGZ6ehlTsTMdzMyQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Oz2MD3A44iHk3yWcs1mNrVICKDUmh4Xjt1q/fewWRn2sah/fYwUzSQB/F5vx6u20C
	 hEfTMZZjhHa65k7IKUM4n1pFbRtzz7CP4fhC1yqNiabK65lfOKMtl0E7iTJAP933TF
	 0auFelmk/ZIZu0Xwrhphhoud/eSeJn8LQ+qBiCYm70D8Df/dah3XgVW8h3DVpN3oBG
	 ThRzCT11t+zDnHLRPKVzBEyO6LAhyGqCsx4xsNoSk4JvWr0trJfEd4xCpMeB0Nufqv
	 cm+etOkmcIW33dK85mLOmkbjqwDJNVTzIarek6EBH/7qNX6pO84DNhwDRrSrTnr5vr
	 UXIUqVoTwF0JA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44A7C574ED;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Thu, 24 Dec 2026 22:36:32 +1100
Subject: [PATCH v4 1/3] usb: musb: sunxi: Assert reset before deasserting
 on init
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
Message-Id: <20261224-usb-sunxi-reset-fix-v4-1-efb9ae349374@roadbobek.com>
References: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
In-Reply-To: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112191; l=1569;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=ilCrEp7emiLSkzCmQW2zDfumaz9IBAqmb66/rXOFdTI=;
 b=N+SHP+Hcj3ZNl86pVHAm6pBIxlAacIS8vwC+YWvjxW+u2O8yZclYqZexAG7QRgsBrEForZIOt
 gSQEMulec5MCYS3jmc52diVdsYm2cDumplOLsWNbXA1I1QrJohcLU1j
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Reply-To: admin@roadbobek.com
Content-Transfer-Encoding: 7bit

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

When a bootloader such as U-Boot (for example with
CONFIG_USB_MUSB_HOST=y) initializes MUSB and boots Linux without
stopping USB first, the controller reset line is already deasserted at
probe time.

In that case reset_control_deassert() in sunxi_musb_init() is a no-op
and stale MUSB register state persists across boot. On Allwinner A33,
MUSB stays wedged in a_wait_bcon with DevCtl=0x99, Power=0xf0, and a
frozen Frame counter even across hot-unplug and replug.

Assert glue->rst briefly before deasserting it when
SUNXI_MUSB_FL_HAS_RESET is set so MUSB starts cleanly.

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Fixes: 132e23775779 ("usb: musb: sunxi: Add support for musb controller in A31 SoC")
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/usb/musb/sunxi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index a17b1c150626..ea8f3ee9fa50 100644
--- a/drivers/usb/musb/sunxi.c
+++ b/drivers/usb/musb/sunxi.c
@@ -9,6 +9,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/extcon.h>
 #include <linux/io.h>
@@ -239,6 +240,10 @@ static int sunxi_musb_init(struct musb *musb)
 		goto error_sram_release;
 
 	if (test_bit(SUNXI_MUSB_FL_HAS_RESET, &glue->flags)) {
+		ret = reset_control_assert(glue->rst);
+		if (ret)
+			goto error_clk_disable;
+		usleep_range(10, 20);
 		ret = reset_control_deassert(glue->rst);
 		if (ret)
 			goto error_clk_disable;

-- 
2.53.0



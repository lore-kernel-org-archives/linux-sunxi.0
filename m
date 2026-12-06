Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531496;
	b=Se6ZTkHIpYPxeKqtH7PtMCEbYrQYX2JESaTUblbIbXxEGXaV/et07TGIIeD/1Dy5a7e6
	 loZPCYbWLX9bH60W1nQ+s33S5EycA770MHIGdgzNviYqAccbvtB8cFYvLP8Eh/rFy1csE
	 2ltI4EmKOmHl1uFWWI5YkUMHzdy5xTVfyiSGI99SgDTZfhEBYhEyoVocadKu+DnpS8H8K
	 VdLeMGuQcRo1lYjy/KxtP6RS5IfGStS9sBfCqDj4NX8yyIX7KWpYSpQv9Mtiz95LCG+cD
	 UAYPr10W10pM3h/ZkFATPxssjoV9Gc8YpmDRgbhZFTnJhm8fHY9VfIFKG7nsNuWYpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g3ifQZLOH3jF3o0PdF7BpjJ7YXiIxNLuppkjoGloAGU=;
	b=nEN4/K5LesNZiaKiN6EeoDV7etx11BjpyBcLDWACYeqFf/Ca+BXT4S80sKx1ztZGfsCa
	 miANcO1CZwMdzdvOedUqYmvtQTE8XeBJ3S7jCBDjFNT55jKTvhyC11gVW3k3V0s2TJUUJ
	 oVGK4rJiWlcxGE3DKFhkoUOOHX4N3IguHbbSTOK+C/KtCmh6cVYs73mrzCYKrb4pgMuvf
	 uckMyQOeHRnk3LEBHdw029tRI9KhhuVq4qN5uOFSQXmYX/BDyb7X4WH+uAjVGoYcYLckO
	 MjI9j6tQ/ezRTL9natE3mryDa++l9Rlj4etCGY819GV6By2stVWGtaCJ2WyXW2kQzxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqXyRYV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805FB606A31F
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 04:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqXyRYV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28AEF1F0093B;
	Sun,  6 Dec 2026 04:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796531496;
	bh=g3ifQZLOH3jF3o0PdF7BpjJ7YXiIxNLuppkjoGloAGU=;
	h=From:To:Cc:Subject:Date;
	b=fqXyRYV6cPAG72EiVwgNSxA2A6ldgFheoLKigXSFwSlRz2z8bUIJfW/Bhf7HPS5IP
	 k/skPgZF5XxklCzxz/nNw8Usb+p1+e5fBEbTJTXixsVPS3LG+LlKZhHwI2dmw1txPQ
	 F78KK3TkQ+rUEIFW1k5TEwXw4FW3k4jzFITCpwbn9yvApRw5cOvxfRWPaQHY1cB/fF
	 HmtBj5cU/5klqkOZ/mj+HDh0ezemRrM8OmGKdGehJ8PIHS29WRaLFUTmuZCUzXV66q
	 LwTBRCqJYFWfhMVYwRrKqOXr14PltnJkkTzPVRqCML2hHwGvI4wbVqgmAWuMnDu58y
	 vg+thq+YjtJ+Q==
From: Chen-Yu Tsai <wens@kernel.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH] phy: sun4i-usb: Avoid polling just for ID pin without OTG mode
Date: Sun,  6 Dec 2026 12:31:28 +0800
Message-ID: <20261206043129.1383610-1-wens@kernel.org>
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

On some devices only the ID pin is hooked up, and there is no VBUS
sensing or control, with VBUS directly tied to system 5V. On these
devices we typically just force the OTG controller to host mode only.

There is no point in polling just the ID pin if the result is never
going to be used. So skip polling if the mode is not OTG and the ID pin
is the only thing that needs to be polled.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0db17e..66454653bfc4 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -441,8 +441,11 @@ static bool sun4i_usb_phy0_have_vbus_det(struct sun4i_usb_phy_data *data)
 
 static bool sun4i_usb_phy0_poll(struct sun4i_usb_phy_data *data)
 {
-	if ((data->id_det_gpio && data->id_det_irq <= 0) ||
-	    (data->vbus_det_gpio && data->vbus_det_irq <= 0))
+	if (data->dr_mode == USB_DR_MODE_OTG &&
+	    data->id_det_gpio && data->id_det_irq <= 0)
+		return true;
+
+	if (data->vbus_det_gpio && data->vbus_det_irq <= 0)
 		return true;
 
 	/*
-- 
2.53.0


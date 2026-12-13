Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125514;
	b=OsatW8DkRYJZJdS+K/KIwEcPzX+uZyfBQ6FifyQ8vbnw0Ctn2ZL9e3RIIs6Ce6DhmUSr
	 AsWH9CV1oDoGyOZ8gBv6AWBQzX9WWQlBmZmT5pOgOmK+8S0dP8VpN9QrWuWzg0x4qnsof
	 U4+dM5eFjTru1N7h/Ub/IkYTvVIqV2KZC0CPJrDRixQW4do4/l5l64yd/mTCPek6vWoBx
	 R9XhXlyFa5VFMILJhmCyqEbfuGbAcWsW2KtMmVsH3Zl/b9Up4lMuuHHvp8W+6kWUW9wX4
	 jXA1r0g6LNm0Pdf2WwHWanZRTNk5XAyeGgVkJlfuaIQ4B4l33d3ibJAshT3mkqVFbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125514;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EXayeNrXm53XQ2gbWapTcd1UeoK26XOCg53Obx2dBdA=;
	b=jg583gQNdnG1UMn7j2Bg67PgC78r1bPC9lQj1bh1mhi1PQXLbSt4Dhm+7hbaOcu+F1OM
	 +1+9Vzea0/5BTfGch7tnskwLD1IlHIUREvxtDLpQHLPxliUAOoKrWp2fJNEOFwXp33A77
	 ShmZFLpUINuiQ9ui58MgJLQM+QXpaG05eh254xvtrd3Tb6xuvvIvxbH2eGU7nUOHchrnR
	 z5wj3+6lPq3b376lwqz3NG41g6TvSr2okrSOkcFMv9W7QkqCelngvdrheMVGEUx7DO650
	 eor4pzhybbQBXuTRqOg88XiiB6v9Q7iuu4rGEDFD+0QdpKz4HOOE/5Ea5zEEgYuiowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1PZepqH7;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47372606A330
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 01:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47372606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1PZepqH7
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 375F840A9B;
	Sun, 13 Dec 2026 12:31:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EXayeNrXm53XQ2gbWapTcd1UeoK26XOCg53Obx2dBdA=;
	b=1PZepqH7aTs87Cfl4im+11CVZW/gZhgfTHliLkIpEeRK37c+R2P/wirGaiYEf5UyWH42/X
	gWVuCUJrxRR+k789Ur20Qs6q654UYdV4ae0g/xJDEf+JVyoBsyVdUueBGGpk2pfFR7iW+K
	TWEjrH2QJ7Ctj9uTXkijZPlMR3RvJ6Ex7MFY8u50eHvswBMTg6rJJasSZc4AmDdYAlZpdU
	ba+uqiLDQO/9HIBSk/jqVdJzjcP7uDJKrZiyHdThzV8MINMRhqRxhyBpRC/SzJeYSkRaCt
	veEYRs21pK63D4tXU9pWP0A0q2lZsnzRwHTQI67lqiG9syP0voFbN83TMAHBtA==
X-GPT-Reason: legitimate. This is a technical kernel patch submission
	that perfectly aligns with the mailbox purpose (alastair@d-silva.org),
	the sender's identity (alastair@d-silva.org) matches the From
	and Reply-To domains, and the content is a standard "Signed-off-by" technical
	commit with no marketing, urgency, or suspicious links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 2/8] usb: ehci-platform: Add Allwinner A733 support
Date: Sun, 13 Dec 2026 12:31:21 +1100
Message-ID: <20261213013127.3204917-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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

The Allwinner A733 EHCI controllers require five clocks (USB subsystem
AHB, companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2
MBUS DMA) and use the standalone allwinner,sun60i-a733-ehci compatible.

Increase EHCI_MAX_CLKS from 4 to 5 and match allwinner,sun60i-a733-ehci.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ehci-platform.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/ehci-platform.c b/drivers/usb/host/ehci-platform.c
index b749de080a1a..ca26dac579ff 100644
--- a/drivers/usb/host/ehci-platform.c
+++ b/drivers/usb/host/ehci-platform.c
@@ -40,7 +40,7 @@
 #include "ehci.h"
 
 #define DRIVER_DESC "EHCI generic platform driver"
-#define EHCI_MAX_CLKS 4
+#define EHCI_MAX_CLKS 5
 #define hcd_to_ehci_priv(h) ((struct ehci_platform_priv *)hcd_to_ehci(h)->priv)
 
 #define BCM_USB_FIFO_THRESHOLD	0x00800040
@@ -509,6 +509,7 @@ static int __maybe_unused ehci_platform_resume(struct device *dev)
 }
 
 static const struct of_device_id vt8500_ehci_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ehci", },
 	{ .compatible = "via,vt8500-ehci", },
 	{ .compatible = "wm,prizm-ehci", },
 	{ .compatible = "generic-ehci", },
-- 
2.53.0


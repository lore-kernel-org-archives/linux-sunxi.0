Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125523;
	b=pNlf3EhiZX50FwEAKxn0z0+WRrvU7SDud+t1zgeka8hdZ8/smc3YgS0lzxbKFSr///ag
	 A708ZCR4PkTr9Hq92jH5hy+D32Tv/kSTanFPpHKhXLSVco4mxwyrwHESo+j/KB4YO/CdN
	 igZnBjdGYITTHNflBqiJDmw+36I3S76RzJKAo9iQtjTOWz8wjEslenjFcWKvp9xV7+/Ix
	 fEIsM42bnUjMoRMqYavtSSjXRtTPXOTf974LcUt8UIuTerKtQtqk9IdtZk/aKTlffAn1Q
	 2dzKU+KsOnLC6KKDMFG864WD531TQDDjT2yqOxusBqI8jaV7Qj4U/lYLsAPNhaitByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125523;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q8bfElxRUr/gDo8oPtYVzHzk9ZI/H7xc29XmJh/0TyE=;
	b=SYSKIgu1Y6S8Hvsp77JaG7wEnEEt4beBuFr+w7JTs3eTkTf/Kbzyg+0ScJe5NT6h2KOk
	 Pc5RgWtYxgfdlOWFxjjLlMgrfKsU0/C6TYfQJGs1of8Acu+A35LAhKZDXD0YqbzC0/vlV
	 4QQUePe2yKUHbmPU2gwZ+zQqKFcU7LF9TWtKNsupn6s/FuDTx9JyKFwiMuhWqkmNK3j4t
	 gDIhPlYiWfhE+IbmniyS3cZ3KMzIPbCIbRJdi2T1cLOdp1lmr2oRagv1Bgdbu7A3YiHaM
	 aT9RgiL38UmO4cCfeu0XDsEriYxoZRtUNzD7n1IMxOiu5OR4kEju7Vpm9HgcUtdNI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Gwv1K+iQ;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEAD606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 01:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Gwv1K+iQ
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id B6D8840AE5;
	Sun, 13 Dec 2026 12:31:51 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q8bfElxRUr/gDo8oPtYVzHzk9ZI/H7xc29XmJh/0TyE=;
	b=Gwv1K+iQ9Q8Hap7DX9LD0lM6a8Akzqa8J90xJ5R8rkjXYt1zdkXZhXjzxHDO3ajdATAbot
	Wf+gw8API+Qd9BY0PLObbfLn9jEq8zeHa2vjl43IQONMQ5oDitdV3KFUKtPck5J225zCM0
	6Mfg1n5KEgkVFdPF58axyWUQ/vx7LxGAdEmbuJisuRIXDCH6yP69y1nYPnABCti2Mtfx9z
	9n3UC4rGii4mXW7yT68eICs8NYJnT8UyTzvt42Ji/gl1fgkZL8HcM0uFFldWKplfIQL7h6
	w/Qz8VP1WHUSEhBAyicl1OQOlbDaA0LrJpejRWSqv54sIZLxYng9blSYJzvQ7Q==
X-GPT-Reason: legitimate; This is a technical, non-marketing email
	regarding a Linux kernel patch (usb: ohci-platform) that aligns
	with the sender's domain (alastair@d-silva.org) and the recipient's
	domain (alastair@d-silva.org), indicating a personal/professional
	correspondence between known entities. There are no signs of urgency,
	marketing copy, or phishing; the content is strictly functional
	code-related information, and there are no URLs or suspicious calls
	to action. The sender identity is consistent across the From and
	Signed-off-by headers.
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
Subject: [PATCH v3 3/8] usb: ohci-platform: Add Allwinner A733 support
Date: Sun, 13 Dec 2026 12:31:22 +1100
Message-ID: <20261213013127.3204917-4-alastair@d-silva.org>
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

The Allwinner A733 OHCI controllers use the standalone
allwinner,sun60i-a733-ohci compatible.

Add allwinner,sun60i-a733-ohci to ohci_platform_ids.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ohci-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/ohci-platform.c b/drivers/usb/host/ohci-platform.c
index c2a90a4ed793..8fbdc3598f2f 100644
--- a/drivers/usb/host/ohci-platform.c
+++ b/drivers/usb/host/ohci-platform.c
@@ -334,6 +334,7 @@ static int ohci_platform_restore(struct device *dev)
 #endif /* CONFIG_PM_SLEEP */
 
 static const struct of_device_id ohci_platform_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ohci", },
 	{ .compatible = "generic-ohci", },
 	{ .compatible = "cavium,octeon-6335-ohci", },
 	{ .compatible = "ti,ohci-omap3", },
-- 
2.53.0


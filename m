Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902001;
	b=SqAU9ulJDNirbKZnJh//UC5rPRJcstQzalvx1GEsVoz08KN0H6/j2GddmU2jxYsy5ayA
	 KkAOtyoN0EgK2toSDCsXkBM43rurIByOE8/QpVV0JGTZx1RacMAmTyinF6Iw4L9w6v9qO
	 MBXcimjB/d8ENOfHgQTwM3s0RI5/llQ8XQ6Nz7BudhM8bZ6ZCE+qYUBfEejW5OKuKqAkz
	 +0P1CYZlf1Yc3PISU53nXlg/scTRvDku7kajDVg5k8i6QfqBKjPhO/XHQQ14xKNRVdOKm
	 x6yyI1aLn2gD0jQgKkQILH9V/4X9it0D86PWUGRxeZDDp1CRrvz8Tv3smWmwrkVux6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
	b=tHyK1jrHxTJayxrIpNx3J2DhDxfWDFuV5A31UTmMo58tMl0CoZvs1uXqvUEhdkLXOpDe
	 c3ZFTg/4O+afQaG8ksFyVJUvBPQb8fmfsht7YFZbQXBCL0RRcOHEf4uG26OogMsjfhPDt
	 OCeogHDbERf86qg8VLqPY3t+UKLpSBws/ukkJSNPaJUmJ718pkV51SzRIwUu9qIPgRY3d
	 231SC+q7vqFM5pI3job5F6+NRiVqS2v1YoBCf/PuL0FwGb83V0nZ7seLvWUAFHae+UoRq
	 Sh8V5abE5oP8CXuKgAtEd542wRNFWpE4odurvbyckIT8mRSWOFMVcTjlffWO9i9dQqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjS1zPN+;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B7660A2610
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B7660A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjS1zPN+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so850890eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902000; x=1797506800; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=FjS1zPN+NlUn8JAx9GLSe0I7OzliPBTGlW37ruQhnDGt+ywLlC+Q1HIMEDlBZLycLh
         /h99JvLURg+7+bdxjCCIWjdWicKTlH+ezncQuid6Z7FVuAi7R72/UGcmRLAZggt6M/vx
         hXAQPFLrCiHmmqpP7tpdzCO052d+apEelkrlIblz1LdpxoADwVnI1B47nalKU5DTa3eU
         mjvyqmNJxzUtAoDsIIaNyMk4WkpyuoJAj4Nk4uhoY8swjorpj5DA05LyEsEssyKm3RVM
         9ybHPspLZ1QooGgA1ByW0XONPk8Xj1mmrMTw9aEKVTtI+I8S9deNKJtVHdYSV2HSclJO
         nUAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902000; x=1797506800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=DPIhVfOa+Qj5lSgAmpjK0VreaPAU3QHEFHJy8QPWbqDTc1lY+6NybtJSlDaGNPPRxF
         uwf/pbZj+8rA0RwypnNA/9HEt927A74gON7fmLoFj6s4XbZMhbbO3x5pqdW4v1xAEJNk
         RSve1Ncoaj0bpFpSdzLmxgWgrQ48FBWLx/Vqo79mCQZ+XCjPNsEo7hHE0nMyKq3M9VnB
         4As5KAwZW99rM880WH1SzqGrnljnwxQUEChIexOfBhdkahakBE6HPf06Luk0uvTK80RS
         WrDi+vcrGCoL5+GIY7DObk/RjC2lv9O18zi9KTX1zWyS5nVtXOT20kzyspISFu6bmAKs
         8VQA==
X-Forwarded-Encrypted: i=1; AL+hErHJylec52ZpsIgUioxEHU1HcVjVh13053V4zmFK59u6Z/ycXusISlOnFF66XvkxbzipVQyceDCTzMRbsA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGsqkf3dm6wQu7KHTyBy5uHpL6m5q3eL57Z5KIcHdXZpPZ3IApv
	tqCJsTs3O/LeKAKXtXFcHCow0fCLw/j4JMM7llYkpqv5LcaVbGanIU30
X-Gm-Gg: AZFdTZcmhYhSCHGh5FfAdTadsuY61Uyynd4bbQ0hNJFyeVDl7z+6CqUX6xfqMeF8vSa
	tMfyJRXAulL63qoy8sP2gqrDSxCIpLaDLIde/leDAUUVmuDJgo7OnovEOHBDW67bLnooTI3ZK7Q
	G3o5USU23wa+RqfbqM2ZL/hIkQLdFO8fGiVgDfnYmq8AHUHnv98KVykqqM/1OIWIXlfpVkv2YOW
	QfKAYz04CkbU+vx+JRCadV3GlYHK6yBRLqya4TRsKwv1RQbzDFGOYskgyGjWshJWJtybHLXPCMJ
	oaK763nrG7MYXGAZWPvH1CMzGryMB6R3NNoPVovCt7F3dDs/q8Hw8ZQeN88XwSLMioY3y3gNMAY
	Im6yqw9qYESkEn2KdEKtouVt08EdLlNdUWvpkN0hk0rDu6DAASwoqHU6Aqa6aZPnOfO9V9yxyyj
	ytzQNCYw5nW0GjZfHk6vuAZrx0qngK4TAgPNRAqsrf6to5GTSmujZaeNSwTqx0Hsao5Ld5J7jUO
	wdA9Q2OkCY+nK0iJWpWGxVQq8GdKt7ximrhjyS0wL1+dbhp0SF/bQbdvPAmHuiVilr8tXIlA2qx
	3cpwV7HiyDjlr3opDrK1pV86LpAWJiOKDHJl3hhqW03IMKAB5WHjTZSJEjKPhMwFpZ7+p6l6idw
	cljorJKt4HqGMBQzjikVwfZ73w8P0hvqyPpKRMQKVAQRGny2tnqesNKDA+yrkh988CXc4OA==
X-Received: by 2002:a05:7301:5510:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389bc362599mr4911165eec.6.1796901999933;
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Thu, 10 Dec 2026 08:25:57 -0300
Message-ID: <20261210112557.36960-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0


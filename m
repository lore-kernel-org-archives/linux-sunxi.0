Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901993;
	b=adbl2Eqawf1s0WfuHpX6ceC+cVNgdVk8viJPNTstOJDPZ/jHt6wngRWQmXIFeQZqzbys
	 N0Nl3TKBw6pmjsWwKRqTenJ63tpya26PTqsSBE0TzLCbkt6e68RZ6R1z+EgWYr1mCf9lZ
	 GtjeqEe8q16PL7oE88yMoYy2KH8phnFzz26KoPArkRaoE8CTAALNOl5blGATqLzV4WJ3j
	 czTzLGB4yrGQN5ob+F8Giy8o1YprKWh3iq6xRIv5zq24R1KOl7ENKVsJFHELae0mvkw9S
	 lbKczVsCT9leAmczf6/RHigGoyqGZJJwH6X82LRiVEcnDkoAV9mlEPLGAGubQQ/OkaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
	b=O+MY5UYCppVbXMYW/JprRGLjl45VloAALPnCW7bBISKQ6Jqxg4dcgb3woNWMXCV91cXI
	 FHOSeuF1r+tKQpFulkOKm4W9PJRS08yC+uHCEPsE8KqBeB1BKAkwyDdCeSgxLe4geKk2k
	 xJipPyyBMgazaFMS0ZbH+drCriCB3Lc0ldJPTK0g2TEnGKA5XcONmLlzjWlIYlyzO3BsV
	 YyfJMddpRIYzX/wAORIjABCG7M+iwSIoD/AN72oD2pLvEZbc9mIiabM0DMtZTYn767Ee2
	 J0xkq/czmFdM47piYC03zN5GoWUk0+Mx4BB8FoxmC19nzZJZUHvE/VlKENnLL27SMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoro4lzL;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA9460A5BFC
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA9460A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoro4lzL
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so3052720eec.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901992; x=1797506792; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=aoro4lzLfbkIO6MDFpmSqcvlbHV7s4u0zmBIrOFZGkzUpq7JinGNRtljfCFjHSnSBq
         hB6j56qcA+PHty8R9Sz1x3u3U2gNrIAMg1Pj9wICs6SIYeqRhmkaqJ+GnA8dsK6UVDYe
         yRpqYW67MG5okP4M99nZhzlTlxO+63ojWG53DHV76vd3vsgn+SH17Iip6tZMCRY4Uqt0
         qnoHG8cab/KZ10w3LqVggWdwYdIo0Nye2IacRfiBiEmyNLdGKRe5KVlJWO+PmY2kUkkP
         +1Fj5023F3t0YAuXckeUXfe3FklExj88w3IwzKwLe7liYVeUN2xegRSkww1hOBvCknL+
         snCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901992; x=1797506792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=ce8hGJqcnqleqwf7fvIRL/3mF9I/efRAM73MMxvta+MwADp0Kchna7x/6fQQycSmnd
         1PYUNCrjMwKTJ8DNJETC7dVRh52rUaiT/Jifu1gtuqi+6m7A6+9O8C/TfIVUQLzZW9DL
         GzRC/CQG5hDWr0S1P94Qq8YnPGp69ix8PH3ZXpcPvHrboh8i+0r/NqdDof0JBl1x+6ds
         jcfpqpAl+xUD/GIG8tREak+aUSYxtix//eRTgcqGydaW4IsycUfCF5eSlZtp8BZhSYy5
         p/AQw8yciykcLrQembAk+gCWtAlxe1jToMG0eaPPPL5WgzEBUy1kRsfIeJ01il6d7dy3
         qePA==
X-Forwarded-Encrypted: i=1; AL+hErE9B43ZjfvdZxGR9yykKdVfdhYRUgqtQ4S51F7Szulak9L3Z5dcWmX3VJ77qTxW6fKh02MuRsYqz9lNdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQ1VyIbWEUaZwuxPE3VougpHR/h2d/3P2A0vTvaIBeByaQOhWL
	ikGbiRtGppQZOEr434jphmSmREJjRuB90e0HtnFFrnqbW7754MZsbWHP
X-Gm-Gg: AZFdTZeo1Bwi9sCwxrFGLlKHbrcgA/8igDhcvJoKROh47EL3AkvUlEO+ZmafCLl4x3f
	tA//CqDZmqERtwsTgX1ouIhf/hKUjGw+wv8/jFyXh9JX9fJVrpZIjlqg39z/pjzCJG6cQSzq88J
	5SpPyiPh7WCAFNjgA089PUQLWGMBkbR3bPW7Qa8RiVFGqXS8/NHzBQgTHn4ln8OiesNzIzNDSFQ
	xG9ij03SZDVquME7GVNMhAhp2SDU4gksqPS67SUfFwXic8WeGXcDF/HlVn8+8f7JklgV6y36fvJ
	zNR8SMY/hnh/0Y2VMsifgkTWxNTkTJQjawIPZNafXzY/4GnFoZvxYFvGy+mzkuLzxKRVuZGlwWe
	HTKJaBoO+MOOAa0g3V+SIL8HtSi1uGBwlq3zAA3sHV9aoNvAqcH4zpuYG39YummiE5ebfy2YmwY
	01Of1W2ir45HKK2YjDOi2FE8dbBM7O6tmtG/XyowixTA+QztdyANR04o2ei4J1RtViteII8an84
	66uUO9h7OBgCck66jRPAwvuvkzFuaYtF4pJX0lsMXbIshPRYbcSyf+mT4IsKFJMQsCL6M8P5zw0
	ZiKYWfrF/rCMIlqFTp+YmDzcDr4XNtdtvVb4rHglCOXqzVoDHxLSimPztlY9Crhe+MKnfEKKNtg
	z43f9iemKE8J2BSAzUqeRI6ENlFr5y49L8CJgr1TlTfF81iEu
X-Received: by 2002:a05:7300:2148:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389bc5fd6femr8090914eec.22.1796901991897;
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v4 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Thu, 10 Dec 2026 08:25:56 -0300
Message-ID: <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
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

sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
support and the reason for it isn't documented.

On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
at full speed on the OHCI companion and failed enumeration with -62.
This happened in 3 of 40 warm boots with a separate local PHY tuning
change applied.

With that tuning disabled, the current order failed once in 31 warm
boots. Clearing SIDDQ before releasing reset had no failures in 60
warm boots in the same interleaved run, or in 10 cold boots.
Why the order matters is not understood.

The vendor BSP clears SIDDQ while the PHY is still in reset, in its
common host path.

Add a config flag for the early clear and set it only for the A733,
whose config is otherwise the D1 one. The other SoCs keep the current
order: the manuals don't specify one and they weren't tested.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..c918085a9281 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
 	bool phy0_dual_route;
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
+	bool siddq_before_reset;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_phy *phy, int enable)
 	writel(reg_value, phy->pmu);
 }
 
+static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
+{
+	struct sun4i_usb_phy_data *data = to_sun4i_usb_phy_data(phy);
+	u32 val;
+
+	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
+		return;
+
+	val = readl(phy->pmu + REG_HCI_PHY_CTL);
+	val &= ~data->cfg->hci_phy_ctl_clear;
+	writel(val, phy->pmu + REG_HCI_PHY_CTL);
+}
+
 static int sun4i_usb_phy_init(struct phy *_phy)
 {
 	struct sun4i_usb_phy *phy = phy_get_drvdata(_phy);
@@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
+	if (data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
+
 	ret = reset_control_deassert(phy->reset);
 	if (ret) {
 		clk_disable_unprepare(phy->clk2);
@@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		clk_disable_unprepare(phy->clk2);
 	}
 
-	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
-		val = readl(phy->pmu + REG_HCI_PHY_CTL);
-		val &= ~data->cfg->hci_phy_ctl_clear;
-		writel(val, phy->pmu + REG_HCI_PHY_CTL);
-	}
+	if (!data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
 
 	if (data->cfg->siddq_in_base) {
 		if (phy->index == 0) {
@@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_cfg = {
 	.siddq_in_base = true,
 };
 
+static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
+	.phyctl_offset = REG_PHYCTL_A33,
+	.dedicated_clocks = true,
+	.hci_phy_ctl_clear = PHY_CTL_SIDDQ,
+	.phy0_dual_route = true,
+	.siddq_in_base = true,
+	.siddq_before_reset = true,
+};
+
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	{ .compatible = "allwinner,sun4i-a10-usb-phy", .data = &sun4i_a10_cfg },
 	{ .compatible = "allwinner,sun5i-a13-usb-phy", .data = &sun5i_a13_cfg },
@@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	  .data = &sun50i_a64_cfg},
 	{ .compatible = "allwinner,sun50i-h6-usb-phy", .data = &sun50i_h6_cfg },
 	{ .compatible = "allwinner,sun50i-h616-usb-phy", .data = &sun50i_h616_cfg },
+	{ .compatible = "allwinner,sun60i-a733-usb-phy", .data = &sun60i_a733_cfg },
 	{ .compatible = "allwinner,suniv-f1c100s-usb-phy",
 	  .data = &suniv_f1c100s_cfg },
 	{ },
-- 
2.43.0


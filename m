Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805810;
	b=ii2PLNxXwermisKD4U9Ff/g++wPJp6SQjE51uDr64ZQduiQGTGdmdU65XKngnZRsA5mo
	 mIn/gSZDdBT1TrqQqsimbxbcRdH+e8J5c4wk8S1MNepHegJGa4cJ1U4CM2dJNSWES/etm
	 /aiSj3zh+vzG3wmmZmMlRDORYAajN+q1eZbF0SLhmeQK/hB/oyGPZ3sNSbz/BezX20vgQ
	 q0AEBql30uFKYfdL2rQ31WVpC+H10b4E6KS0DFEpnnKakKNE2rlJI+QxqpI8hFE+xto2m
	 /dWetwsDs0lkO3KVQcjQzoIDtLi1sIAXxRHUydfiXhPowzimiqDaA/0ZZYAcBVh/mxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805810;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UAf2G3fCJyPvmtPEDI6ohl+dKSiF21v/3rveQ8kpd6k=;
	b=46qcROmXw7N3fcdN2HM5jPmQu/Mg8qbiI8kkmfvOuY4opy/XldcGPaOdsxWaq6siCyLw
	 Z959yU9OXaZscdjOBVAr3bY2Zu4KoGRhZdcdIeLtI4Z3fowAFmyQtP0alKGuVxlWTNf3Z
	 4+CVEQkAfvaNLl3WL3Ut8u9bnPQ2iS6GXlbr2xXzMOZCfNT+Irt58Pq5d8vBUu7k2Z/e9
	 x8epIapUyv3fwPxBxPKwny0Gazrm1jvPOEay45kwGfiH8PzNDiBlLJgop+ccrGUnUa2Fy
	 sIMpfhRExc3aa+WAfaa/mt/6TEo4QWv6R8AKGTebV4VzQJrjp4zR09NNO0kRRB9i8vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1X6i8vmK;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE61606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 22:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE61606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1X6i8vmK
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DD27D4467A;
	Mon, 21 Dec 2026 09:29:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805798;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UAf2G3fCJyPvmtPEDI6ohl+dKSiF21v/3rveQ8kpd6k=;
	b=1X6i8vmKv8heNvpqJ5kG2KrTgcSPZ2aHbdWMkVBLasStkC9myWG6Kw1ce+F6TYFrjCD6CE
	U3fornPMKVyxxHcJ1+kWJz8R7MA+5fPNZPMfiGeD4YNo+2h8j7nleGN1JzM1fs3rrEvZEK
	I17i7lQ+bkvQrs4FIcrxMHwKechQXSFopMH89V6RfQOKLspohw5U5GEYNsMFZ3bLnuUOts
	c4/xJtoNJcAXysL3U5/WL0FWmnGXkQj/JzGlAOPckGRNVZi3qUlpglFOOUGl/bVwpIVbHl
	dEI3Y2bD3heKhJsLyCnvibirQTQOhHw2fHIzD5tqyG7Wf5obcUOrMUMByCncpg==
X-GPT-Reason: Legitimate technical/personal mail: this is a Linux
	kernel patch submission ("[PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power domain driver")
	with a normal signed-off-by trailer from Alastair D'Silva
	<alastair@d-silva.org>, which matches the personal mailbox domain
	d-silva.org rather than any external marketing sender. There are
	no URLs at all (no link targets to mismatch), no urgency/fear tactics,
	no credential, bank-detail or payment-card request, and no brand
	impersonation or generic promotional copy. Authentication details
	(SPF/DKIM/DMARC results) are not shown in the provided headers,
	but nothing in the subject/body — a niche pmdomain/DT driver
	change discussing AHB and MBUS gate clocks — suggests unsolicited
	marketing or phishing, so the spam probability is very low.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power domain driver
Date: Mon, 21 Dec 2026 09:29:36 +1100
Message-ID: <20261220222937.3460442-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220222937.3460442-1-alastair@d-silva.org>
References: <20261220222937.3460442-1-alastair@d-silva.org>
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

Add a built-in generic PM domain provider for the Allwinner A733
MSI-Lite MBUS bridges. Each bridge deasserts its AHB and MBUS resets on
probe and enables or disables its AHB and MBUS gate clocks with the
power domain.

The 4 KiB MMIO register region is undocumented and is not accessed by
this driver. This lets downstream peripherals enable shared MBUS bridges
through power-domains without listing bridge clocks directly or marking
them CLK_IS_CRITICAL.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/pmdomain/sunxi/Kconfig           |  12 +++
 drivers/pmdomain/sunxi/Makefile          |   1 +
 drivers/pmdomain/sunxi/sun60i-msi-lite.c | 105 +++++++++++++++++++++++
 3 files changed, 118 insertions(+)
 create mode 100644 drivers/pmdomain/sunxi/sun60i-msi-lite.c

diff --git a/drivers/pmdomain/sunxi/Kconfig b/drivers/pmdomain/sunxi/Kconfig
index 858446594c88..c58429f23848 100644
--- a/drivers/pmdomain/sunxi/Kconfig
+++ b/drivers/pmdomain/sunxi/Kconfig
@@ -31,3 +31,15 @@ config SUN55I_PCK600
 	  Say y to enable the PCK-600 power domain driver. This is required
 	  to enable power to certain peripherals, such as the display and
 	  video engines.
+
+config SUN60I_MSI_LITE
+	bool "Allwinner A733 MSI-Lite MBUS power domain driver"
+	depends on ARCH_SUNXI || COMPILE_TEST
+	depends on PM
+	default ARCH_SUNXI && ARM64
+	select PM_GENERIC_DOMAINS
+	help
+	  Say y to enable the Allwinner A733 MSI-Lite power domain driver.
+	  This driver manages the AHB and MBUS bridge clocks and resets for
+	  peripherals behind the MSI-Lite interconnects, such as USB and
+	  Ethernet.
diff --git a/drivers/pmdomain/sunxi/Makefile b/drivers/pmdomain/sunxi/Makefile
index e344b232fc9f..4b97e4f5930e 100644
--- a/drivers/pmdomain/sunxi/Makefile
+++ b/drivers/pmdomain/sunxi/Makefile
@@ -2,3 +2,4 @@
 obj-$(CONFIG_SUN20I_PPU)		+= sun20i-ppu.o
 obj-$(CONFIG_SUN50I_H6_PRCM_PPU)	+= sun50i-h6-prcm-ppu.o
 obj-$(CONFIG_SUN55I_PCK600)		+= sun55i-pck600.o
+obj-$(CONFIG_SUN60I_MSI_LITE)		+= sun60i-msi-lite.o
diff --git a/drivers/pmdomain/sunxi/sun60i-msi-lite.c b/drivers/pmdomain/sunxi/sun60i-msi-lite.c
new file mode 100644
index 000000000000..23e7ca7a5938
--- /dev/null
+++ b/drivers/pmdomain/sunxi/sun60i-msi-lite.c
@@ -0,0 +1,105 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Allwinner A733 MSI-Lite MBUS bridge power domain driver
+ *
+ * Copyright (C) 2026 Alastair D'Silva <alastair@d-silva.org>
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+#include <linux/mod_devicetable.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/reset.h>
+
+struct sun60i_msi_lite {
+	struct generic_pm_domain genpd;
+	struct clk_bulk_data clks[2];
+};
+
+#define to_sun60i_msi_lite(gpd) \
+	container_of(gpd, struct sun60i_msi_lite, genpd)
+
+static int sun60i_msi_lite_power_on(struct generic_pm_domain *domain)
+{
+	struct sun60i_msi_lite *pd = to_sun60i_msi_lite(domain);
+
+	return clk_bulk_prepare_enable(ARRAY_SIZE(pd->clks), pd->clks);
+}
+
+static int sun60i_msi_lite_power_off(struct generic_pm_domain *domain)
+{
+	struct sun60i_msi_lite *pd = to_sun60i_msi_lite(domain);
+
+	clk_bulk_disable_unprepare(ARRAY_SIZE(pd->clks), pd->clks);
+
+	return 0;
+}
+
+static int sun60i_msi_lite_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct sun60i_msi_lite *pd;
+	struct reset_control *rst;
+	int ret;
+
+	pd = devm_kzalloc_obj(dev, *pd);
+	if (!pd)
+		return -ENOMEM;
+
+	pd->clks[0].id = "ahb";
+	pd->clks[1].id = "mbus";
+	ret = devm_clk_bulk_get(dev, ARRAY_SIZE(pd->clks), pd->clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get clocks\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, "ahb");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get ahb reset\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, "mbus");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get mbus reset\n");
+
+	pd->genpd.name = dev_name(dev);
+	pd->genpd.power_on = sun60i_msi_lite_power_on;
+	pd->genpd.power_off = sun60i_msi_lite_power_off;
+
+	/* Clocks start unprepared; clk_disable_unused() gates unused bridges. */
+	ret = pm_genpd_init(&pd->genpd, NULL, true);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to initialize power domain\n");
+
+	ret = of_genpd_add_provider_simple(dev_of_node(dev), &pd->genpd);
+	if (ret) {
+		pm_genpd_remove(&pd->genpd);
+		return dev_err_probe(dev, ret,
+				     "failed to add power domain provider\n");
+	}
+
+	return 0;
+}
+
+static const struct of_device_id sun60i_msi_lite_of_match[] = {
+	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
+	{}
+};
+
+static struct platform_driver sun60i_msi_lite_driver = {
+	.probe = sun60i_msi_lite_probe,
+	.driver = {
+		.name = "sun60i-msi-lite",
+		.of_match_table = sun60i_msi_lite_of_match,
+		/* Power domains cannot be removed if in use. */
+		.suppress_bind_attrs = true,
+	},
+};
+builtin_platform_driver(sun60i_msi_lite_driver);
-- 
2.53.0


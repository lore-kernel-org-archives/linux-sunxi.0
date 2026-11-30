Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016623;
	b=ZY/YNRAlAdIDk6hIxtpqGQ3yxDlgkkrST51w0mEZjrIMk6fDQ/34BGVeIwKWwZFGJG9o
	 sNpYf2wrflHOfmjNjPs64qAxMC7sB43uAYYUez7Pvx8sExCyc3rwM1etYKdvFsjJMNNQt
	 wbP3UTNguDmXTp3ko2GNNjTL72YUwLtXWVCxbVrwbzChtm/Q+hvaE1b4y6S4evDMxMZEI
	 NGe7D4XrBf8JYKGh5Phbk1SK09LG7HgyeGy3x1cBHiEefM4dGokGBOG3wdmpICm7fXY5N
	 k8bOa2Av8ZkW8gWMpKIde3xTrCJ35YXbEXrfGxv2ina7/SCnyoy3IrHh6wsHgKizomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016623;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UjFRa63t0mY5QjZGUZ0r3HaIrc1wyVt8Q+//8C7dSOk=;
	b=DJ1deb7T5WLzc8MKcbueLBwJ96+OxXJ7E2Fo0mevVVbMSrOIyPLksqZs/jSpkp5YTr5u
	 ERm/POwQ8U9qxQzTJLRsYkN/kMSAGABggmYYpTHUkzrsGKVbDO4VfDv7yin22EVq+MnU+
	 Rnj7IdpMuT5cu7fOl0MluPt69k+xaIRx0LTTCCE0ZZd7QclVn5yKRa2lp1hwPwZzuk4vP
	 g/L5bm2B8EW86+NxgfmdoySk8sSoNtA0TaJVR3Do9GBlzis1o8DNHzzSoNWYZ9EENtMEN
	 FLRrdFAmt5MSJqu0346onCRsUUEtgyaHclOiSuiry90Ip3rzeVgSn6G17od2pOx817Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=i5aG6pg7;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1249B606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 05:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1249B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=i5aG6pg7
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 28E5045861;
	Mon, 30 Nov 2026 16:30:11 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016611;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UjFRa63t0mY5QjZGUZ0r3HaIrc1wyVt8Q+//8C7dSOk=;
	b=i5aG6pg74TK9obqTi1yuiAhPV9eiWQJB0//9yWlKmFSIgn2tzwfYOqFFveYlsVBgMg/gWS
	nz0qydipFVHOGC034b3WLPB6BgnfnPeH4Ac2GIWqy2Ii2HG5dx+X4mMhQQrSdVbuz/wq6c
	kJoxvsq3A27ep/kAakAknwchZ1vT2mWJ1Q/aK0SxR4/1XAGyo88IytjLoFwu18/keRnHQe
	AR0UkWAh/Zgl+otB65uhRhBhSBELc10FVq/FOCakIgsGyk0oIs7BFWdqgH8bFHriC1mLu0
	bIBw+BJUksuz3vy7c/Se7NpiMKiaWD0bIIO3iJ1WzQbA0olrmn5LYpGegpJ8Vw==
X-GPT-Reason: This email is classified as legitimate personal/professional
	communication. The content is a technical software patch (Linux
	kernel devicetree) which directly aligns with the sender's identity
	(Alastair D'Silva <alastair@d-silva.org>) and the intended recipient's
	domain (alastair@d-silva.org). There are no phishing indicators,
	no marketing language, no external URLs, and the message follows
	a standard, non-malicious professional format for technical contributions.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 2/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board
Date: Mon, 30 Nov 2026 16:29:56 +1100
Message-ID: <20261130052956.216825-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052956.216825-1-alastair@d-silva.org>
References: <20261130052956.216825-1-alastair@d-silva.org>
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

Add the initial devicetree for the Xunlong OrangePi 4 Pro board.

Enable UART0 console, SD card (MMC0), and the AXP318W PMIC on R-I2C0.
Omit audio, WiFi, USB, and Ethernet for follow-on series.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/Makefile        |  1 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 72 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts

diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
index cdeb966031ee..199ce022d94d 100644
--- a/arch/arm64/boot/dts/allwinner/Makefile
+++ b/arch/arm64/boot/dts/allwinner/Makefile
@@ -72,3 +72,4 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-orangepi-4a.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7a.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7s.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7z.dtb
+dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-orangepi-4-pro.dtb
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
new file mode 100644
index 000000000000..68ad09bb5d3b
--- /dev/null
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 Alastair D'Silva <alastair@d-silva.org>
+ */
+
+/dts-v1/;
+
+#include "sun60i-a733.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	model = "Xunlong OrangePi 4 Pro";
+	compatible = "xunlong,orangepi-4-pro", "allwinner,sun60i-a733";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+};
+
+&hosc {
+	clock-frequency = <26000000>;
+};
+
+&mmc0 {
+	bus-width = <4>;
+	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>; /* PF6 */
+	disable-wp;
+	vmmc-supply = <&reg_swout2>;
+	status = "okay";
+};
+
+&r_i2c0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&r_i2c0_pl_pins>;
+	clock-frequency = <400000>;
+	status = "okay";
+
+	axp318w: pmic@36 {
+		compatible = "x-powers,axp318w";
+		reg = <0x36>;
+		interrupt-parent = <&nmi_intc>;
+		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-controller;
+		#interrupt-cells = <1>;
+
+		regulators {
+			reg_dcdc2: dcdc2 {
+				regulator-name = "vdd-cpu";
+				regulator-min-microvolt = <500000>;
+				regulator-max-microvolt = <1400000>;
+				regulator-always-on;
+			};
+
+			reg_swout2: swout2 {
+				regulator-name = "vcc-io-card";
+				regulator-always-on;
+			};
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pb_pins>;
+	status = "okay";
+};
-- 
2.53.0


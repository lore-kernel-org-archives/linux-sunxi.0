Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979304;
	b=k3Yyu2q6q2/QQ22qHPIzoPvE5sNp2Ul/8yYq/3Z5xXsst6beFL8tasBx2uYEayBivf4h
	 620kiZKC58LdzckA8hcfNjkO6VBuwBM72BaRfAqBEJ07ePggmm+pIfAl3+d16ULBl5eXm
	 y6ETkqWN0UVcR5XmDf6AMlKcZ4qfFVzwn5+TeW05X0t10aWzk0U1BmRWbeViJ+roh/VQw
	 nQnc9FRrkg0f/tDRAbiSG0Zt6h01gTheKOc8gJEDN2o9k5KXOve69HMybXa9kPiHr7ZO5
	 TBvhEKJif1aTDERQgOrn/1F1TBPvS491E/Qgm4DArzvksQ3ThgB/zEDSYiavSX8/bPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979304;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+xV/b9NLHGgHWHI7v01DOFMLiEIyimsS0WGvugWyNk0=;
	b=tamSMYauSd/tmyas/AiQXfN21ukBDilQExYZqPQuoSSdvwej/hiqMWmL5RRihaWbx1rs
	 OETLT4RCcbxjX63aKSNKWi833+UWDMIwIf55oIEcMS34PuLoy3CjTmXo6rzh0icJLaLuC
	 mP9zwAHxkYkP8L4l0nbfGoN4kQQhP81fAKpXxw2vJ2VphvE5wQhusQSEMy6mxkIb18Zzw
	 ODH+mJuHCG+r/y7SCbmTuLKIl88QyZHpQ99mUvYwUuMK2QHkrSWUIi5RlY9IxGpX+FuOq
	 QwAgLcQXSNj0y+7aSH6v5jHNYCb2KsFpvkOFyjFg60+1fUMIy+jJ2y3cphlsFAxB/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KPOGEca8;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865B1606A6B1
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 08:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865B1606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KPOGEca8
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 7911F423FB;
	Fri, 11 Dec 2026 19:54:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796979287;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+xV/b9NLHGgHWHI7v01DOFMLiEIyimsS0WGvugWyNk0=;
	b=KPOGEca8/bXQqOGthSAp2MRe0WwnUJRtkVnNXGZGP1Xk14TLJVI6k9uyLtLMJIoc43gsvq
	YskEh0mAJPPBWd1Ly6FAdbjb4JqILGJwPd8MPfTcnd5TzVxm2mJ/P5oRFX4gZZIvMVTrwu
	WZBH8IkKnedg/ltKLmR72P/T6/pVbs9yoQxSyOJYWUY301TCOawmokcpjKLriVUz3/j1f8
	p6BlMwMQWSDQDJiNmz1jGFbGmK895lwgQBu6Ris/djaKUe/CzqATkS+RRvwpsSu6g3KulB
	rEqBdxUuxQNg4IIfpNwEPMnq3kxbyNnRwzRU0jp+EziypeGLz9ckzmVDnapCNg==
X-GPT-Reason: legitimate; the email is a personal/technical communication
	from a known sender (alastair@d-silva.org) whose identity matches
	the "Signed-off-by" field and the mailbox (alastair@d-silva.org);
	the content is a specific, non-marketing technical patch description
	for a device tree (OrangePi 4 Pro) which is highly relevant to
	a developer-oriented mailbox; there are no phishing indicators,
	no suspicious URLs, no urgency/scare tactics, and the sender domain
	perfectly aligns with the recipient domain.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 2/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board
Date: Fri, 11 Dec 2026 19:54:30 +1100
Message-ID: <20261211085430.3084217-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211085430.3084217-1-alastair@d-silva.org>
References: <20261211085430.3084217-1-alastair@d-silva.org>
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

Enable UART0 console, SD card (MMC0), the AXP318W PMIC on R-I2C0 with
all regulators and pin bank supplies, the external HYM8563 RTC on R-I2C2,
the 32.768 kHz RTC clock, and the status LED. Omit audio, WiFi, USB, and
Ethernet for follow-on series.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
Tests on OrangePi 4 Pro V1.3.2:
- make CHECK_DTBS=y allwinner/sun60i-a733-orangepi-4-pro.dtb: 0 warnings.
- Booted to /bin/sh over UART0 (ttyS0 base_baud = 1500000); verified
  AXP318W PMIC, all &pio bank supplies (no dummy regulator warnings),
  sun6i-rtc (rtc0), HYM8563 on R-I2C2 (rtc1, hwclock write/readback),
  green status LED heartbeat (PB6), and 4-bit SD High Speed (50 MHz)
  hotplug + 32 MiB dd read on MMC0.

 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 371 ++++++++++++++++++
 2 files changed, 372 insertions(+)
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
index 000000000000..1af2c4370eaa
--- /dev/null
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -0,0 +1,371 @@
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
+#include <dt-bindings/leds/common.h>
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
+
+	osc32k: clock-osc32k {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <32768>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		status-led {
+			function = LED_FUNCTION_STATUS;
+			color = <LED_COLOR_ID_GREEN>;
+			gpios = <&pio 1 6 GPIO_ACTIVE_HIGH>; /* PB6 */
+			linux,default-trigger = "heartbeat";
+		};
+	};
+
+	reg_vcc5v: regulator-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc-5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+	};
+};
+
+&cpu0 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu1 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu2 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu3 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu4 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu5 {
+	cpu-supply = <&reg_dcdc5>;
+};
+
+&cpu6 {
+	cpu-supply = <&reg_dcdc3>;
+};
+
+&cpu7 {
+	cpu-supply = <&reg_dcdc3>;
+};
+
+&hosc {
+	clock-frequency = <26000000>;
+};
+
+&mmc0 {
+	bus-width = <4>;
+	cap-mmc-highspeed;
+	cap-sd-highspeed;
+	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>; /* PF6 */
+	disable-wp;
+	vmmc-supply = <&reg_swout2>;
+	status = "okay";
+};
+
+&pio {
+	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
+	vcc-pc-supply = <&reg_cldo5>;
+	vcc-pd-supply = <&reg_swout1>;
+	vcc-pe-supply = <&reg_bldo1>;
+	vcc-pf-supply = <&reg_swout2>;	/* via VCC-IO */
+	vcc-pg-supply = <&reg_dcdc1>;
+	vcc-ph-supply = <&reg_swout2>;	/* via VCC-IO */
+	vcc-pj-supply = <&reg_swout1>;
+	vcc-pk-supply = <&reg_bldo1>;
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
+		interrupts-extended = <&nmi_intc 0 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-controller;
+		#interrupt-cells = <1>;
+		aldo156in-supply = <&reg_vcc5v>;
+		aldo234in-supply = <&reg_aldo1>;
+		bldoin-supply = <&reg_swout2>;
+		cldoin-supply = <&reg_vcc5v>;
+		dldoin-supply = <&reg_vcc5v>;
+		eldoin-supply = <&reg_dcdc9>;
+		ips-supply = <&reg_vcc5v>;
+		vin19-supply = <&reg_vcc5v>;
+		vin23-supply = <&reg_vcc5v>;
+		vin45-supply = <&reg_vcc5v>;
+		vin678-supply = <&reg_vcc5v>;
+
+		regulators {
+			reg_aldo1: aldo1 {
+				regulator-name = "vcc-pl-pm-usb";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-always-on;
+			};
+
+			aldo2 { };
+			aldo3 { };
+			aldo4 { };
+			aldo5 { };
+			aldo6 { };
+
+			reg_bldo1: bldo1 {
+				regulator-name = "vcc-pe-pk-mcsi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			bldo2 {
+				regulator-name = "vcc-lvds-lcd";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			bldo3 {
+				regulator-name = "vdd08-ufs";
+				regulator-min-microvolt = <1200000>;
+				regulator-max-microvolt = <1200000>;
+			};
+
+			bldo4 {
+				regulator-name = "vdd08-hdmi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			bldo5 {
+				regulator-name = "vcc18-audio";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			cldo1 {
+				regulator-name = "vdd18-lpddr";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			cldo2 {
+				regulator-name = "vcc18-hdmi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			cldo3 {
+				regulator-name = "vcc-pll-dram-avcc";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			cldo4 {
+				regulator-name = "vcc-sensor";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			reg_cldo5: cldo5 {
+				regulator-name = "vcc-pc-combo";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			reg_dcdc1: dcdc1 {
+				regulator-name = "vcc-pg-wifi";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-always-on;
+			};
+
+			dcdc2 {
+				regulator-name = "vdd-sys";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <800000>;
+				regulator-always-on;
+			};
+
+			reg_dcdc3: dcdc3 {
+				regulator-name = "vdd-cpub";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			dcdc4 {
+				regulator-name = "vdd-gpu";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <960000>;
+			};
+
+			reg_dcdc5: dcdc5 {
+				regulator-name = "vdd-cpul";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			dcdc6 {
+				regulator-name = "vcc-draml-vddq";
+				regulator-min-microvolt = <500000>;
+				regulator-max-microvolt = <600000>;
+				regulator-always-on;
+			};
+
+			dcdc7 {
+				regulator-name = "vcc-dram";
+				regulator-min-microvolt = <1050000>;
+				regulator-max-microvolt = <1120000>;
+				regulator-always-on;
+			};
+
+			dcdc8 {
+				regulator-name = "vdd-dram";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			reg_dcdc9: dcdc9 {
+				regulator-name = "eldo-input";
+				regulator-min-microvolt = <1240000>;
+				regulator-max-microvolt = <1260000>;
+				regulator-always-on;
+			};
+
+			dldo1 {
+				regulator-name = "vcc-efuse";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			dldo2 {
+				regulator-name = "vcc-ctp";
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+			};
+
+			dldo3 { };
+			dldo4 { };
+			dldo5 { };
+
+			dldo6 {
+				regulator-name = "vcc-ufs";
+				regulator-min-microvolt = <2500000>;
+				regulator-max-microvolt = <2500000>;
+			};
+
+			eldo1 {
+				regulator-name = "vcc09-vdd2l";
+				regulator-min-microvolt = <870000>;
+				regulator-max-microvolt = <1120000>;
+				regulator-always-on;
+			};
+
+			eldo2 {
+				regulator-name = "vdd-ve";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <800000>;
+			};
+
+			eldo3 { };
+			eldo4 { };
+			eldo5 { };
+
+			eldo6 {
+				regulator-name = "vdd-cpus-usb";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <800000>;
+				regulator-always-on;
+			};
+
+			rtc-ldo {
+				regulator-name = "vcc-rtc";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
+			reg_swout1: swout1 {
+				regulator-name = "vcc-3v3-phy-pd-pj";
+			};
+
+			reg_swout2: swout2 {
+				regulator-name = "vcc-3v3";
+			};
+		};
+	};
+};
+
+&r_i2c2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&r_i2c2_pl_pins>;
+	status = "okay";
+
+	rtc@51 {
+		compatible = "haoyu,hym8563";
+		reg = <0x51>;
+		#clock-cells = <0>;
+	};
+};
+
+&r_pio {
+	/*
+	 * Specifying the supply would create a circular dependency.
+	 *	vcc-pl-supply = <&reg_aldo1>;
+	 */
+	vcc-pm-supply = <&reg_aldo1>;
+
+	r_i2c2_pl_pins: r-i2c2-pl-pins {
+		pins = "PL10", "PL11";
+		function = "r_i2c2";
+		allwinner,pinmux = <3>;
+	};
+};
+
+&rtc {
+	clocks = <&r_ccu CLK_BUS_R_RTC>, <&hosc>, <&r_ccu CLK_R_AHB>,
+		 <&osc32k>;
+	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pb_pins>;
+	status = "okay";
+};
-- 
2.53.0


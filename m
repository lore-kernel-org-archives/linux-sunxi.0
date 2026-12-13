Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198270;
	b=RCEqOBRzoJ+F2KIeSS9M/+agJs4ZaTM0U+88lsdW0WUjup30oxC8BtWX4HtQtzDuDjJF
	 A4ojMEZ0Z88qFU704OJBdfhO4JkBJ4ARmiPYkN3+PX7yEZk4DWhxPg8tslEEjbJC7eLDO
	 udKVxhPvsbJGhXtNBxSHf/doYawS1Ko1B1DZLUakV8i+qM3I0TxA57Fq5xUlzBJ5ntjCj
	 kd6CvqKquzwAZ6raPpHo/BBy3pebtBtgjnumOMW5bIEaEAlsTumjvIeeWfIKdpC8IeJio
	 1kogso0iRCoGijlwUbdpFgA7dB6F5Tgp8L7PsmWLbHEF2ujILJwcc4HmmAZ8N16vwjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198270;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0WrgPqkGjQearrgzo+55z3lAGnnaPtSkTxU8G5i9pls=;
	b=NAQTxauWUZHIphqKVF74QBwLHlxbnrU13C3XmHMYP/sCWxHQKbpJBUTh6f5+fdkoGK3t
	 F9BhhIVRBLy4xLl1Vq2pWZqHfZ76dOIPhxEOLWnvDWvVzsdrqpbBx6ffEEU30ooNPIC8T
	 jVIAKc0Wa6jUnWoBbfvfwxFa1UNeOE86tWS0+3nqLxwUfxfwsysiD7bP7y5UClqfl0w2I
	 VEJ8XGUwtHXJC4bcC/Krtol4AopFykOWGVffvjtKzmiFivPWuWi/gSYQylgXGygEm6maw
	 8dwNDNRy4yzKDTlmbuy1iA6aX+QTXJNbTyolXAY5LFzDokJfTEa0XmhVefmc7PcHpCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zi258J9G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD3D606A68F;
	Sun, 13 Dec 2026 21:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zi258J9G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797198269;
	b=DipjYBuALsQ0wcrzZ/ZgsG1SCYgesoEG2WmtBPXqRg44YWtbNTphO3wmEEUSmQ8SpHjp
	 p/E91rQNJ0mb4Sq7me8E+fguG+rHyBvsRRq2mbqhFiS06ZMCGPTG55LhvB2CheVIxYAHx
	 ftBFoVlZg0Of/Gf91/u5jq6vVIrFUVovjbRLxhDBfZxdjkl5Q1UHPDigHIbtzyIDaekWF
	 jxIoxFphwf5kFfTl1EQyPNid7xBCrh8WCB22ew/yJGXrEglYOz1LNSefrU8LRLSYgkJQN
	 c8muGxODJzZqC84DE/mZBObnUX8S5tBYRDRJcIsGVjt5alQxRwhWU2oGsd+IqXgl4Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198269;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0WrgPqkGjQearrgzo+55z3lAGnnaPtSkTxU8G5i9pls=;
	b=ynFcHivV/hT9a1vbzboFQ12YS7BubK4bYitLBw2ru37A2JY1DlBrMbwLD8vV8BUEaer4
	 fp9M9nbSfcmr+t3dSr0FZgQrK+vw4IQLSRg+4jZ8HtbjFHDlNiuM+XfBbxXzjGxQdrWjd
	 20QyrPhaujD+1dFQyAh10goN5DSpTbrOqHXvJH4BSCi7VNJYNDE/nZmyLG8BnHVtZCHFd
	 t8xp6Y/exCC6MMrQXAshik/VWxS1IdtR2s5ExI/JQ+jRFn+z0zCU3qV9YvC39QbtEsxBe
	 A+6euRYIFJIsjobasNFILaKTj6dbvspGNp1gwhYXZ6nMWqPnWy7xvM5j0TcVBF71dfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32A4B1F0156A;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198269;
	bh=0WrgPqkGjQearrgzo+55z3lAGnnaPtSkTxU8G5i9pls=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zi258J9Gp1yPZ31ZNEwV+5QZYZAj3SGsbHegym3oQHChflzqKtGE+8wL3qT4qXDsC
	 lRokZ9NTjpDKWOfbBULVNOv023yS8q1eTNaDa3gkqfNqUqN74DaC+SXetxmpPeCa9n
	 Fk8dfrPFnYZtjSPIOEnhjHkeSbplF4hJmuWFkNASVLMZD0nNko9PuOeSHvnp8QUX9e
	 An1uKFzry3MF1tZJUamf8JOhvMM/ituEEs1y9vwOz6fYs6/jUp0Q+0K4DLtoAztAvQ
	 NhvzIxny1+R1jIggQ4njnr4ncVeiyx3+cy8AuNTgIQVuIYLvH23lAFEZO9sdAqL0iR
	 kReLaYoNc4XEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B12C753708;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 15:44:29 -0600
Subject: [PATCH v4 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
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
Message-Id: <20261213-k5c-dt-v1-v4-4-9405dbdd8940@gmail.com>
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
In-Reply-To: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797198265; l=8595;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LOCBpLhn1dMxXNJhmoG90OO7kSA/YT8gUcx66IOLEu8=;
 b=oHSHSrCY+5MBMlNN2O61Oh8iLd+gdh0IV1BYk5VRLuvZf5pnmIWm75cGlJu8GU2Is/RLht1Q2
 VSVIcCSZFeqCY+8yEmwAMqt6vjkT5NyWn8aLJI6YBTQWoYrRkKXL+59
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

The KickPi K5C is a Single Board Computer (SBC).
It uses an Allwinner A133.
Add a device tree for PCB V1.3.

Features:
- 2 GB DDR3, 8-bit eMMC (HS200), microSD (card detect on PF6)
- the AXP707 PMIC, DCDC2 + DCDC3 in dual phase for CPU
- HYM8563 RTC on I2C3 (PH12/PH13)
- power input: 12V jack or USB-C (5V)
- 2 USB-A ports are behind a USB hub, power switch on PL8
- blue status LED on PL10
- debug UART on PB9/PB10

The values come from board schematic V1.3.
Checked them on the running board; register reads and the tests
(eMMC, SD, USB, RTC, LED).

Not described yet:
- Ethernet: V1.3 schematic shows a Realtek RTL8211F PHY;
  this board has a Maxio MAE0621A-Q2C (PHY ID 0x7b744411);
  so left out for now.
- Wi-Fi/BT module on MMC1
- USB data on the USB-C port (not yet tested)
- RTC alarm interrupt
- display, camera, audio, IR, fan, battery

Suggested-by: Andre Przywara <andre.przywara@arm.com>
Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@arm.com/
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v4:
- DCDC6 node is dropped; it is redundant;
  the comment is retained (Jernej)

Anthropic's Claude Code (Opus 5.5) removed DCDC6 node,
re-ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring correctness
and purpose of change. I tested it on my K5C board.

Changes in v3:
- empty lines before the status were removed in
  &i2c3, &mmc0, &mmc2, &uart0 and &usbphy as asked
  by Andre
- long comment on ALDO3 dropped;
  PL supply shown as comment in &r_pio (Andre)
- Andre's Reviewed-by was added

Anthropic's Claude Code (Opus 5.5) removed the empty lines,
moved ALDO3 comment into &r_pio, added Andre's Reviewed-by,
re-ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring
correctness and purpose of change.
I tested it on my K5C board.

Changes in v2:
- rebased on next-20261127; DTS unchanged
- dropped the AXP707/AXP803 explanation (Andre)
- corrected Ethernet note: v1 only discussed Maxio PHY,
  now it also says schematic's RTL8211F (Andre).
- moved AI note below "---" line

Anthropic's Claude Code (Opus 5.5) drafted board file and Makefile in v1
from board schematic (V1.3), KickPi's documentation,
vendor's device tree (only for reference values), board measurements.
For v2 it rebased the patch onto next-20261127;
ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring correctness and purpose
of change. I tested it on my K5C board.
---
 arch/arm64/boot/dts/allwinner/Makefile             |   1 +
 .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 223 +++++++++++++++++++++
 2 files changed, 224 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
index d1f768dd6461..43c347ce1300 100644
--- a/arch/arm64/boot/dts/allwinner/Makefile
+++ b/arch/arm64/boot/dts/allwinner/Makefile
@@ -25,6 +25,7 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-teres-i.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h64-remix-mini-pc.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a100-allwinner-perf1.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-helperboard.dtb
+dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-kickpi-k5c.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-liontron-h-a133l.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-teclast-p80.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-bananapi-m2-plus.dtb
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
new file mode 100644
index 000000000000..c1af92467395
--- /dev/null
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
@@ -0,0 +1,223 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2026 Rajan Yadav <rajanyadav0307@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sun50i-a100.dtsi"
+#include "sun50i-a100-cpu-opp.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/leds/common.h>
+
+/{
+	model = "KickPi K5C";
+	compatible = "kickpi,k5c", "allwinner,sun50i-a133";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led {
+			function = LED_FUNCTION_STATUS;
+			color = <LED_COLOR_ID_BLUE>;
+			gpios = <&r_pio 0 10 GPIO_ACTIVE_HIGH>; /* PL10 */
+		};
+	};
+
+	reg_usb1_vbus: regulator-usb1-vbus {
+		/* USB-A port power switch, also powers the on-board USB hub */
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&r_pio 0 8 GPIO_ACTIVE_HIGH>; /* PL8 */
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-name = "usb1-vbus";
+		vin-supply = <&reg_vcc5v>;
+	};
+
+	reg_vcc5v: regulator-vcc5v {
+		/* 5V rail, powered from the USB-C port or the 12V DC jack */
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-name = "vcc-5v";
+	};
+};
+
+&cpu0 {
+	cpu-supply = <&reg_dcdc2>;
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&i2c3 {
+	pinctrl-0 = <&i2c3_ph_pins>;
+	pinctrl-names = "default";
+	status = "okay";
+
+	rtc@51 {
+		compatible = "haoyu,hym8563";
+		reg = <0x51>;
+		#clock-cells = <0>;
+	};
+};
+
+&mmc0 {
+	bus-width = <4>;
+	cd-gpios = <&pio 5 6 GPIO_ACTIVE_LOW>; /* PF6 */
+	disable-wp;
+	vmmc-supply = <&reg_dcdc1>;
+	status = "okay";
+};
+
+&mmc2 {
+	bus-width = <8>;
+	cap-mmc-hw-reset;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	non-removable;
+	vmmc-supply = <&reg_dcdc1>;
+	vqmmc-supply = <&reg_eldo1>;
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
+
+&pio {
+	vcc-pb-supply = <&reg_dcdc1>;
+	vcc-pc-supply = <&reg_eldo1>;
+	vcc-pd-supply = <&reg_dcdc1>;
+	vcc-pe-supply = <&reg_dldo2>;
+	vcc-pf-supply = <&reg_dcdc1>;
+	vcc-pg-supply = <&reg_dldo1>;
+	vcc-ph-supply = <&reg_dcdc1>;
+};
+
+&r_i2c0 {
+	status = "okay";
+
+	axp803: pmic@34 {
+		compatible = "x-powers,axp803";
+		reg = <0x34>;
+		interrupt-parent = <&r_intc>;
+		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+	};
+};
+
+&r_pio {
+	/*
+	 * PL0/PL1 are the I2C connection to the PMIC, so this would
+	 * create a circular dependency:
+	 * vcc-pl-supply = <&reg_aldo3>;
+	 */
+};
+
+#include "axp803.dtsi"
+
+&reg_aldo1 {
+	/* AVCC, PLL and DRAM 1.8V */
+	regulator-always-on;
+	regulator-min-microvolt = <1800000>;
+	regulator-max-microvolt = <1800000>;
+	regulator-name = "vcc-pll-avcc";
+};
+
+/* ALDO2 is for LPDDR and not used with the DDR3 on this board */
+
+&reg_aldo3 {
+	regulator-always-on;
+	regulator-min-microvolt = <3300000>;
+	regulator-max-microvolt = <3300000>;
+	regulator-name = "vcc-pl";
+};
+
+&reg_dcdc1 {
+	/* SoC I/O, USB analog, eMMC and SD card */
+	regulator-always-on;
+	regulator-min-microvolt = <3300000>;
+	regulator-max-microvolt = <3300000>;
+	regulator-name = "vcc-3v3";
+};
+
+&reg_dcdc2 {
+	regulator-always-on;
+	regulator-min-microvolt = <810000>;
+	regulator-max-microvolt = <1200000>;
+	regulator-name = "vdd-cpux";
+};
+
+/* DCDC3 runs in dual phase with DCDC2 for VDD-CPUX and has no node */
+
+&reg_dcdc4 {
+	/* VDD-SYS, also used as VDD-USB */
+	regulator-always-on;
+	regulator-min-microvolt = <950000>;
+	regulator-max-microvolt = <950000>;
+	regulator-name = "vdd-sys";
+};
+
+&reg_dcdc5 {
+	/* DDR3 */
+	regulator-always-on;
+	regulator-min-microvolt = <1500000>;
+	regulator-max-microvolt = <1500000>;
+	regulator-name = "vcc-dram";
+};
+
+/* DCDC6 is not connected */
+
+&reg_dldo1 {
+	regulator-min-microvolt = <1800000>;
+	regulator-max-microvolt = <1800000>;
+	regulator-name = "vcc-pg";
+};
+
+&reg_dldo2 {
+	regulator-min-microvolt = <1800000>;
+	regulator-max-microvolt = <1800000>;
+	regulator-name = "vcc-pe";
+};
+
+&reg_eldo1 {
+	regulator-min-microvolt = <1800000>;
+	regulator-max-microvolt = <1800000>;
+	regulator-name = "vcc-pc";
+};
+
+&reg_fldo1 {
+	/* VDD-CPUS */
+	regulator-always-on;
+	regulator-min-microvolt = <900000>;
+	regulator-max-microvolt = <900000>;
+	regulator-name = "vdd-cpus";
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_pb_pins>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&usb_power_supply {
+	status = "okay";
+};
+
+&usbphy {
+	usb1_vbus-supply = <&reg_usb1_vbus>;
+	status = "okay";
+};

-- 
2.34.1



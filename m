Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973029;
	b=QlofgQomoHRS1sMcO6fdp8lITXcDIarTeTXGpA9COJqhVy1qpDaSSKuc6RlTtfBpZxlr
	 SOKPpEHR8riqahCJkMcVGbRLBZcG3jVTSgD6pkFXg8p+S81cr1N0Oivt8hUW02yfsLwUD
	 Tl9wi6ibjiiCI6LJcy6Uz0TQG2OjOhb48+kpqFJ4+al+RWgyhJlV4Fnsg5ACOy/LchsGW
	 QST8f/Je22gdi8s7EawKhP9ztvA6nApE/R+oYwixDPZdiy+l/ugt2NmX0Y+u0Ws8ksj23
	 ueiWgL35xTm8malmMRizFXh/mutzrdrW7xat2++2QkuOGQDXJ699Ueo1PufiI5i1k1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973029;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Twaa33hG8eO3G9ihDndaUVyIyTD4LCVfFN6OgjmvWu0=;
	b=jSPdNAK3zCqdXnQpolKj1jANUhezk9YwiNzdxb52omaYC9yk1As5Kb6PacPQSri8EcHM
	 xwWME+5iM5O9xJjeMKPHPd6G68yyfGPp+3rCa/n4hRKp0Lzr0WFrVsCvVyDVVX6ZiQI4Y
	 8NHVRIpXCqOQ4kZFcHYQVsj7QtOLBGdDlTi9aE7zuseIgv5kVzoXnSD83hmJZQLFPCgRj
	 EVa+5Q3AjGY7uKz3ul8/clbdtRBWNYQOXRGAZ2oZOB///sp4cLLMI2wSe7Ui1zyJwsrd1
	 AMkJuwjxx3gIDBfxOUC656nDTmEjraflaHycE3y9gyh2hYvaHO5EwRdTT5zmI2opT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E+wuhI4J;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C70606A31C
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 17:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C70606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E+wuhI4J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=Twaa33hG8eO3G9i
	hDndaUVyIyTD4LCVfFN6OgjmvWu0=; b=E+wuhI4JX++mKpxfzwPdBYgltU6ZO4a
	eGjwF6TIqIqMRIHg7NVNPP9g19thDeYKpyu+caq85GP5nxMbHAGE2yYWOfAX5TCA
	KZ5OC56xQx1zkRfmRKnqrL01ptU0iDyOWCgXNnH1JknCnxHnV33moriKe4qVbKYq
	FR9p6n/MPl7E=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnH3GCXwxrKOCWKQ--.12618S3;
	Mon, 30 Nov 2026 01:23:15 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH 2/2] arm: dts: sunxi: Add AiLian MR-DHV3 board with SPI NAND
Date: Mon, 30 Nov 2026 01:20:27 +0800
Message-Id: <20261129172027.2410-3-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261129172027.2410-2-roberhu001@163.com>
References: <20261129172027.2410-2-roberhu001@163.com>
X-CM-TRANSID:_____wDnH3GCXwxrKOCWKQ--.12618S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4Dur1ruFWrZF47CFW8Crg_yoW5uF4Upw
	srurZ5Gw4rWr1Yg343WFy8AF1DGr1kXryFvrnrCFy7CrsFqa4q9rWrtrZxCry3GrWDXwsY
	yF93ZryDtws0qaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRwmi_UUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6APVcWsMX4OCTAAA36
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

The AiLian MR-DHV3 V1.0 is an Allwinner V3s network phone with an
onboard Winbond W25N01G 1Gbit SPI NAND on SPI0 (PC0-PC3, standard
4-wire SPI).

Enable UART0, MMC0, EMAC, USB OTG, and describe fixed MTD partitions
for boot0, U-Boot, kernel and rootfs.

Signed-off-by: Zunyi Hu <roberhu001@163.com>
---
 arch/arm/boot/dts/allwinner/Makefile          |   1 +
 .../boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts  | 110 ++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts

diff --git a/arch/arm/boot/dts/allwinner/Makefile b/arch/arm/boot/dts/allwinner/Makefile
index 75b2b6a2f7a6..35582b0d8277 100644
--- a/arch/arm/boot/dts/allwinner/Makefile
+++ b/arch/arm/boot/dts/allwinner/Makefile
@@ -273,6 +273,7 @@ dtb-$(CONFIG_MACH_SUN8I) += \
 	sun8i-v3s-anbernic-rg-nano.dtb \
 	sun8i-v3s-licheepi-zero.dtb \
 	sun8i-v3s-licheepi-zero-dock.dtb \
+	sun8i-v3s-mr-dhv3.dtb \
 	sun8i-v3s-netcube-kumquat.dtb \
 	sun8i-v40-bananapi-m2-berry.dtb
 sun8i-h2-plus-orangepi-zero-interface-board-dtbs += \
diff --git a/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
new file mode 100644
index 000000000000..94922f8f8308
--- /dev/null
+++ b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2026 Zunyi Hu <roberhu001@163.com>
+ *
+ * Device Tree for MR-DHV3 V1.0 (Allwinner V3s network phone).
+ * Onboard SPI NAND is Winbond W25N01G on SPI0 (PC0-PC3).
+ */
+
+/dts-v1/;
+#include "sun8i-v3s.dtsi"
+#include "sunxi-common-regulators.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "AiLian MR-DHV3 V1.0";
+	compatible = "ailian,mr-dhv3", "allwinner,sun8i-v3s";
+
+	aliases {
+		serial0 = &uart0;
+		ethernet0 = &emac;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-run {
+			gpios = <&pio 6 3 GPIO_ACTIVE_HIGH>; /* PG3 */
+			linux,default-trigger = "heartbeat";
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_HEARTBEAT;
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_pb_pins>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&mmc0 {
+	broken-cd;
+	bus-width = <4>;
+	vmmc-supply = <&reg_vcc3v3>;
+	status = "okay";
+};
+
+&mmc1 {
+	status = "disabled";
+};
+
+/*
+ * W25N01G 1 Gbit SPI NAND on SPI0 (PC0-PC3). Standard 4-wire SPI only;
+ * the V3s SPI0 pinmux does not expose IO2/IO3 for quad mode.
+ */
+&spi0 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <48000000>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "boot0";
+				reg = <0x0 0x200000>;
+			};
+
+			partition@200000 {
+				label = "uboot";
+				reg = <0x200000 0x200000>;
+			};
+
+			partition@400000 {
+				label = "kernel";
+				reg = <0x400000 0x800000>;
+			};
+
+			partition@c00000 {
+				label = "rootfs";
+				reg = <0xc00000 0x7400000>;
+			};
+		};
+	};
+};
+
+&emac {
+	status = "okay";
+};
+
+&usb_otg {
+	dr_mode = "otg";
+	status = "okay";
+};
+
+&usbphy {
+	usb0_id_det-gpios = <&pio 5 6 GPIO_ACTIVE_HIGH>; /* PF6 */
+	status = "okay";
+};
-- 
2.17.1


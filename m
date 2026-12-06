Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525393;
	b=yjPCnUl8TUV6NoeOdSrA2GCOoMteopg1AZDTs1++AKRtTG1dW5wBpDZ9z9P3zaw+SrLs
	 maVV0PYcqDXFSaTrilLwyKnv6cbu/dV4QGK0E/kaB+hzbW7hAiLOcvsp53H+iSv+QLxV/
	 EYcUnpVfKriNYd1C31KvJFmCnDoJuqQ83TO751n4R0sDFGx4KSnBgWo7yu/3DK5+77KqN
	 V+wtSsgeFwq/deLZDT8BDMauGeNsV8UYNVs+wXeDmpQwYFwhjYaJlA7/BJsq5SmsmHHac
	 9wAvwWCNaBaU23HR237RwDnUysYWAcpEboGc402ehdY+ZkW8mAuGWiRejzkaUFE+nAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525393;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MJJvj+J2OHdP+1A6+nW1uwzhO0t16N+gDcElYJl1cWg=;
	b=AiXqhQF6j4ec9Bo4oIppNUH4h/Ya1Bl16+89mPEwvTkCQFb8WvWEoOjcyClz3w/iZKHt
	 F7ROYa6WC5KSVkeaEVkwTkv0gbtDR/hyPsAz4olv1wJL31KHkz9fK5NtUp5R8FvOkE7U1
	 0RXS6ISuB/mLM8G4UZVRz3HPfvZMKK1kZT7jVxh0gHFWVSTMIJ7d1h5sr2Yv6yTZq4upK
	 +0kbuTDf6mY7fcHlDvqox0gO8Iurr2YKb0Yg8JKLeTgmgNSOZTVYSEunPR20BqU7kPq+Y
	 d14cm+f3YC9qteru7Y23lnp7DubUL/2cCXU3YMVkZfVviAZRj236ALJSYyTxy6Y7+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jOPR1MRg;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21548606A339
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 02:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21548606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jOPR1MRg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=MJJvj+J2OHdP+1A
	6+nW1uwzhO0t16N+gDcElYJl1cWg=; b=jOPR1MRgyASxtIkntaKOP6+y5NtiFep
	LLW9K3hXWBiQpDnJT9QoIXtWFqRC5CIKC+xdqa8mSazCP07FRzDmpzymtqpf/mMQ
	wO2DUfxSW/x90LXbTC1Lddbsd0yZtn5AX2CzD4KFMuAMOvUaOHahEyKrjJn28+yw
	VYmMluRbnfeU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCHZiM6zRRr1GHwMg--.48864S2;
	Sun, 06 Dec 2026 10:49:31 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH v3 2/2] arm: dts: sunxi: Add AiLian MR-DHV3 board with SPI NAND
Date: Sun,  6 Dec 2026 10:49:27 +0800
Message-Id: <20261206024927.8895-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261206024158.31959-1-roberhu001@163.com>
References: <20261206024158.31959-1-roberhu001@163.com>
X-CM-TRANSID:_____wCHZiM6zRRr1GHwMg--.48864S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWUuFy8Kw4xur47urW7Jwb_yoWrAr47pa
	nrurZ5Gws5Wr15K343WFyxAF15Jr1ktFWFyr1DCFyxCrsFqa4qgrWktrZ8Cr13GrWDXw4a
	vF93uryDtFs0qaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUhL8UUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC5xth-GsUzTtengAA3o
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
China. PCB silkscreen reads "MR-DHV3_V1.0".

Hardware details from the board:
- SoC (U1): Allwinner V3s (R4054BB 2741), 24 MHz (Y1), 32.768 kHz (X1)
- SPI NAND (U6): Winbond 25N01GVZEIG (W25N01GV, 1 Gbit) on SPI0
- Console (J12): RX0 / TX0 / GND (UART0)
- USB audio (U11): C-Media CM108B hardwired to USB-DP/DN (mic + line-out)

Enable UART0, MMC0, EMAC, USB host (ehci/ohci), and describe fixed MTD
partitions for boot0, U-Boot, kernel and rootfs.

Signed-off-by: Zunyi Hu <roberhu001@163.com>
---
Changes in v3:
- USB host for onboard CM108B; enable ehci/ohci; drop ID GPIO
- Board-local fixed vcc3v3 instead of sunxi-common-regulators.dtsi
- Drop redundant mmc1 disabled override; sort nodes

 arch/arm/boot/dts/allwinner/Makefile          |   1 +
 .../boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts  | 124 ++++++++++++++++++
 2 files changed, 125 insertions(+)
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
index 000000000000..0b8c57f8cf94
--- /dev/null
+++ b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2026 Zunyi Hu <roberhu001@163.com>
+ *
+ * Device Tree for MR-DHV3 V1.0 (Allwinner V3s network phone).
+ * Onboard SPI NAND is Winbond W25N01G on SPI0 (PC0-PC3).
+ * USB-DP/DN go to a fixed C-Media CM108B USB audio codec (mic + line-out).
+ */
+
+/dts-v1/;
+#include "sun8i-v3s.dtsi"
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
+
+	reg_vcc3v3: regulator-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+	};
+};
+
+&emac {
+	status = "okay";
+};
+
+&ehci {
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
+&ohci {
+	status = "okay";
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
+&uart0 {
+	pinctrl-0 = <&uart0_pb_pins>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+/*
+ * Host-only: USB-DP/DN are hardwired to onboard CM108B (U11), not an OTG
+ * connector. Enable ehci/ohci so the USB audio device can enumerate.
+ */
+&usb_otg {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usbphy {
+	status = "okay";
+};
-- 
2.17.1


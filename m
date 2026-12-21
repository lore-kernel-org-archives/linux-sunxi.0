Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813985;
	b=H8FrMi3VQpcBBVe4Y3kwihDbHl5BNC0K/2H8AJeP+qfZWX7W2UnJG5zNYR3pCBSUOif7
	 sTG2f2h3bKkNZhpbgEdOjFEnBaaQHAPR+XIScBkJnpHgobm9msAVnnay0jt4pKYbeDSQS
	 PJvrmA6/tP4QkfowG66zssDWALNYFytHJlOGvuwLH3LMGyt+lmsfdBcvzaLtjdUcRT22s
	 gj9SUMhu9g3j3+ygmZt0HPUPJsfHHW219V+FKBP2hZh0vjz3vjFzGOE2a1B+cfvclvora
	 B5S88/LWDMWRx1aZY2P+5fBktErF1THf/580EypNvsdIXDDBuyszWHCT5PcQo0TJvkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ds/500kLY1j0kQYkQazUTL5D+isaZLUmYbSnVbPfBjk=;
	b=ftBIXl3+bniGQUCth8bTWrXWFlUhEax5ZvEuTcYq8SnRMy/VIAX+eQCsO3SV8IZKICx6
	 LMxikXgKPD9DG/jHdyfLrJlwQb42jdCwVUulogC1+fl9SKMuk0VonrU9LgfI3cZkciMAN
	 nemFAztX32uSykRVeaUuJ3MvpuXtgbXMQ5TJZK6yIyFkuOGqe0xFOy/fm3cl4TOkAc0PZ
	 8c6MnDQnoNrRQt9CFEBz+kJ/C+SWVVOExGVcOhmCQ3aPouik0cAkjhmLJqAJIVR7jKXlc
	 Q2PdtpthmFpFQYKDBk15upLr09g7Ns2uxgBFO/yuktqN0ZCnro0Ah43oFUCYCQVEGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgjcYHRd;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1FE606A32F
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgjcYHRd
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1421306b3a.3
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 16:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813984; x=1798418784; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ds/500kLY1j0kQYkQazUTL5D+isaZLUmYbSnVbPfBjk=;
        b=RgjcYHRdbuQQVZw5YLoaqVyeCVORoIH4jdXS9hb4w5bofG2EtfHE7eYU9mVda5wY36
         mwiVvw/z9XyOHyVMMYEL/xRYiB0oOPrV5gC3WWBDEVc9ugU0dhTiZ4W63WZC/NvwZKal
         X+zF811fj4ezsYtWvNMfA7CrTzRSeL/xxPspTeBXHg2hi260irrp6m49/hTwPzBI9Vsu
         5HzVGwYtFJiR5qnUxNlWBHBXV2VQs6tLcR8Y3zNXQP0soRtDK7JiWiveCyXnve4OhPp8
         23HqXGQjn0AowoC+rr6UOinfr9pF0bibf3WKWBiPrwg8RZpr0+IwaklWuPAycT+ec7Of
         06Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813984; x=1798418784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ds/500kLY1j0kQYkQazUTL5D+isaZLUmYbSnVbPfBjk=;
        b=uJCa1VsAo9nT2LgMv5P6cWUWy3S9Eqx10a4LKBWwI4ijFQJDO9cME0X+mFfKwBUeD3
         MuOigHsdwiK4zFb/npNzO6g6Fz3YyNMeV2FjDVKUTUoBfeXxkuWzNSNPqd9KRMDIAKD/
         tGIxHorHZbnL+MqGEoT3lNKU0TL2KYbL4RdiaUMT+WFvrzDeUq7krFwDMmabtH8/9bpW
         8sY+nZOyHseO6umvtIszcYaJeLMzi5BSaZCl8soXG0zNwbYBe6jkm5s/qi+34cszk77J
         IMGdQGXRwq9kCZRtouyb1h2rVR+84fOmxguzheSaqfdzf/XdahruJyi/S9D2kzVtjC55
         K81g==
X-Forwarded-Encrypted: i=1; AL+hErEqY70uekJ8oUU/A9+63eqt5bGHBgO5UCTvxofLQuVWCe+TjxO7tS60FmOfz6FHRwk8TPYLn4SMKVyiDA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHaxoldixwToz5LyZnsb+YgI6f0Dg1H7WxqRYUQXeK97aGn43x2
	2DPJBBHse1Ii6NKEE0E8qJaIwylN5TgpFERZdeyNgcUVr5eYsAmGpX3C
X-Gm-Gg: AZFdTZdPCDIBdhDofrY+VEVqh8mCcLGu3CBkQhmeoY1JAuKjMTUnVah493O9nOoOcur
	xpNqJGPZMaHTanqYf+9n9DF/bZuo2HuBIv7c5fEjLQRQ7d2rIQyFvkQ/AcOYcQOrehx6kl7323P
	Aw02KDrRm3bPDPcBQG3kkzNMvVChtqb7kTi5v1zprcLwhK9VxgrELNq4GI+OoL7v93ucd0h+SO6
	NDbfORQSuO/PMerxTYBolTfTlQkusccrZrukggZf4ZWLzZ7C+AJ8wJ2DiP0YSR6qv5nPdo0jl2H
	DH0GURYXUJOE71U7V/72fGN/rX2MLIw1a9gF34FT4K0NSvO19PQnk36KqddtLRL58RRTys2TAXq
	pl/jBcGsVQqHycuZ0EHkoMnpok7QDUxzPIx8RlXdMGEah7wpsEUHMCZuQmb/YG3Mnj4DxOUPw8V
	bNNl/fo7Q0GSTFQBUaoYE4GMqVgyKONKzWroNAwffmzgQ75uRbE7jYNvNcGXeQsYGW6FKUETPVF
	XgtguEZCVkY/SJxZQ1ituFXhMfz1/gnQHLDXhWeCHfIz2QjA+hkGrABE18AZRbGmqoMz6T6Y06E
	v7Lb1nuO+mq0lsFEZlBAo6Z1Cf13IadOqTl9Bo8Mzg==
X-Received: by 2002:a05:6a00:929b:b0:8e2:a5ee:b3b5 with SMTP id d2e1a72fcca58-8f246089db3mr4256784b3a.15.1797813984537;
        Sun, 20 Dec 2026 16:46:24 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:24 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: allwinner: add WalnutPi 2B board
Date: Mon, 21 Dec 2026 08:45:33 +0800
Message-ID: <a7ccdd4833ff3c6f44e57d7865192d48bd7481b8.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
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

The WalnutPi 2B is a single-board computer based on the Allwinner T527
(sun55i) SoC.

Hardware summary:
  - Allwinner T527, 8x Cortex-A55
  - AXP717 main PMIC and AXP323 companion PMIC
  - LPDDR4, eMMC, microSD, 8 MiB SPI NOR flash
  - Gigabit Ethernet with RTL8211F PHY
  - AIC8800 SDIO WiFi and UART1 Bluetooth
  - Onboard WCH CH334 USB 2.0 hub on EHCI1/OHCI1 (three ports wired)
  - USB-C OTG (EHCI0/OHCI0 host side), one USB 3.0/USB 2.0 host port
  - Mali GPU, RTC with external 32 kHz clock
  - IR receiver, GPIO status LED, user key

This initial submission enables only what mainline supports today:
UART0 console, four-wire UART1, IR receiver, microSD (mmc0), eMMC
(mmc2), SPI NOR flash (spi0, 2 MHz), GMAC1 RGMII with RTL8211F PHY
and PHY LEDs, EHCI1/OHCI1 with the onboard WCH CH334 hub (the three
USB 2.0 ports), EHCI0/OHCI0 (USB-C OTG host side, unused in peripheral
mode), USB-C peripheral mode, SDIO WiFi (mmc1 with power sequence and
host-wake IRQ, usable with an out-of-tree driver), Mali GPU, RTC,
AXP717/AXP323 regulators, GPIO status LED (PB8) and user key (PB7).
The self-powered CH334 hub is enumerated automatically and needs no DT
node; its fourth downstream port is not wired.

HDMI, display engine/TCON and MIPI DSI0, MIPI CSI0/VIN/ISP, PCIe 2.1,
USB 3.0, the PWM fan and the A523 audio codec are deliberately left out
for now.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun55i-t527-walnutpi-2b.dts | 422 +++++++++++++++++++++
 2 files changed, 423 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts

diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
index d1f768dd64..cb9375d141 100644
--- a/arch/arm64/boot/dts/allwinner/Makefile
+++ b/arch/arm64/boot/dts/allwinner/Makefile
@@ -68,3 +68,4 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-a527-cubie-a5e.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-h728-x96qpro+.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-avaota-a1.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-orangepi-4a.dtb
+dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-walnutpi-2b.dtb
diff --git a/arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts b/arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts
new file mode 100644
index 0000000000..4581b534e3
--- /dev/null
+++ b/arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts
@@ -0,0 +1,422 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 Mikhail Kalashnikov <iuncuim@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sun55i-a523.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "WalnutPi 2B";
+	compatible = "walnutpi,walnutpi-2b", "allwinner,sun55i-t527";
+
+	aliases {
+		ethernet0 = &gmac1;
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	ext_osc32k: clock-32k {
+		#clock-cells = <0>;
+		compatible = "fixed-clock";
+		clock-frequency = <32768>;
+		clock-output-names = "ext_osc32k";
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		user-button {
+			label = "KEY";
+			linux,code = <KEY_OK>;
+			gpios = <&pio 1 7 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PB7 */
+			debounce-interval = <10>;
+		};
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led {
+			function = LED_FUNCTION_STATUS;
+			color = <LED_COLOR_ID_BLUE>;
+			gpios = <&pio 1 8 GPIO_ACTIVE_HIGH>; /* PB8 */
+			default-state = "on";
+		};
+	};
+
+	wifi_pwrseq: pwrseq {
+		compatible = "mmc-pwrseq-simple";
+		clocks = <&rtc CLK_OSC32K_FANOUT>;
+		clock-names = "ext_clock";
+		reset-gpios = <&r_pio 1 1 GPIO_ACTIVE_LOW>; /* PM1 */
+	};
+
+	reg_vcc5v: regulator-vcc5v {
+		/* board wide 5V supply from the Type-C port */
+		compatible = "regulator-fixed";
+		regulator-name = "vcc-5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&gmac1 {
+	phy-mode = "rgmii-id";
+	phy-handle = <&ext_rgmii_phy>;
+	phy-supply = <&reg_cldo3>;
+	tx-internal-delay-ps = <100>;
+	rx-internal-delay-ps = <100>;
+	status = "okay";
+};
+
+&gpu {
+	mali-supply = <&reg_dcdc2>;
+	status = "okay";
+};
+
+&ir {
+	pinctrl-names = "default";
+	pinctrl-0 = <&ir_rx_pin>;
+	status = "okay";
+};
+
+&mdio1 {
+	ext_rgmii_phy: ethernet-phy@1 {
+		compatible = "ethernet-phy-id001c.c916";
+		reg = <1>;
+		reset-gpios = <&pio 9 16 GPIO_ACTIVE_LOW>; /* PJ16 */
+		reset-assert-us = <10000>;
+		reset-deassert-us = <150000>;
+
+		leds {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			led@0 {
+				reg = <0>;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+			};
+
+			led@1 {
+				reg = <1>;
+				color = <LED_COLOR_ID_AMBER>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+			};
+		};
+	};
+};
+
+&mmc0 {
+	vmmc-supply = <&reg_cldo3>;
+	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
+	bus-width = <4>;
+	status = "okay";
+};
+
+&mmc1 {
+	bus-width = <4>;
+	mmc-pwrseq = <&wifi_pwrseq>;
+	non-removable;
+	vmmc-supply = <&reg_aldo3>;
+	vqmmc-supply = <&reg_bldo1>;
+	status = "okay";
+
+	wifi@1 {
+		reg = <1>;
+		interrupt-parent = <&r_pio>;
+		interrupts = <1 0 IRQ_TYPE_LEVEL_LOW>; /* PM0 */
+		interrupt-names = "host-wake";
+	};
+};
+
+&mmc2 {
+	bus-width = <8>;
+	cap-mmc-hw-reset;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	non-removable;
+	vmmc-supply = <&reg_cldo3>;
+	vqmmc-supply = <&reg_cldo1>;
+	status = "okay";
+};
+
+&mmc2_pins {
+	drive-strength = <40>;
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
+
+&pio {
+	vcc-pb-supply = <&reg_cldo3>;	/* via VCC-IO */
+	vcc-pc-supply = <&reg_cldo1>;	/* eMMC I/O */
+	vcc-pd-supply = <&reg_dcdc4>;
+	vcc-pe-supply = <&reg_dcdc4>;
+	vcc-pf-supply = <&reg_cldo3>;	/* SD card I/O */
+	vcc-pg-supply = <&reg_bldo1>;	/* WiFi I/O */
+	vcc-ph-supply = <&reg_cldo3>;	/* via VCC-IO */
+	vcc-pi-supply = <&reg_dcdc4>;
+	vcc-pj-supply = <&reg_dcdc4>;
+	vcc-pk-supply = <&reg_dcdc4>;
+};
+
+&r_i2c0 {
+	status = "okay";
+
+	axp717: pmic@35 {
+		compatible = "x-powers,axp717";
+		reg = <0x35>;
+		interrupt-controller;
+		#interrupt-cells = <1>;
+		interrupts-extended = <&nmi_intc 0 IRQ_TYPE_LEVEL_LOW>;
+		vin1-supply = <&reg_vcc5v>;
+		vin2-supply = <&reg_vcc5v>;
+		vin3-supply = <&reg_vcc5v>;
+		vin4-supply = <&reg_vcc5v>;
+		aldoin-supply = <&reg_vcc5v>;
+		bldoin-supply = <&reg_vcc5v>;
+		cldoin-supply = <&reg_vcc5v>;
+
+		adc {
+			compatible = "x-powers,axp717-adc";
+			#io-channel-cells = <1>;
+		};
+
+		battery-power {
+			compatible = "x-powers,axp717-battery-power-supply";
+			/* no battery */
+			status = "disabled";
+		};
+
+		regulators {
+			/* Supplies the "little" cluster (1.4 GHz cores) */
+			reg_dcdc1: dcdc1 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-cpul";
+			};
+
+			reg_dcdc2: dcdc2 {
+				regulator-always-on;
+				regulator-min-microvolt = <920000>;
+				regulator-max-microvolt = <920000>;
+				regulator-name = "vdd-gpu-sys";
+			};
+
+			reg_dcdc3: dcdc3 {
+				regulator-always-on;
+				regulator-min-microvolt = <1160000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-dram";
+			};
+
+			reg_dcdc4: dcdc4 {
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vdd-io";
+			};
+
+			reg_aldo1: aldo1 {
+				/* not connected */
+			};
+
+			reg_aldo2: aldo2 {
+				/* not connected */
+			};
+
+			/* supplies the I2C pins for this PMIC */
+			reg_aldo3: aldo3 {
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-pl";
+			};
+
+			reg_aldo4: aldo4 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pll-dxco-avcc";
+			};
+
+			reg_bldo1: bldo1 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pg-wifi";
+			};
+
+			reg_bldo2: bldo2 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-dram-1v8";
+			};
+
+			reg_bldo3: bldo3 {
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-codec-hdmi";
+			};
+
+			reg_bldo4: bldo4 {
+				/* not connected */
+			};
+
+			reg_cldo1: cldo1 {
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pc-emmc";
+			};
+
+			reg_cldo2: cldo2 {
+				/* not connected */
+			};
+
+			reg_cldo3: cldo3 {
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-codec-eth-sd";
+			};
+
+			reg_cldo4: cldo4 {
+				/* not connected */
+			};
+
+			reg_cpusldo: cpusldo {
+				/* supplies the management core */
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <900000>;
+				regulator-name = "vdd-cpus";
+			};
+		};
+
+		usb-power {
+			compatible = "x-powers,axp717-usb-power-supply";
+		};
+	};
+
+	axp323: pmic@36 {
+		compatible = "x-powers,axp323";
+		reg = <0x36>;
+		#interrupt-cells = <1>;
+		interrupt-controller;
+		vin1-supply = <&reg_vcc5v>;
+		vin2-supply = <&reg_vcc5v>;
+		vin3-supply = <&reg_vcc5v>;
+
+		regulators {
+			aldo1 {
+				/* not connected */
+			};
+
+			dldo1 {
+				/* not connected */
+			};
+
+			/* Supplies the "big" cluster (1.8 GHz cores) */
+			reg_dcdc1_323: dcdc1 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-cpub";
+			};
+
+			/* DCDC2 is polyphased with DCDC1 */
+
+			reg_dcdc3_323: dcdc3 {
+				regulator-always-on;
+				regulator-min-microvolt = <1000000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-name = "vdd-npu";
+			};
+		};
+	};
+};
+
+&r_pio {
+/*
+ * Specifying the supply would create a circular dependency.
+ *
+ *	vcc-pl-supply = <&reg_aldo3>;
+ */
+	vcc-pm-supply = <&reg_aldo3>;
+};
+
+&rtc {
+	clocks = <&r_ccu CLK_BUS_R_RTC>, <&osc24M>,
+		 <&r_ccu CLK_R_AHB>, <&ext_osc32k>;
+	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
+	assigned-clocks = <&rtc CLK_OSC32K>;
+	assigned-clock-rates = <32768>;
+};
+
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pc_pins>, <&spi0_cs0_pc_pin>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <2000000>;
+	};
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pb_pins>;
+	status = "okay";
+};
+
+&uart1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart1_pins>, <&uart1_rts_cts_pins>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
+&usb_otg {
+	/*
+	 * The USB-C port is the primary power supply; VBUS control is not
+	 * wired in mainline (AXP717 has no drivevbus), so the port can only
+	 * act as a USB device powered from the host side.
+	 */
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usbphy {
+	status = "okay";
+};
-- 
2.56.1

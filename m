Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381066;
	b=BP0k4OKstNGEzUretH1akz0Rx71Gr1CUT/st9aAxPv7TVaez73UHKiN5JI7YUhJuz7k1
	 6ooISM9zH0olE4Iy42ZPR5XSon7d9ctDVLgSx0Va+CPCp6/zDl71RdGM7/bqORjoesVnf
	 lpognvg5CQ2WrSOc78yO4qNvN4lfv/CUl54DnzIWQUxshqNKYtLGCXAz7TeOXoEpgW23b
	 4INgHXu+oTIZ7Q0sxQ5qWwciuQlZXg5+Wtr+IIi+ewoordvlHkacXXh0d2X1T+O1h8pYa
	 8/5KLzg0Rpf3CDlz1xEj6hDdC7i9k5SJwHTJ/UuLBLeafvboePfpamuCrVNTeibufRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XgAgz3UklWHel5GimHg1bmIogP4HBgNeFoL++xPT4rg=;
	b=AasSsHF9/gaKcD5TN8lNsHZ8ZVKx+DiirwlXxcVUtwRVe3KZDqLVE1W/L1p0Z9okis5z
	 MWR006mevVuE7+wEnndozPvp7NFLEpGacph1zFTXvb+0I7seGn9R1EWFN0hdQxEE9/8pO
	 Ss5BW/650VPsh7c0m4fNldxP5ACZD7BgU3G2RcJfStT1j7Pxrv6m8LzK50nCihA1AxwVM
	 XE0sa7oUllpog09imP1dPGXMF+Mw3RpxYzNr8o9cMgDNFB+4npaSn48iKPxuGjrsl0Yg3
	 73xfjVGZPzyDlkYV54ES0yh3jzeUD7HU2QwoXI9/U6hJwmy/YMaR3iy5cIRyjIq290A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAu+nZEX;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D477606A32C
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D477606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAu+nZEX
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso429177a91.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381065; x=1796985865; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgAgz3UklWHel5GimHg1bmIogP4HBgNeFoL++xPT4rg=;
        b=YAu+nZEXarOqWZQAK2cbfNH2JRrObehQPPFQdOQ2BlWDzzZhal/h1LSCIK2xmO8W4H
         PhDMv0yYyEe6MUBltQYFI/99zphRdE1rhSZ77jf1de3Y1K7ZnDghGN0V9B4tUjONELYw
         ZH4hqIZg+CKrm6kxEbwqoKWbg7vSoexmgo94lAFIoiCUXgymPKVmuJAsfb6mFtmUmSJn
         ehPM+exrcbcUYW2Zf5oLjALq4BoCh1YXTXcdRiY/RmSqubGoBkl7KNMwil9vsHfilMsL
         9JfpSgNy+d2qUWo5KOqqSKCyzltT/wDUHpHa5MmSa2vIIUMBg3TaN44qkUilcSD35rAy
         loyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381065; x=1796985865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XgAgz3UklWHel5GimHg1bmIogP4HBgNeFoL++xPT4rg=;
        b=ZgVkkUy9bEE4SyxapAB6zmekRcLWTs5m1Bld0Wi2a4zLfW5r7OBkY9UlXG1yQ4E8PH
         QzPay0Fvp6mJzzWQEBXb9nk+YdWvQocb1NGNLkGyIyYZP6c0/jLlTwR5/o1KLfYrYi5D
         nqOw41W3EaC4LZKMbJPmIM711Fo+Jb0EHzcEMD1A/ZAwFj/zdz8oCVADjlaCvUAtgcwf
         9QS1OJQuP73IRIc5bdaWXIoe0Iay7+7X2mdUbqphloCpb8SYoQcgq7yprVr2TjRiwoQ5
         6wTQMEtvGh3GmeVAqI1V1sJNVQEwHSiv6WgF8kUviiA2vCM+l5uA+dnahKDDLiu81L50
         cAHA==
X-Forwarded-Encrypted: i=1; AL+hErEOFAIOuhw6wzs0l2Axr4Mbjg2sD5DeYylVFzUAK9LZk8Z1zWTQ5jH8jb8jCrCyWjjhXic7JQF+/PZ+Vw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Uz/BJsMteKTcOhgbcKqdYAy/QtlSND3z1CyDJmgu1pZehRLWt
	VfSZDfzNB9RzwPTwWuF2bLjGOzUBodwZFaoOj5UFZ3z8o8cNHFmGE/mu
X-Gm-Gg: AZFdTZdfwYBzkjgeTgem92b+PG0AkSZn+DqLMz509qgYo5y9OIUOXPqg9ASdpFHnbSU
	nZWHW+Z6cm8J4MoZp0oYpAClV4f91DxvWZrKNvyH0xCnMV1xF6dgBy9tSTXuZ+vsNDDCf/z/kEm
	a0IJgNOeDM2CBxlcC/bIk89RHhxpJoZH+kd2SBRqgN1FtZheTbHireLCDLArQlZKyGO4onub/qt
	1IDjqOV0WAItma9ys02Hn9At2TVgWeYF5WAzhW622oz/jzJj7Qcq8dRNRA5PdGeabA6Rk+JRzI1
	DNBuYIICwj7wNfgfB+PdG3XnahwE1gBKtuCBDPYwN8ABBfUAA/Pg4Bp806MVl0Nye7bG3lzT3zr
	woc1cYFqKET2ue7A1s6GbMbEQvA25WdQJvaRmPYp9VawEYLuBNLyLYThux/f3T/BGB11jlE4M2Z
	Zqo3/cdZ9i2Oq5+hf/KD3zyf5rIQoPaf8QJD2TnrTzCjCV/oo96MLC/7kcP80+MTpVtf8SR+ADC
	ieb5R85zdv5GjLXgIEEo+FCl3JKYykH+JsaVPa97Nr9QKtLnvRAsFXhCeCIAoZV9ZJ7lf1B
X-Received: by 2002:a17:90b:1641:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b5e0603d30mr1463056a91.24.1796381064926;
        Fri, 04 Dec 2026 02:44:24 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:44:24 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 5/5] arm64: dts: allwinner: sun55i: add thermal sensors
Date: Fri,  4 Dec 2026 18:43:06 +0800
Message-ID: <662a31b046d756f60cd58253bc06cc519b35a6af.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has two temperature controllers, THS0 and THS1.
THS0 has only one temperature sensor, which is located in the DRAM
controller.

THS1 does have 4 sensors:
ths1_0 - "big" cores
ths1_1 - "little" cores
ths1_2 - gpu
ths1_3 - npu

Add the thermal sensor configuration and the thermal zones.
Trips temperature, polling-delay and sustainable-power parameters are
derived from the manufacturer's BSP.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi | 172 ++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ff..ced544154 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/sun55i-a523-r-ccu.h>
 #include <dt-bindings/power/allwinner,sun55i-a523-ppu.h>
 #include <dt-bindings/power/allwinner,sun55i-a523-pck-600.h>
+#include <dt-bindings/thermal/thermal.h>
 
 / {
 	interrupt-parent = <&gic>;
@@ -26,6 +27,7 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0x000>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu1: cpu@100 {
@@ -33,6 +35,7 @@ cpu1: cpu@100 {
 			device_type = "cpu";
 			reg = <0x100>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu2: cpu@200 {
@@ -40,6 +43,7 @@ cpu2: cpu@200 {
 			device_type = "cpu";
 			reg = <0x200>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu3: cpu@300 {
@@ -47,6 +51,7 @@ cpu3: cpu@300 {
 			device_type = "cpu";
 			reg = <0x300>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu4: cpu@400 {
@@ -54,6 +59,7 @@ cpu4: cpu@400 {
 			device_type = "cpu";
 			reg = <0x400>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu5: cpu@500 {
@@ -61,6 +67,7 @@ cpu5: cpu@500 {
 			device_type = "cpu";
 			reg = <0x500>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu6: cpu@600 {
@@ -68,6 +75,7 @@ cpu6: cpu@600 {
 			device_type = "cpu";
 			reg = <0x600>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 
 		cpu7: cpu@700 {
@@ -75,6 +83,7 @@ cpu7: cpu@700 {
 			device_type = "cpu";
 			reg = <0x700>;
 			enable-method = "psci";
+			#cooling-cells = <2>;
 		};
 	};
 
@@ -380,6 +389,30 @@ gpadc: adc@2009000 {
 			status = "disabled";
 		};
 
+		ths1: thermal-sensor@2009400 {
+			compatible = "allwinner,sun55i-a523-ths1";
+			reg = <0x02009400 0x400>;
+			interrupts = <GIC_SPI 62 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&ccu CLK_BUS_THS>, <&ccu CLK_GPADC1>;
+			clock-names = "bus", "mod";
+			resets = <&ccu RST_BUS_THS>;
+			nvmem-cells = <&ths_calibration0>, <&ths_calibration1>;
+			nvmem-cell-names = "calibration", "calibration-second-part";
+			#thermal-sensor-cells = <1>;
+		};
+
+		ths0: thermal-sensor@200a000 {
+			compatible = "allwinner,sun55i-a523-ths0";
+			reg = <0x0200a000 0x400>;
+			interrupts = <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&ccu CLK_BUS_THS>, <&ccu CLK_GPADC0>;
+			clock-names = "bus", "mod";
+			resets = <&ccu RST_BUS_THS>;
+			nvmem-cells = <&ths_calibration0>, <&ths_calibration1>;
+			nvmem-cell-names = "calibration", "calibration-second-part";
+			#thermal-sensor-cells = <0>;
+		};
+
 		wdt: watchdog@2050000 {
 			compatible = "allwinner,sun55i-a523-wdt";
 			reg = <0x2050000 0x20>;
@@ -611,6 +644,14 @@ sid: efuse@3006000 {
 			reg = <0x03006000 0x1000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			ths_calibration0: ths-calibration0@38 {
+				reg = <0x38 0x8>;
+			};
+
+			ths_calibration1: ths-calibration1@44 {
+				reg = <0x44 0x8>;
+			};
 		};
 
 		gic: interrupt-controller@3400000 {
@@ -1145,4 +1186,135 @@ npu: npu@7122000 {
 			power-domains = <&ppu PD_NPU>;
 		};
 	};
+
+	thermal-zones {
+		cpu0-thermal {
+			polling-delay-passive = <100>;
+			polling-delay = <1000>;
+			thermal-sensors = <&ths1 1>;
+			sustainable-power = <1200>;
+
+			trips {
+				cpu-trip-0 {
+					temperature = <70000>;
+					type = "passive";
+					hysteresis = <0>;
+				};
+
+				cpu0_target: cpu-trip-1 {
+					temperature = <90000>;
+					type = "passive";
+					hysteresis = <0>;
+				};
+
+				cpu-trip-2 {
+					temperature = <110000>;
+					type = "critical";
+					hysteresis = <0>;
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu0_target>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		cpu4-thermal {
+			polling-delay-passive = <100>;
+			polling-delay = <1000>;
+			thermal-sensors = <&ths1 0>;
+			sustainable-power = <1600>;
+
+			trips {
+				cpu-trip-0 {
+					temperature = <70000>;
+					type = "passive";
+					hysteresis = <0>;
+				};
+
+				cpu4_target: cpu-trip-1 {
+					temperature = <90000>;
+					type = "passive";
+					hysteresis = <0>;
+				};
+
+				cpu-trip-2 {
+					temperature = <110000>;
+					type = "critical";
+					hysteresis = <0>;
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu4_target>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		gpu-thermal {
+			polling-delay-passive = <100>;
+			polling-delay = <1000>;
+			thermal-sensors = <&ths1 2>;
+			sustainable-power = <2400>;
+
+			trips {
+				gpu-trip-0 {
+					temperature = <60000>;
+					type = "passive";
+					hysteresis = <0>;
+				};
+
+				gpu-trip-1 {
+					temperature = <90000>;
+					type = "passive";
+					hysteresis = <0>;
+				};
+
+				gpu-trip-2 {
+					temperature = <110000>;
+					type = "critical";
+					hysteresis = <0>;
+				};
+			};
+		};
+
+		npu-thermal {
+			polling-delay-passive = <100>;
+			polling-delay = <1000>;
+			thermal-sensors = <&ths1 3>;
+
+			trips {
+				npu-trip-0 {
+					temperature = <110000>;
+					type = "critical";
+					hysteresis = <0>;
+				};
+			};
+		};
+
+		ddr-thermal {
+			polling-delay-passive = <0>;
+			polling-delay = <0>;
+			thermal-sensors = <&ths0>;
+
+			trips {
+				ddr-trip-0 {
+					temperature = <110000>;
+					type = "critical";
+					hysteresis = <0>;
+				};
+			};
+		};
+	};
 };
-- 
2.56.1


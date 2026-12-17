Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538373;
	b=P49yU4X/hHJQnwj2Q/fo+t8zSzMpTrjrT8ThGldy+pQFBs0JEbKMEtH5VlYLWbLKQ3WT
	 pgnJANEV56QDLiTuJYEnSAJZp3RVcMZFqtfdPTHmI9M8rxlnj+Na7tjUHYTxp7y1rRJ8G
	 /MMZosCQnD2UQRQU1CDDDwfrfzOTIsLogTNjBhZlB5FQc7VDF7xpkiwBXIMlBGOe6ovfz
	 NLzrwHoMLbVm3ENOhC4N807MsfkbdgdjowyHQozUxEuzfdyq4TIevGUpHJ7cAG7+IDXgr
	 2FaxzmabFfnUJhKCDwdmh7ic58sH3Jw2/tI3f9/I7RYE7ZSgo+WlnyMvzc4WliTOezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
	b=w5bj/DbHxeYHrcdyNRQ+wF/IlBk5gm7l5YMTDbFKJc6bPUZpr1ztLJPBrf62N9RW6kjH
	 q/4LqGaE1HRpW+GKlA6eP6WPvaGjgyPK2jOPiLeV54o1TKY8zaVh5eW6FNq7NCEAhyciL
	 FwW5A0WjQ2illWrwWoWLi6r0Vp9vIIyfTj16QESVCoX29dOMfF0ZKG8C6iqV5Kizf0pBS
	 rA92+1U9monl7iQGqyfphpSp9wzKkbCNSBC/b7KJhc18rfjSBS9wqEuYeGU+gLxf0qNz2
	 pJeJ3uMLzNqLbXyD9dO5P1FklcGeedZbWJaN/X31vtqJAGC0G88jI7QHowul7OVGuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BcHZHs7i;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F7D606A68F
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 20:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F7D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BcHZHs7i
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so768598f8f.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 12:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538372; x=1798143172; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=BcHZHs7iEAhfIM7Xo9MttmVw4dLq77UB4ZqB3bZglF//QBHoP8+3Sdq+DHGIttL+WM
         SQprHPhuQNuvNDHutZZRNrdH6xFCmiTZfEcyqer8L+jz5eMQCmODyYmbYPWbwebjngdk
         EZOX63AjL5fuLJoWfZiTrMdWzeCzGMUrnRV8JNsx4fRs14/1+NvuY/DLv7g1gM4wQ14Q
         Gn98EfD4/5ueDGj9esAp4GJW3XE6GalbZMF1iAlnMvctF6pL5m+OTqF7FkPHgwqqVpgI
         CVzkiG6hWkDJiS0bfrmvU4VrCFGrOyEmTCO8KO6xj8BKuvfYlUNxw4AWgwXOTwa8RsAl
         uhJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538372; x=1798143172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=gFAuYQ0dbbGncQXVCv4X9Nl/tnF0PeNULwRXegEjeeZMH0pTH+c3wsdHCHiXhOGCH+
         ZxS03vkuZkYBxQarNYndSZjzjpDOVE8iM3/HTcbiL4Q7JaQWoNUuD3hglHruCtGXRpyg
         MieTC/whtbdFVbYcbO2w0lLEFbb+OPsiqNMzKPL7BegeVvERevbbYeMdJvxBFtIb6KCt
         /3p63H4C8PJKbTzq+IXBFzmpN0XYqklvHYFk3rKq1THgbpHofK8V+POpBFfHaCnXf7wY
         PiGppl01L6eDd3zHiJY4pu2VmZ0B5IfxV4VyJCqvbzGjPi0R87qJ3vOQu0iPFbLg6mF5
         eFQQ==
X-Forwarded-Encrypted: i=1; AL+hErGDetveNIJfDebF6IP/7guBGirC3LoWOXg3SlNNliGXDsU0giGukMTsbMz0gml6bZOxtQb16wOE+isSLA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH265ixeU+Vn5TXrtmIEvhDWsLoZVjlAyXBWl8m7fOA8mAI0a51
	8LYOClmGDrv8cEcbt1C4WBrhcrczFn5DS4aR+ZJ60wXokfcUCpIcvzt71WrG0rbFzwA=
X-Gm-Gg: AZFdTZfSI+lh0+jQDYhqD+5XoTARd0EJFSxthcADue5DvpKMMN6M4adgBsRn8Oj7SsV
	Q6/Vh+IbMA1yXbSDJ2+LwIlu6Vg2meLKkffFrK4t51/NJvPCLvYOyMeuuGA0NJWsGGbE+gcIgRC
	7parh9aHr/mhPF4DD4D4SkSuhbQ2HWcNKIVCf/KU0D754TwpF+fTxkq5yCbGb4ouquROwLHLwPB
	/u+A+r+/r4CSsjc4iBHync+OfbZbRKRElaQHVq1dYKCLBmFrxM1ETbMGzfFa2fzzJZHcFphvLd2
	X3SHQRDvuXUL1Cbx4oXJvloiAh5ptZbZ37iDSOwNmEbxoFyTYdzYyYJMQPRybqrJdo+ofTTkeSc
	EDKRyKEYt2rxy4VnNtcVf8wdLQfHmGCn8Oum9hUDysR15jM6Gx4ZJuafL4C29fyPJc8bZ3hmFA3
	JbGQilhbMUXwo+u+uhsYRzoZWaYMD8K+nzA1cXB5h0dgJ7Sh9T2PLb2iNyDSCRCb73V8oYsuU35
	SljN9mybm5PX+G0lsZMVhls1xbCNKBZPeyhadypMn+y0fqSSRhBvaW/Knjexs/NKAPs0oFBQIht
	yq2qN4eAcUgTZJDSE8ND1BYokQPH34a+6y9q2fyfi0o9sOjuurqC6yjDRyyIhQvdjb787Q==
X-Received: by 2002:a05:600d:10:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bd9e0cc90cmr45149115e9.17.1797538371811;
        Thu, 17 Dec 2026 12:12:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm231971535e9.0.2026.12.17.12.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:43 +0100
Subject: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3896; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=eilfiDYRPy0esYFlXSCWhDXadlJ+Tobn8s5q2c7LNak=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvb38qUuHE8JDpgzqeLsqoKuW0eCTv5IuutcqTZ1o
 oPhk9lFHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIeQojw/ImgX06Ncy5Sbta
 bk+LcMlq5NFJcnibMuFxFue7pFmeMxgZtijcWHVnruTqPyeWWfsuDRO7ddU/Wyj17K7uVz36X9W
 EmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The A733 has five SPI controllers with the same IP as the A523.
Like the A523, one of them (spi1) also supports DBI mode.

Add device nodes for them, and the spi0 pin groups on port C.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 108eb3103109..d1988d7930bc 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -197,6 +197,22 @@ mmc2_pins: mmc2-pins {
 				allwinner,pinmux = <3>;
 			};
 
+			/omit-if-no-ref/
+			spi0_pins: spi0-pins {
+				pins = "PC12", "PC2", "PC4";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
+			/omit-if-no-ref/
+			spi0_cs0_pins: spi0-cs0-pins {
+				pins = "PC3";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
 			uart0_pb_pins: uart0-pb-pins {
 				pins = "PB9", "PB10";
 				function = "uart0";
@@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
 			status = "disabled";
 		};
 
+		spi0: spi@2540000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02540000 0x1000>;
+			interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 23>, <&dma 23>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi1: spi@2541000 {
+			compatible = "allwinner,sun60i-a733-spi-dbi",
+				     "allwinner,sun55i-a523-spi-dbi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02541000 0x1000>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 24>, <&dma 24>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi2: spi@2542000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02542000 0x1000>;
+			interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 25>, <&dma 25>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi3: spi@2543000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02543000 0x1000>;
+			interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 26>, <&dma 26>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		gic: interrupt-controller@3400000 {
 			compatible = "arm,gic-v3";
 			reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
@@ -736,5 +813,20 @@ rtc: rtc@7090000 {
 			clock-names = "bus", "hosc", "ahb";
 			#clock-cells = <1>;
 		};
+
+		r_spi: spi@7092000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x07092000 0x1000>;
+			interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 53>, <&dma 53>;
+			dma-names = "rx", "tx";
+			resets = <&r_ccu RST_BUS_R_SPI>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
 	};
 };

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538371;
	b=Ft7jnaPn+AbNB9vVs4SmMhcf18WIGxJtDUjhDRA57kRE3XkizL8jpyBaTdZyJGwvKkHh
	 UoLyUaHggkpT+FOlYcEpvJ3EKhpN+B9f6cU9ER9+uYZKvpWfV6yMwuAUMHjGbLJJN102j
	 lz0V9hTxGjbzNxTiedCeDQ/Lg+KeChCIKxRbWrXEcvSatKotNl42v1/mIgeHA5Fd0llw8
	 LVWya1Kx/SaQZvHYe5O/jnQnR9Okb7fTGcCzzRcqLW8MYSZdFeirT/ecTl4lOatZHU/JM
	 /ETIGjqTFRshulymb0XhPGvsyplGhcoqFvJh83ShbG84GT4Sbqfu1sUXnlew+kKr0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=m6HXtf9bc+mlhm5duV8iWmnWAJgY/5ACumG5liYdI7I=;
	b=0BTv+uXa0le5DQGn+oLjqvB38u5kCDOdl3LyzMGdJJCJOmeaSg6GUcxErGEgq2M1pinK
	 wlpB3iaW0Zm2CeusWIb7wwdKV+mBZuirTzyN2yrrFnIjTFY1ZtY4skOpfI1qUWq5a/cN0
	 PcJgsv5qIATlYyQ0czpfgVqTn4jRC3kIkfzeiwHzHfBS1c1WKPXpAl1IxfoVJTIRf3ciW
	 P06osovkVLkIq67RSKgrTSw/hgRckg2fIiKzDAWYgD2VTfV2116JbvTKPBLm21lE4+6gq
	 cNwXnIMPXfPCPtEH8VBQ7WvBhtMQlJ3epVXKlsLRyLMNjIQuoH1BMSu0BQHzlWr6H7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OT3y2zJq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78724606A333
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 20:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78724606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OT3y2zJq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11852815e9.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 12:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538370; x=1798143170; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6HXtf9bc+mlhm5duV8iWmnWAJgY/5ACumG5liYdI7I=;
        b=OT3y2zJq/4olcQgWKE1OfVMP276kq58o2fnDV8Ywhjk5JoA7i2cSATtTEnMr8WxIGs
         z/Rq8Bx2mG+S/hKOF2M3+jZSEP3qGmbSJIm4E3c0j7hJGMuA5mmuRESUf0d2lm7Uida2
         ZMa0zmlxS/xIuM8lRcIekuqmLMEt4Xz08XAqrbQrBUtLI5Zcao/NkYVz5y9b+Id9/Ux8
         doWAezG4EVyVau8jBGoUn4vIBAsrscvpEuvYW61o6cmOgEosVX1I2OWVmGJTz9n2bXK+
         OzoLZ7NlCofGs+qfyOPy/fsb1EESATJidYZ70Uvd1eb/GxChhI95ingue2N/tviraRKv
         FIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538370; x=1798143170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6HXtf9bc+mlhm5duV8iWmnWAJgY/5ACumG5liYdI7I=;
        b=koedOgEDFE+DPOtVfa6EWvpgNQTfJXbS3N/NQbQe8kMiITbv9gIFA0ID26gGbqPbdZ
         bAKXLiH7+CxhPPlaxINH0L2udUhPy+4wUoMK4KkKYNshevg0PZl+ndSlBvGfRc35sCr7
         xVir0Yf0WPYw7QkZYiayGUyeHakSEW4nPDCVOM2izIGaX6q2c5jIZJwPBiLrhFkVyE9b
         bdVzuK6fCfh4Ruv6DqYS93cDFk1MkdFxXOuoTb3W4lLR2KjvMBM80z2di84BIVc/gbIY
         k4RuEg3KP0sBrBTgbwR5iNfWUKQqun/czdhC+pGg1q7Qiz8fQrNDuYIsWLmeo2oF0Poy
         EXYw==
X-Forwarded-Encrypted: i=1; AL+hErFdWQIXzQwjXNcJTcrvrotezQ2/k/aYQtf/QLPAgQ9Gse/gczaAX/NcrX+XHPo8zkiEBCy85z2BP711rA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEP7pFTWRMORYA4fOmbvsZ0ftV+eZEiEl2iigAqOXZLFEs8OFkR
	qSaJxDe9r9L9VdYCvR5wwuoGAGfFOt0hOcPIRKSNxC0PuVyv65gFlzKsArb1GDoLlSA=
X-Gm-Gg: AZFdTZeIuY1tmAXs9IY0IdZTpy1PyxCSxEWYUwthr9Y0nLdeUhXYrnRse6s6iUcgVXK
	u27miTxsvJUtD9D44pIzouUZb6V5NbdhCzvYhTvC5FwJz8CKvR2dvfuSGElqV3ulqDNk49PhK+Q
	OTwpUvD+du+ffGYc5MoaThwRXVRETDEk5F0NPb+fU3XLkjuDvjU70P3Z/mM8IHuHLHWz5fiB/42
	zpWT+pAyaVN9NNaSrWQ+cpAZraM6CRM5k6UhdH1h/1ztiL6HYtG8lux5wx6Jl7lpu2kiMs2vqcn
	McVIzvmVeTBh0Vlkzhdl7F3/sPefUh4Pe4J0WJN3SWC696zMFYAH7C3Z26WxNXMuBBUInIgQNwk
	C6UE7FDnEeOs3OgaQXZLbHPFD0okQ25MyeqT055z1k04mMgRozPV58wJTcUkLw0TzElQ6Uaxuzz
	RdYkhkeanOTrh6XVwHU4kg6dgjG9f7Y3E06bxTwdm8SYnnW7RAg6/abNhg4dw99nM3VauNVdvTV
	4qu876dRA3rg6nS0mxHFRj1UGqOS1M07Cm7fzx5iT6+9M18jAbRwxv/9IXCiDmjutG50QCMz4XO
	m0fymQH54NbY0SPnWHtmuQNyB0hjYRGxt/FGnDp53VqrT2guh5oKCSxv2RiAUNq1m7AMkpJ4llm
	DyVPmJi9bbZlk/sU=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr49014315e9.18.1797538369947;
        Thu, 17 Dec 2026 12:12:49 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm207289435e9.4.2026.12.17.12.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:49 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:42 +0100
Subject: [PATCH 1/3] arm64: dts: allwinner: sun60i-a733: add dma support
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
Message-Id: <20261217-a733-dma-spi-v1-1-6c4db198b44e@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8223; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=jQzCciC75b5VOcHhMqqyDL4JnLcEUdMdsZwWI1rNpGc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvbFk1iOHNFgTZeezxd3co8kz5vVM1x2bn2xIpHb8
 NezH/XzO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRd8qMDPOaH3rfLEvSuFPa
 sdfvdKaxuWjd6nldTWvK/fw+vGYVT2JkeNSc99RHwWBH9NyJWeICj13XrLp1OGRLvYiigkOxBYM
 FKwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Add the main DMA controller and the request lines of the UART
and I2C controllers.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e2222379765c..108eb3103109 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -223,6 +223,8 @@ uart0: serial@2500000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART0>;
 			resets = <&ccu RST_BUS_UART0>;
+			dmas = <&dma 14>, <&dma 14>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -235,6 +237,8 @@ uart1: serial@2501000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART1>;
 			resets = <&ccu RST_BUS_UART1>;
+			dmas = <&dma 15>, <&dma 15>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -247,6 +251,8 @@ uart2: serial@2502000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART2>;
 			resets = <&ccu RST_BUS_UART2>;
+			dmas = <&dma 16>, <&dma 16>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -259,6 +265,8 @@ uart3: serial@2503000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART3>;
 			resets = <&ccu RST_BUS_UART3>;
+			dmas = <&dma 17>, <&dma 17>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -271,6 +279,8 @@ uart4: serial@2504000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART4>;
 			resets = <&ccu RST_BUS_UART4>;
+			dmas = <&dma 18>, <&dma 18>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -283,6 +293,8 @@ uart5: serial@2505000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART5>;
 			resets = <&ccu RST_BUS_UART5>;
+			dmas = <&dma 19>, <&dma 19>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -295,6 +307,8 @@ uart6: serial@2506000 {
 			reg-io-width = <4>;
 			clocks = <&ccu CLK_BUS_UART6>;
 			resets = <&ccu RST_BUS_UART6>;
+			dmas = <&dma 20>, <&dma 20>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -306,6 +320,8 @@ i2c0: i2c@2510000 {
 			interrupts = <GIC_SPI 11 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C0>;
 			resets = <&ccu RST_BUS_I2C0>;
+			dmas = <&dma 37>, <&dma 37>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -319,6 +335,8 @@ i2c1: i2c@2511000 {
 			interrupts = <GIC_SPI 12 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C1>;
 			resets = <&ccu RST_BUS_I2C1>;
+			dmas = <&dma 38>, <&dma 38>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -332,6 +350,8 @@ i2c2: i2c@2512000 {
 			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C2>;
 			resets = <&ccu RST_BUS_I2C2>;
+			dmas = <&dma 39>, <&dma 39>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -345,6 +365,8 @@ i2c3: i2c@2513000 {
 			interrupts = <GIC_SPI 14 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C3>;
 			resets = <&ccu RST_BUS_I2C3>;
+			dmas = <&dma 40>, <&dma 40>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -358,6 +380,8 @@ i2c4: i2c@2514000 {
 			interrupts = <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C4>;
 			resets = <&ccu RST_BUS_I2C4>;
+			dmas = <&dma 41>, <&dma 41>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -371,6 +395,8 @@ i2c5: i2c@2515000 {
 			interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C5>;
 			resets = <&ccu RST_BUS_I2C5>;
+			dmas = <&dma 42>, <&dma 42>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -384,6 +410,8 @@ i2c6: i2c@2516000 {
 			interrupts = <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C6>;
 			resets = <&ccu RST_BUS_I2C6>;
+			dmas = <&dma 43>, <&dma 43>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -397,6 +425,8 @@ i2c7: i2c@2517000 {
 			interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C7>;
 			resets = <&ccu RST_BUS_I2C7>;
+			dmas = <&dma 44>, <&dma 44>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -410,6 +440,8 @@ i2c8: i2c@2518000 {
 			interrupts = <GIC_SPI 19 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C8>;
 			resets = <&ccu RST_BUS_I2C8>;
+			dmas = <&dma 45>, <&dma 45>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -423,6 +455,8 @@ i2c9: i2c@2519000 {
 			interrupts = <GIC_SPI 20 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C9>;
 			resets = <&ccu RST_BUS_I2C9>;
+			dmas = <&dma 58>, <&dma 58>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -436,6 +470,8 @@ i2c10: i2c@251a000 {
 			interrupts = <GIC_SPI 21 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C10>;
 			resets = <&ccu RST_BUS_I2C10>;
+			dmas = <&dma 59>, <&dma 59>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -449,6 +485,8 @@ i2c11: i2c@251b000 {
 			interrupts = <GIC_SPI 22 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C11>;
 			resets = <&ccu RST_BUS_I2C11>;
+			dmas = <&dma 60>, <&dma 60>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -462,6 +500,8 @@ i2c12: i2c@251c000 {
 			interrupts = <GIC_SPI 23 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&ccu CLK_BUS_I2C12>;
 			resets = <&ccu RST_BUS_I2C12>;
+			dmas = <&dma 61>, <&dma 61>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -546,6 +586,18 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		dma: dma-controller@4601000 {
+			compatible = "allwinner,sun60i-a733-dma";
+			reg = <0x04601000 0x2000>;
+			interrupts = <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_DMA0>, <&ccu CLK_MBUS_DMA0>;
+			clock-names = "bus", "mbus";
+			dma-channels = <16>;
+			dma-requests = <64>;
+			resets = <&ccu RST_BUS_DMA0>;
+			#dma-cells = <1>;
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
@@ -611,6 +663,8 @@ r_uart0: serial@7080000 {
 			reg-io-width = <4>;
 			clocks = <&r_ccu CLK_BUS_R_UART0>;
 			resets = <&r_ccu RST_BUS_R_UART0>;
+			dmas = <&dma 50>, <&dma 50>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -623,6 +677,8 @@ r_uart1: serial@7081000 {
 			reg-io-width = <4>;
 			clocks = <&r_ccu CLK_BUS_R_UART1>;
 			resets = <&r_ccu RST_BUS_R_UART1>;
+			dmas = <&dma 51>, <&dma 51>;
+			dma-names = "tx", "rx";
 			status = "disabled";
 		};
 
@@ -634,6 +690,8 @@ r_i2c0: i2c@7083000 {
 			interrupts = <GIC_SPI 203 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&r_ccu CLK_BUS_R_I2C0>;
 			resets = <&r_ccu RST_BUS_R_I2C0>;
+			dmas = <&dma 47>, <&dma 47>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -647,6 +705,8 @@ r_i2c1: i2c@7084000 {
 			interrupts = <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&r_ccu CLK_BUS_R_I2C1>;
 			resets = <&r_ccu RST_BUS_R_I2C1>;
+			dmas = <&dma 48>, <&dma 48>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -660,6 +720,8 @@ r_i2c2: i2c@7085000 {
 			interrupts = <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH 0>;
 			clocks = <&r_ccu CLK_BUS_R_I2C2>;
 			resets = <&r_ccu RST_BUS_R_I2C2>;
+			dmas = <&dma 49>, <&dma 49>;
+			dma-names = "rx", "tx";
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008746;
	b=TZWt3T/pSwPL6wH/EERhmiifiJicNGHbvgPZcLtPIusYkc+l4jQhol2QNsS54zzuWpN7
	 KpzoJUcYZfkHs+Jp+rfCBh3VOFSpfSJxekIunrJsDNytX775jsX8D4ejdqHDiFKy75I63
	 GYPYYqr8IC5nJOV47nSOXYSzewwPMURhStV4HMW/2nqRJA6k8wNTt1D/ROgiZxbaBRgBy
	 tjrStYm/VKhSXpZA+0JlbaZY0xlgViMcmLGbMVLKBricF0PQ2OE9/DS6LaJOh7uF56AD4
	 VfxrrrS0VI4cb1yPorBtoAQFBs3w+oVH3t219XBF7TtP414QFev7q95u0B6OGw6wiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008746;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NSpC8mm4Bd6yc5HkBaBgQUIBH2OibsERWSzOr0QzBjI=;
	b=WsybPGHPaZu0MvtOx3MHKV6TwrrdPnUQ3sjwmE2nppyB/NIbxtfz7v3ElshVYtt3GJDy
	 j0HG7eOWdNjSawyHeHtyqnc489ro2yKtgreVwdMFchylNwOI5s4BJLw/5Z2L6LPFNu886
	 nQuSeV8t90doPcoNrGazmbvZP95HUDeJCu1Uz5L8tqmgdZNd45L0cY5hnbMLJ0oBy2GlU
	 fiwgXbesPy+nvgY/k7rEpAUkFV4lCsTP2kVuCU/FQjqHaXi0PU58UNUHdf6TIc9vh8egG
	 ERY9f//3i0fZ2xxIED00sA7bXly65mjMASCqWIQZmJqV+w4Wv/idw8zqavGC8gJYGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=bjXbC3sh;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821A0606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 03:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=bjXbC3sh
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 46D3F4585E;
	Mon, 30 Nov 2026 14:18:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796008734;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NSpC8mm4Bd6yc5HkBaBgQUIBH2OibsERWSzOr0QzBjI=;
	b=bjXbC3shKxdCo7e6xp/e6L7/RcvajGsRYXlw0ZzorRXfQNr8R2E4N5JDLuypH2+vXdaUgb
	23gp/bQ5n8OZe9M/uCHubFY/D6ifZ8drQ3AIAlgskBgnLPHaV5PohmoqrW4b9LrRL9SMPs
	dU7V/JywZ17i5Aw1h5dQP+hAT8Iy8VEL0sSZQctcdAcGUlSBQylGX8ZMFZJ5OUtQ8LrPoR
	Lusbx4mSWytdc4DHq6hfjeS6QFlDI0Ep1pqyTClHNoOTh6bHIAFt2oXiKGZsQBGKSWWV57
	1+3mYOZwvGYdPIxEFJftVB4NzYcn5eM20PTfSNUoQMn14N0MCN79KC4MdPeKMQ==
X-GPT-Reason: legitimate_personal_business_communication. The
	message is a technical patch submission related to Linux kernel
	development (arm64, dts, sun60i) which aligns perfectly with the
	sender's domain (d-silva.org) and the recipient's personal mailbox
	(alastair@d-silva.org). There are no phishing indicators, no marketing
	content, no URLs, and the From/Return-Path domains are consistent
	with a known personal/professional identity.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 2/3] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable SPI0 NOR flash
Date: Mon, 30 Nov 2026 14:18:39 +1100
Message-ID: <20261130031840.3709230-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130031840.3709230-1-alastair@d-silva.org>
References: <20261130031840.3709230-1-alastair@d-silva.org>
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

Enable the SPI0 controller and onboard JEDEC SPI NOR flash on Orange
Pi 4 Pro, supplied by AXP318W BLDO1 (1.8 V).

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..0ed121a245c7 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -36,6 +36,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&pio {
+	vcc-pc-supply = <&reg_bldo1>;
+};
+
 &r_i2c0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&r_i2c0_pl_pins>;
@@ -58,6 +62,13 @@ reg_dcdc2: dcdc2 {
 				regulator-always-on;
 			};
 
+			reg_bldo1: bldo1 {
+				regulator-name = "vcc-1v8-io";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-always-on;
+			};
+
 			reg_dldo1: dldo1 {
 				regulator-name = "vcc-sd";
 				regulator-min-microvolt = <3300000>;
@@ -68,6 +79,19 @@ reg_dldo1: dldo1 {
 	};
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pc_pins>, <&spi0_cs0_pc_pin>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <50000000>;
+		vcc-supply = <&reg_bldo1>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125555;
	b=NF/JNn//uZ1UUF+cGSOIPWJLXvuIAPH9pqlmssBPmslFtMbSWnvryMkXZTIf/HMB9y+m
	 qfggnMNa8NrS0A1CvO9QRZdIW6ZBpdkbv4bX1wy2yEUvD0CR3IS+Cmw6BEV8qDtSv3shf
	 8KBFrspK/yhcK6XrJd5/p2rdfBl+oFxOPVJQtpawqeII0/aDN+WW7EKE7ANj7FJK90Dit
	 SnkSiEq74XGIfgx5xhNLmtx2xP+qK/sd6vgIvnm/JKd7OQgmR8zFizbnTbdLeGeFC4Pfa
	 Xtj+pcYJacEQ5IRAEStmsGMRyXnCRvF8aBv6yNzLzQTcNpjbxAmKS4pzAXV5zMcZYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125555;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KFiuUW+Rv0R2dB/Qa+93TACMCtvwBtfqqn5STcP5U4=;
	b=4CdT+wBvbycHAs2SevdDLA67Zd+Ds4qHBrNCfa6Y2GsErnKLP6SvbJ0pQLbuA88wDWJ2
	 hUlNKQu4uGnDhAPPwaTVrLOynHH/HjrQW1HSfbNKFZJ2Bro1pH1WgbpOUdkRf37sEAMKU
	 BpTUODMZHrmpgg8dnA+2ZYayCogjB3xECawaI0EfU8PfNuTDzRpOrDD+cGle4V3OtOo56
	 8Al4bFCkcZZeGh5O1qIKj+CXiRIofC/zS9Ucq0LEllzHcTT60KxMqCg+Tii9tBrrItNgH
	 NcQBEn7//g6BAdQ7f2IinoHW+LJ62wwr+ZcQLkWcQjVGHnQ9W2zH293Vx/ykJoyFbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=roKfnTUl;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E141606A327
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 01:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E141606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=roKfnTUl
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id C7E9940AE5;
	Sun, 13 Dec 2026 12:32:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125543;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0KFiuUW+Rv0R2dB/Qa+93TACMCtvwBtfqqn5STcP5U4=;
	b=roKfnTUlGWCeqhm+lYAWTB8AwE6TV2W48IWM1xKZXMNX7iNCvzo+xuSU6T2mS8L9wseU8r
	ypqZZOMT+c6fPW+poaiE3HsTZrEKRbWCKfYLzl9GotWy5KlTSM8oWc4OoKxYbpxlRj9WXY
	bQoR2UYx89DUWTqaGKJj1+KqxpQ7dzWLo7I6DGrld+OlTusyx+IPEbLaqzoylg5Au00TYi
	jNIXhbnj4eqaRmTXmCopxwSVi6xK1LJB4P/lsjLDWhY6HCzo0F9FMzDhPntucohYV8kzDo
	jzlVjSZHje2kX4+Knx2mvvGgIUdSz65vRxqSTeCLGGGB2GygTqylsBl22lF+zw==
X-GPT-Reason: legitimate_transactional: The email is a technical
	patch submission that perfectly aligns with the personal mailbox
	(alastair@d-silva.org) and the sender identity (alastair@d-silva.org).
	The content is a standard Linux kernel/device tree update regarding
	"sun60i-a733-cubie-a7s" hardware, which matches the technical nature
	of the sender's domain. There are no phishing indicators, no external
	links, no urgency tactics, and the From and Return-Path domains
	are consistent with a known personal/professional identity.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Sun, 13 Dec 2026 12:31:26 +1100
Message-ID: <20261213013127.3204917-8-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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

Add the USB1 VBUS regulator (PM5) and enable usbphy, ehci1, and ohci1 on
the Radxa Cubie A7S.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 9f7100617038..b26b0b9289dd 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -56,6 +56,17 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0_sys>;
 	};
 
+	/* SGM2576 current-limited VBUS switch for the USB-A 2.0 port */
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&reg_vcc5v0_sys>;
+		gpios = <&r_pio 1 5 GPIO_ACTIVE_HIGH>; /* PM5 */
+		enable-active-high;
+	};
+
 	reg_vcc5v0_sys: regulator-vcc5v0-sys {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc5v0-sys";
@@ -96,6 +107,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -125,6 +140,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
@@ -326,3 +345,8 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	usb1_vbus-supply = <&reg_usb1_vbus>;
+	status = "okay";
+};
-- 
2.53.0


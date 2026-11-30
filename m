Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001446;
	b=wOASlLTfaaAVCITRL67sPNqlKY8vwr1yErPmRIghaCuLODK9fMCm8sO/1MMICqiI3Tp2
	 JrTrVcB4y5I/7ocrz9zwaKrB6+G6MrB9+E6BEdRQZymuVCh+ETbyOkxcA0UQ3x8L+SBq4
	 8NQT/aFPrL1sYBYD0arjIHBT86jTr42jokzDKOvrCo/wayxvJ5FCic37RwXKqUUCj/cpH
	 uhnqBmAttdwpwkDYS2ZwA38zNJTI78ggEEe/RFbOljgB3MrpI2TW9rSOvGdGnTG1BPs3C
	 gt4IaoIFzHQlPEUhgtIKYFxY+HL0dbg+TM6jopEKKjmew5+xY/yksMzekbBoCj7zcvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001446;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6tzSj1/P5iXU1kBSHnFjBFUraHUOoVujFRLFdbKJt8=;
	b=CDPsVXIrdNbQhZw0/4zrblkvACqgTp2tUwmQyAKssHxY5qApUtT3MdUgwbJOiHL3Z5it
	 0TWg7CVmaxAEN96t46tjKfDsMgx5QRzYPsBBMCxvFLghvsf071fSuQ7I/0JmRwhda/O1a
	 qIF9UDI/rdXNx5bKdnyUjUPRTYCtCXaH6xFysuT9FRKJ5Fw8n4mlbxbePX9KajMpoYpFr
	 F+6XN6l6MCjZB2n/CGbgFyMVTXJeL+nF5NR6JCWEvXK8ngK/zqBpFUaLUR8j6Pc2ONvjI
	 Y7/jPWk1fyNVrVvpSoveHH0FPIw9oIZpIWJ3kN5kBuHZKogccJ1Y8CaGZCJKEveSntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=vT1D+Yl+;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02395606A330
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 01:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02395606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=vT1D+Yl+
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 75A20411A9;
	Mon, 30 Nov 2026 12:17:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001438;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U6tzSj1/P5iXU1kBSHnFjBFUraHUOoVujFRLFdbKJt8=;
	b=vT1D+Yl+KBlWHF6X2wAM73AA/0vckvs0wqMJzgJ7svLYCik4mi9HE00ILN2FCjvwHR6B+e
	uxD74Ht+OSnvXEy4DARhnTQJl6VwRT9yygEUVPdW16slxt1ea6gYQGXxhmC5EcLCosi23A
	4u1k9lHDWng4ZLztN/x0PYPdmM7R9p1jMiDBRZ5d3kEB2HCGFSB/+Z/MBi57zgYXKceLfj
	hkk9o0BlcQkLiMECqpFnJ+U3GGUen/judYMjCgNaSRVLShbWrhmBCfdquJ/uy6U+NPO91F
	IQEKBjc/Dcq2rWSsDOJEGIyvCvfhuJjRVICYrI+yn1oKh5mZX1Dii4EZ87xSsg==
X-GPT-Reason: legitimate; the email content is a technical software
	patch (Linux kernel dts) that directly aligns with the personal/business
	identity of the sender (alastair@d-silva.org) and the recipient
	(alastair@d-silva.org); there are no phishing indicators, no suspicious
	URLs, and the subject line clearly describes a specific technical
	update; the message is a standard peer-to-peer or self-sent technical
	correspondence with no marketing or scam elements.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 8/9] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Mon, 30 Nov 2026 12:16:22 +1100
Message-ID: <20261130011623.3475209-9-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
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
index 98a878a2d739..c9d980dd7616 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -59,6 +59,17 @@ reg_ps: regulator-ps-output {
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
@@ -100,6 +111,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -129,6 +144,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
@@ -331,3 +350,8 @@ &uart0 {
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


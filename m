Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016962;
	b=kfG73FrVkALMxyWkGR7UMkDdMpDkrdc0x02WLXmTacNFASdJWvGgnY9ec8D4m33cOVKV
	 /1KUou+32tLUECcexyd19eQzUlw7zC8wPPKGN/z4utuw7yqLSUgCqZ5on7MbtpjxPdGbz
	 VQXvtQZg7SQTusWJyWn6pbctiM6FdiYmWSHOFFemiZJ3U6H7GA3HXGKG+dr/7yNsYFIpi
	 eKoeic26eYb5etesw6SC5BPSaLRUicarOSHXl2fn4/lb3jNDMggsR2Pr9PoGQnuRYFdUl
	 MZRQypNmlMifK+WOQKq2DWE/rz++HN/gUMTt14fywphYNrk7/2dunZlyAhfc4i4E+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016962;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GDUcr12NHFPWWwFIE/3rgY7r2jkFagDvuCQdElA3O5E=;
	b=Rzs4sR/nROHzKEvMSUijnIIbe8xijU6IVPX2stfqL9npe8eMWuO62q7hiQEsABiSdhDT
	 V19nVxdhW4RM5lcgvImY+e4ME0m13nCzF3uLyUKbBzZvlRdpu+H0ofzGYMSXsiL1xQC2b
	 uuETalCxV/q5qld58Gt8KqQ3H5KX9k9nl6egt47uxkc8ymgYYe0ojn3r5P7WP0IBJt+3W
	 dsS0EaxMHUJDTY4MtcfB7YynDpzFYqVQrvKnEW/ODzziI9bEscqSjXy/nUMAib3WShI40
	 UarhYft6cdS4rhnWe0PvcaxZEw+9Wstq9lgsMQQE/DyJGRysVBEbftYHLq/Mt5lMf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZW2x9jSW;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E79606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 05:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZW2x9jSW
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 7063B4B6BE;
	Mon, 30 Nov 2026 16:35:53 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016953;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GDUcr12NHFPWWwFIE/3rgY7r2jkFagDvuCQdElA3O5E=;
	b=ZW2x9jSWqJhjlIg41U6PmoM/Ifbb6U+adnilOyvJA8AeK31EhQ2nO3cKdy2AltR9nPLeSJ
	zEe+khd4DHqx1r22LBOR6LUdNcVZqioykioDCd8wVyhmIjOp3XjhPjAk94TnbJxnmRp5rq
	NTuS0f5w8PwgM58fJL38riIygIafDh58FW0bCvfTYmWDeAnR8aoSSnDs+h1TrCeq3HDTg6
	TN77itoPK7JmqycxoPqglIcrK9Vz95bXI3TTG24fApi5UmsFH6jDtjA987RFrr4R4pIsfs
	PFA5zcqGMaasMHD/ADTsjWVdt7zKUQP1JTT3EX/T6ezgIP0dexUmQzXws/yQEQ==
X-GPT-Reason: legitimate_personal_communication; the email is a
	technical patch description for a Linux kernel/hardware driver,
	which matches the personal mailbox of alastair@d-silva.org; the
	sender "alastair@d-silva.org" perfectly aligns with the recipient's
	domain and identity; the content is a specific hardware configuration
	(arm64/allwinner) without any marketing, urgency, or suspicious
	links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 12/14] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 3.0
Date: Mon, 30 Nov 2026 16:34:07 +1100
Message-ID: <20261130053428.253765-13-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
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

Enable the DWC3 controller, USB2 PHY, and combophy0 on the Radxa Cubie
A7A. Add the PL2-controlled 5V VBUS regulator for the Type-A USB 3.0
host port and wire combophy0 to CLDO5.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..07cf59d9c597 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -69,6 +69,21 @@ reg_vcc5v: regulator-5v {
 		regulator-max-microvolt = <5000000>;
 		regulator-always-on;
 	};
+
+	reg_usb3_vbus: regulator-usb3-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb3-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpios = <&r_pio 0 2 GPIO_ACTIVE_HIGH>; /* PL2 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v>;
+	};
+};
+
+&combophy0 {
+	phy-supply = <&reg_cldo5>;
+	status = "okay";
 };
 
 &cpu0 {
@@ -103,6 +118,12 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&dwc3 {
+	vbus-supply = <&reg_usb3_vbus>;
+	dr_mode = "host";
+	status = "okay";
+};
+
 &i2c0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c0_pg_pins>;
@@ -378,6 +399,10 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&u2phy {
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0


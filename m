Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016361;
	b=SbgolLmXsdbZ9noUrodOYf/TI6cS/a+y4X9EevDkp6KyfqEgARMV91c8yyTMtGD4mH5Q
	 PXcaWXLytnvtviPNGd2wpESS/w6ntuUp+KjJzPPCUfk4WcrtnjqVzR2kb34/mZlTpnS1b
	 o1D5PgezGyRT3dMOpe2XrQLXlrCxwTp3lhI51nUfMsr6aoD4vg+lDjp0qLKqePzZ5lh2Z
	 mNpLoryfaX1kVQ9DLgEuzPpsZP6pyEo64CZXBLnSEbaNi4hQOE0gC3GifhBEo3OXV7HrV
	 1Zt2m0yeKBV4DqnaSLIUS0FDHUvQ8q2sx3cO1W7cxg7aEckfq9DvV4TGtuzq21gUAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016361;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9qpAHujPy5ONHnqyVOPP1uG1aPsJ+BC+cL4F+VDDXY=;
	b=iZuO7ARKCDIlN8wmOrBC6+kvEvryaScApnvJho2AuNUTqjCesJmgUgKDbzNRTNp51YzO
	 VMZzdbx8CTyNvQSXqQby74bXbU+r3qp4BoszVqcQu/lzNiM7+trz2Gfeao9oFvFV7hU0y
	 0KayCM6Rl3jmmJPtq1VmaognKGNOpz7MnaWbEYdwJmSnC2y8rKMSx9JnISpV2FX8SzM24
	 E1UQWC7BMV8A8Srnwpj+kSf9u12m0Awj+kV8VI/7yUO7URgIwjT2q+re/XnvWshWARrqg
	 aV083yJ3F1h+4ZdyWDy/HsCmSiA+TgeGj8OQTiT+o4Pq8n2TAWUi774/YsgTvaTzX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=n+BohfTr;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EE9606A335;
	Mon, 30 Nov 2026 05:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EE9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=n+BohfTr
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 2221745861;
	Mon, 30 Nov 2026 16:25:53 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016353;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c9qpAHujPy5ONHnqyVOPP1uG1aPsJ+BC+cL4F+VDDXY=;
	b=n+BohfTryMwWYx8pwFeg8SHzdvYyrzfg4G4ph9c2+KzhOxwo5VedufmybulZIMo9Emjbx9
	4zCxlzh0JVpnAK0W7GgNcFkpYs+zE1DWbZb7C88U7/tVC2F9OHQ/BvLahWo7LLaPKpCB+z
	wKuKE/7e180DW8ZdAREB2MGgkQpF4dutWJENQ8T1p96xQONaqy9xr5l/FXz64aKn/DWHyC
	gyd3ickvymcEk263mxYPMNIxlpjj1xYELToVOaqX24EK0P+ipR7hlTa7DlSjGAlXawE3qD
	/4JTvB9+3y5qecfFC5Fj/hlfV1ykCdkPUAe0ABpKVy+z2nqRdmkCJOrz7Mdehg==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The sender identity (alastair@d-silva.org) perfectly
	matches the intended mailbox (alastair@d-silva.org), and the content
	describes a specific technical patch for hardware drivers (arm64/allwinner).
	There are no indicators of phishing, no suspicious links, no urgency
	or fear tactics, and the "Signed-off-by" line confirms a standard
	developer workflow for open-source software.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 9/9] arm64: dts: allwinner: cubie-a7z: Enable PCIe
Date: Mon, 30 Nov 2026 16:24:50 +1100
Message-ID: <20261130052450.177136-10-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052450.177136-1-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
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

Enable the Cadence Combo PHY and PCIe Root Complex for the 16-pin FPC
PCIe connector on the Radxa Cubie A7Z.

Use CLDO5 for the 1.8V PHY supply, PD20 for PCIe power enable, and PD22
for PERST# per the v1.10, v1.11, and v2.00 schematics.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..48c09a00d126 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -60,6 +60,16 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0>;
 	};
 
+	reg_vcc3v3_pcie: regulator-vcc3v3-pcie {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc3v3-pcie";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&pio 3 20 GPIO_ACTIVE_HIGH>; /* PD20 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v0>;
+	};
+
 	/* Board wide 5 V supply from the USB-C connector. */
 	reg_vcc5v0: regulator-vcc5v0 {
 		compatible = "regulator-fixed";
@@ -70,6 +80,11 @@ reg_vcc5v0: regulator-vcc5v0 {
 	};
 };
 
+&combophy1 {
+	phy-supply = <&reg_cldo5>;
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
@@ -117,6 +132,12 @@ &mmc0 {
 	status = "okay";
 };
 
+&pcie {
+	reset-gpios = <&pio 3 22 GPIO_ACTIVE_LOW>; /* PD22 */
+	vpcie3v3-supply = <&reg_vcc3v3_pcie>;
+	status = "okay";
+};
+
 &pio {
 	/* VCC-IO */
 	vcc-pb-supply = <&reg_swout2>;
-- 
2.53.0


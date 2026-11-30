Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002258;
	b=BpnLGw0zyQlSDd32+qKaL7RvSfTTFneLfQaIP73AdoRjUFhT+zKCCCWSK87U0xhZU1bt
	 8VVrQesECDsN4eZPRpb4fOyQxEuCb7HLsJlUQd4+dwDjiYJ7S3NVloRoC+324LUWRsW5v
	 a6mfbKrtfj1sz4dl/ZWN13g70Q+aGVm0IX1O9Db9XzmFLg/nd4bnphiB0foCIuT/aosBl
	 Vn7y4GaQNhqQdLg9o00w4YAP445gsp9X1/7L29eY21XXumOz5Rp2Y3oFCV34YArlda7lR
	 4NJctHTuR2meKaKzLmh4zU0NikS4ECguFvaaA0nn749b3RP3Ctw8Oi5X/0WRUhuA4BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002258;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mraA8suGq+EB4qLF/UHgMKoKd6DhWj3gcvHjmFHO/Y8=;
	b=hq1NiN3dXjhZb9HlIG5YY2QKjZUZQUffoz+qIdc63pMp+7KvyXjn/Jq10oVLOSyHLbBM
	 DcWjOnmXPMH+UXLKHvp5q0LG1W00VLfuj2HlxyKFBOuUHlKVsogfMJqHgtBHCBW48bDmc
	 gtTg/YXAcjLwF5+HkC5QgMsJrbiQqehxgODBFfrc1efPcHDRQplXDjfKECW/BzdR23axq
	 QZ/zSpZXrXwffLmSdJbwxug2EOl+laChwUyZTKbkbuaAFJ2mDFGSGQii0IRDTZVY2cVSZ
	 zwaoQNMzGOTH3fMwrcyV718FltAFrXTDjrNEqPVu6fa9sPBN77ilzPuYJgTyBWggtkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=EIFWoUrK;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A0B606A32A
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 01:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A0B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=EIFWoUrK
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 26CB14585E;
	Mon, 30 Nov 2026 12:30:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002246;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mraA8suGq+EB4qLF/UHgMKoKd6DhWj3gcvHjmFHO/Y8=;
	b=EIFWoUrKgGmLwuvDcC+rUdgW0X2DaDavrF8OXMJ2+5RxxIpPIHL9t0CYEiUS9patFoj5A5
	hbOIPcSaB9PFEIzq1lLuK92WVO/iTYloUHGwSAj13+ibnLC8Hjdfe8xm/7oGmZ0BYz2x3Y
	nflde3HUOXXjxuHPVlIet7A+1xD6aEYIVCDAust9/tSTKg9vioz2aupx2dPohzf0i+s7Iv
	ESegwtREYqbLvVfooKximB1pCkpk2Bf5yYbHFhAiWTuXxSbJLOqetvcjDw25vuhjznom6b
	948deutCAWzpRaDi31IcPVxZUmPtSOY3acD9+rR5ZC0tKW8B/NdVaWqVLTrrXQ==
X-GPT-Reason: This is a legitimate technical communication. The
	message is a software patch/commit description regarding a Linux
	kernel or device tree (dts) update for the Allwinner A733 SoC,
	which aligns perfectly with the personal mailbox (alastair@d-silva.org)
	and the sender's identity (alastair@d-silva.org). There are no
	phishing indicators, no marketing content, and the technical content
	is specific to embedded systems engineering rather than unsolicited
	spam.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 6/7] arm64: dts: allwinner: sun60i-a733: Add GMAC0 node
Date: Mon, 30 Nov 2026 12:30:01 +1100
Message-ID: <20261130013002.3513695-7-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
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

Boards using the Allwinner A733 SoC need the SoC-level GMAC0 controller,
MDIO bus, and PH0-PH15 RGMII pinmux nodes to enable wired Ethernet.
Disable internal bias pulls and use drive-strength = <20> on
gmac0_rgmii_pins to avoid distorting 125 MHz RGMII signaling.

Include the ahb-msi-lite0 and mbus-msi-lite0 clocks so the shared
MSI-Lite0 bus fabric stays enabled while GMAC0 is active.

Add gmac0, mdio0, and gmac0_rgmii_pins (disabled by default) to
sun60i-a733.dtsi.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e062b08006da..513f30ef1e09 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -197,6 +197,18 @@ mmc2_pins: mmc2-pins {
 				bias-pull-up;
 			};
 
+			/omit-if-no-ref/
+			gmac0_rgmii_pins: gmac0-rgmii-pins {
+				pins = "PH0", "PH1", "PH2", "PH3",
+				       "PH4", "PH5", "PH6", "PH7",
+				       "PH8", "PH9", "PH10", "PH11",
+				       "PH12", "PH13", "PH14", "PH15";
+				function = "gmac0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+				bias-disable;
+			};
+
 			uart0_pb_pins: uart0-pb-pins {
 				pins = "PB9", "PB10";
 				function = "uart0";
@@ -546,6 +558,38 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		gmac0: ethernet@4500000 {
+			compatible = "allwinner,sun60i-a733-gmac210",
+				     "snps,dwmac-5.20";
+			reg = <0x04500000 0x8000>,
+			      <0x04508000 0x100>;
+			interrupts = <GIC_SPI 172 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 178 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 173 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "macirq", "eth_lpi",
+					  "tx-queue-0", "rx-queue-0";
+			clocks = <&ccu CLK_BUS_GMAC0>,
+				 <&ccu CLK_MBUS_GMAC0>,
+				 <&ccu CLK_GMAC_PTP>,
+				 <&ccu CLK_AHB_MSI_LITE0>,
+				 <&ccu CLK_MBUS_MSI_LITE0>;
+			clock-names = "stmmaceth", "mbus", "ptp_ref",
+				      "ahb-msi-lite0", "mbus-msi-lite0";
+			resets = <&ccu RST_BUS_GMAC0_AXI>,
+				 <&ccu RST_BUS_GMAC0>;
+			reset-names = "stmmaceth", "ahb";
+			pinctrl-names = "default";
+			pinctrl-0 = <&gmac0_rgmii_pins>;
+			status = "disabled";
+
+			mdio0: mdio {
+				compatible = "snps,dwmac-mdio";
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
-- 
2.53.0


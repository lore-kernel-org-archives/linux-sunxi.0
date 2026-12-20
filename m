Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806012;
	b=bLjbWyQmcA4cHCVtOGuw7Ukx8QxX8BY6IxW93dP9xGXUBrfLHv99G6osTtp6daDYN7+W
	 +YwJT3DySFVpg2IkLXrN06Tz2L3m+VqGDlpArlrpKpApNaxG+QT4Dh9ocxMMvDCE9eNuS
	 J2ll/j1GKBK91e7e/Z99mEz0yjpbtChbMYIndxWhBviBDuT78lgdqsRm0/z6Ap/m4/VDh
	 H64kpKtvR8JKW1NibvekbY6bkMSwzTIEnPes8H3gPFp48JprZLLscPQDJHWREZgUElkwh
	 VvDdDCxkeM2ZFxesZ1ENHZMaNCMxWH0znECMU4a50NV6Oh949JYQAUDmlLIchXw8hrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806012;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=subaop9WiltVox0vFKERce5arFJ2ugGTD+XAQZ0NjYE=;
	b=U6341dSVs36B83aBJsO3t0j951yq4y9Q6b1+JbBkHu5sSxoQW6Fg0mVCvKeAbherGub1
	 HVW4so9bdOGlAGOmdw4xlwwDJtpvHsT3hHtBoJusoGn5D2fQnXjaieWO2wFqI/GyXey+e
	 aFk3dhgArJaGd4KDpVNcBwQmfJcwpPx3ldJO05796a59Ldq/13VSvzwWyjl9tnXy8B3nZ
	 1ffWzcMDkFWKvx2mJvudkITRPZsDVgaQzOeRh5d80ojqmfaJrZQKZApIZhDxDi6y3rTiL
	 KTEEhMmcn11qhzmT41SS38YXQfkC3K0K33PW8hFv5Hy0vlVvzBCSHForAYJb78WVmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="HiChozF/";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B37E606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B37E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=HiChozF/
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5891D4467B;
	Mon, 21 Dec 2026 09:33:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=subaop9WiltVox0vFKERce5arFJ2ugGTD+XAQZ0NjYE=;
	b=HiChozF/OIgg4w2tovC0HN7qVm3XmsmNrewxHkGjOvU0h0qALDVIdgmlXWPVUkLqCMvvWo
	lBnbZ/ZR3Hu3+UWbJ1HhDOMM4kesXy2pG12RhizgP1Qku67gfkuJPOpzi1ZuIHpSgXbM8u
	c1AWvRun48pA8BAhTjSCntFQDO0I32Y1E8D+6I2fNuCULYdYYefnvPLaqIJ9SyddDtEK3C
	J/oZ++lqT1J3ULr1pRmjYPlq6A9kHZtKG+hDtFrUEkGiBy7uMcSoKM2jK8r2kEc3ezpFve
	Y0ghvpX8WxQEgkIsLW46CCsnAgx0+kcYHnDmd38qL8zVHJJvF3fJ08wNioUcKw==
X-GPT-Reason: Legitimate technical/personal email: this is a Linux
	kernel mailing list patch ("[PATCH v4 4/8] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes")
	authored and signed off by Alastair D'Silva <alastair@d-silva.org>,
	who is a listed personal mailbox on this server, so sender and
	mailbox domain match exactly. There are no URLs at all ("no urls found"),
	so no link-domain mismatch or shortener is possible. No credential,
	payment, or MFA request, no urgency/fear or countdown language, and
	no marketing or "miracle cure" boilerplate — the body is pure
	device-tree technical description (usbphy, ehci0/1, ohci0/1 nodes,
	MSI-Lite2 power domain for MBUS DMA). Authentication results are
	not shown in the provided headers, but nothing in the content suggests
	phishing or unsolicited marketing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 4/8] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Mon, 21 Dec 2026 09:32:50 +1100
Message-ID: <20261220223254.3478569-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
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

Add the usbphy, ehci0, ohci0, ehci1, and ohci1 nodes for the Allwinner
A733 SoC, referencing the MSI-Lite2 power domain for MBUS DMA.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 075ceb98aab0..4e060226ae67 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -558,6 +558,84 @@ msi_lite1: power-controller@4026000 {
 			#power-domain-cells = <0>;
 		};
 
+		usbphy: phy@4100400 {
+			compatible = "allwinner,sun60i-a733-usb-phy";
+			reg = <0x04100400 0x100>,
+			      <0x04101800 0x100>,
+			      <0x04200800 0x100>;
+			reg-names = "phy_ctrl",
+				    "pmu0",
+				    "pmu1";
+			clocks = <&ccu CLK_USB01_REF>,
+				 <&ccu CLK_USB01_REF>,
+				 <&ccu CLK_BUS_OTG>;
+			clock-names = "usb0_phy",
+				      "usb1_phy",
+				      "bus";
+			resets = <&ccu RST_USB_PHY0>,
+				 <&ccu RST_USB_PHY1>;
+			reset-names = "usb0_reset",
+				      "usb1_reset";
+			#phy-cells = <1>;
+			status = "disabled";
+		};
+
+		ehci0: usb@4101000 {
+			compatible = "allwinner,sun60i-a733-ehci";
+			reg = <0x04101000 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI0>,
+				 <&ccu CLK_BUS_EHCI0>,
+				 <&ccu CLK_USB_OHCI0>;
+			resets = <&ccu RST_BUS_OHCI0>,
+				 <&ccu RST_BUS_EHCI0>;
+			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 0>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ohci0: usb@4101400 {
+			compatible = "allwinner,sun60i-a733-ohci";
+			reg = <0x04101400 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI0>,
+				 <&ccu CLK_USB_OHCI0>;
+			resets = <&ccu RST_BUS_OHCI0>;
+			interrupts = <GIC_SPI 158 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 0>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ehci1: usb@4200000 {
+			compatible = "allwinner,sun60i-a733-ehci";
+			reg = <0x04200000 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI1>,
+				 <&ccu CLK_BUS_EHCI1>,
+				 <&ccu CLK_USB_OHCI1>;
+			resets = <&ccu RST_BUS_OHCI1>,
+				 <&ccu RST_BUS_EHCI1>;
+			interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 1>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
+		ohci1: usb@4200400 {
+			compatible = "allwinner,sun60i-a733-ohci";
+			reg = <0x04200400 0x100>;
+			clocks = <&ccu CLK_BUS_OHCI1>,
+				 <&ccu CLK_USB_OHCI1>;
+			resets = <&ccu RST_BUS_OHCI1>;
+			interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+			phys = <&usbphy 1>;
+			phy-names = "usb";
+			power-domains = <&msi_lite2>;
+			status = "disabled";
+		};
+
 		msi_lite2: power-controller@4400000 {
 			compatible = "allwinner,sun60i-a733-msi-lite";
 			reg = <0x04400000 0x1000>;
-- 
2.53.0


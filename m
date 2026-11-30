Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016950;
	b=Zk3mrApeKAOXg4C7UydiNh7lGpLMtbnubpL/T5+mK9Axb3Xzdxjt8zAKUvJG1X6qWEu5
	 ZMhjPx1IVWw1TES9jHtxJnDHUd5J+RHE2PshbqByCz3zwvQvhRyRaOSw/uMd0xoX0vOcb
	 9mvv66502kf330SVLspfptYFk5s6vgKyUNN6z52c4d2aKtQ5BuI2hN1jlFUYsFyhZEHj4
	 XxCH774d0PSVnv4fbnDipsFhrsDuNWzj7RSQ3X/a9F+Buc8Aj9FpAWAdh3o9SaJTc2SH8
	 vXFD4PmTNMyQ7GNv1IUEo5nBS71/Qfjc5qI4euDiBa0z9l/nxM72clhNrxTig+AIqOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016950;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l13Pzi6yKZesw3cr+h8gIeFHKbtXn2vu9jHxgdpNWbk=;
	b=VFF99r3vccHefA4kaldzsdHtvITm6DMHMZ37g/UWOjy/LET1evCrTgNiuZfTLNdHs4Ij
	 DCUOHPglIFW8xf6b2FAPEX49mAI0KqriZsylfRaU3bUHXY5GGKww6wj2BrJThOvbdpSYO
	 RD7b1dJ77XCVFpCeuoBqhRwTH70tkNc/l5WEzb/5vskHCA3No3D7eg+Go+DSLPRQFmZz+
	 KgWay2f6XGlFJU4mnjgPNfXgkzO4wNrycPttThtajmqMG7K4E5Z0gauynP96XpRW6lCWm
	 ClwdHWsqz7kzAM+4sh+q3U0EcGoBtakkZlqpGryFLNxVp1FibId5B3zqjVmIM4aNuPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KiyLI485;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E626606A32D
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 05:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E626606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KiyLI485
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 09C98411A9;
	Mon, 30 Nov 2026 16:35:41 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l13Pzi6yKZesw3cr+h8gIeFHKbtXn2vu9jHxgdpNWbk=;
	b=KiyLI485/UwK1FKDSpxRM1oMsXWFot2FyDF8q9AdCYASxP09nCdHGq+fEKPaQgfp8X/qPR
	2pq88va329H3ZoKGBkrq9cz9utBwjkfU68T8VLAUPswl8OcxAjfMnV3zrA/i1/xCoUxJmp
	yZDYcI6U9opvUXI1yubQOsFudvM8bs7C1/o4nBHXem6mbxI4s8niHl9tuR5q/vQIAccm/N
	oxamGZ7xl3NHsgR3ZLSwCWHV6WkcDiGbrWL9AO0P9c5IFXtuTQsosu9AQGT1k/uaPNWjC5
	K7JojN2YzOW8vHd+W8k+3THrsf0OceCIBk4kQZftbmE7CoIS4fhCahKQJFx69Q==
X-GPT-Reason: legitimate_personal_communication. The email content
	is a technical software patch related to Linux kernel development
	(arm64 dts), which is a highly specific and professional topic.
	The sender (alastair@d-silva.org) matches the intended recipient's
	domain (alastair@d-silva.org), indicating a known personal/professional
	communication. There are no phishing markers, no suspicious URLs,
	no urgency/scare tactics, and the content aligns perfectly with
	the expected communication for a personal/professional mailbox.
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
Subject: [PATCH v2 10/14] arm64: dts: allwinner: sun60i-a733: Add USB 3.0 controller and PHYs
Date: Mon, 30 Nov 2026 16:34:05 +1100
Message-ID: <20261130053428.253765-11-alastair@d-silva.org>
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

Add dwc3, u2phy, and combophy0 nodes to sun60i-a733.dtsi.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 8ac2fcd11937..d25e57b092d7 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -4,6 +4,7 @@
 #include <dt-bindings/clock/allwinner,sun60i-a733-r-ccu.h>
 #include <dt-bindings/clock/sun6i-rtc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/allwinner,sun60i-a733-pck-600.h>
 #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
 #include <dt-bindings/reset/allwinner,sun60i-a733-r-ccu.h>
@@ -547,12 +548,73 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		dwc3: usb@6a00000 {
+			compatible = "allwinner,sun60i-a733-dwc3";
+			reg = <0x06a00000 0x100000>;
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_USB2>,
+				 <&ccu CLK_USB2_MF>,
+				 <&ccu CLK_USB2_SUSPEND>,
+				 <&ccu CLK_AHB_USB_SYS>,
+				 <&ccu CLK_USB2_U3_UTMI>,
+				 <&ccu CLK_USB2_U2_PIPE>,
+				 <&ccu CLK_USB2_SYS>,
+				 <&ccu CLK_MBUS_MSI_LITE2>;
+			clock-names = "bus_early", "ref", "suspend",
+				      "ahb", "utmi", "pipe", "sys", "mbus";
+			assigned-clocks = <&ccu CLK_USB2_SUSPEND>,
+					  <&ccu CLK_USB2_MF>;
+			assigned-clock-parents = <&ccu CLK_SYS_24M>,
+						 <&ccu CLK_SYS_24M>;
+			assigned-clock-rates = <24000000>, <24000000>;
+			resets = <&ccu RST_BUS_USB2>;
+			power-domains = <&pck600 PD_USB2>;
+			phys = <&u2phy>, <&combophy0 PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
+			maximum-speed = "super-speed-plus";
+			phy_type = "utmi";
+			snps,dis_enblslpm_quirk;
+			snps,dis-u1-entry-quirk;
+			snps,dis-u2-entry-quirk;
+			snps,dis_u2_susphy_quirk;
+			snps,dis_u3_susphy_quirk;
+			status = "disabled";
+		};
+
+		u2phy: phy@6b00000 {
+			compatible = "allwinner,sun60i-a733-u2phy";
+			reg = <0x06b00000 0x800>;
+			clocks = <&ccu CLK_BUS_OTG>, <&ccu CLK_AHB_USB_SYS>;
+			clock-names = "bus", "ahb";
+			resets = <&ccu RST_BUS_OTG>;
+			#phy-cells = <0>;
+			status = "disabled";
+		};
+
 		serdes_syscon: syscon@6c00000 {
 			compatible = "allwinner,sun60i-a733-serdes-syscon",
 				     "syscon";
 			reg = <0x06c00000 0x8000>;
 		};
 
+		combophy0: phy@6c80000 {
+			compatible = "allwinner,sun60i-a733-combophy0";
+			reg = <0x06c80000 0x20000>;
+			clocks = <&ccu CLK_SERDES_PHY>,
+				 <&ccu CLK_AHB_SERDES>,
+				 <&ccu CLK_MBUS_SERDES>,
+				 <&rtc CLK_HOSC_SERDES0>;
+			clock-names = "serdes", "ahb", "mbus", "ref";
+			assigned-clocks = <&ccu CLK_SERDES_PHY>;
+			assigned-clock-parents = <&ccu CLK_PLL_PERIPH0_600M>;
+			assigned-clock-rates = <100000000>;
+			resets = <&ccu RST_BUS_SERDES>;
+			power-domains = <&pck600 PD_PCIE>;
+			#phy-cells = <1>;
+			allwinner,serdes-syscon = <&serdes_syscon>;
+			status = "disabled";
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
-- 
2.53.0


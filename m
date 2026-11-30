Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008738;
	b=NaUqfIUGWFLz0ZWeA+DJ/TY/oHbmqf7FIkg2/M9FVAA6uA/9diT8CQKpMSK5/0jQ8P2x
	 NrK9jXMkW0h4TZM5NnO4Z5Zle8dwGo+/ARDyM3nRW1iyEUEE7iRfN75hDq6ZiZgm78kK6
	 /C19KhQgqutkL4xB2jPukWh1yz+pkTgI4xhHb8+1ho8N/krAUFsxNHnPB2Q03Xz+qI5+U
	 2oP3EzhfGZ3fI6twd92IrT4O9ontM+s3NJJTkRRwapFNBImDLER7Sw6EIjCbrznFA4yeJ
	 O49ymSnccsmmUGtDap/QEtHnDo55E+AOLSM9iUhVE/nN9P+XKA2bSFEWuJ8ZaFmCNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008738;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2LLg220lQYiNyzA8Vhx4nX1Z/DLIRAE0pXwVHuyCs38=;
	b=N2WLDLgRkCqlAw+DCes0tyrGQ1yKrh+2nnfORdbDaRWyshVVB+UUUQCMIjISH9WaR8Y2
	 Szuywex9qSfi49mIEopMcAstIO0gH76u/1DpOstLG/PkUjjjXMDUlRAlwx6qI+MDJQ7cD
	 S90KUTnWUw01e3OJYN657HrDV2Vuv4X5kBvKDXv4aI1eWk9U0TzZOtHkRxnio+lxcrjFs
	 IpNJxjmrHjHHaxsbG9TxDWNWQqXrceDfx25FbdoRabYP5FwRUZwoKuL3XViAnEs6QjDYu
	 HTBIOCCW8v3FMC0o9gCxW/svH9tFQSkh3FUJFkbiohdSDQuelixMn5Mo5+IoL/OMntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=FHL6r96F;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E0C606A680
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 03:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E0C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=FHL6r96F
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id A91B045857;
	Mon, 30 Nov 2026 14:18:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796008728;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2LLg220lQYiNyzA8Vhx4nX1Z/DLIRAE0pXwVHuyCs38=;
	b=FHL6r96FJdK7hWK3O2n98e0cOBkHo2O8Zk8Gc/zzHVaXwOKKt8+zjR+GIw8Eq2Bolp9jBz
	wfBId3MzZ2ou2XcDa8r6Hu6n5A4d5rS8MmbjqEb5gcnsy2T/DGpqbdJ2/xFS5VkiPOvyBe
	mn1Bu6mU3zIP8Yg2uXpKkdUHHJmj/l9NyKY72DBBVZte4cZkwSOUgeDHiVSiNENUH7tca9
	E0U6z+i8SwcMfuGzVn265oTGw7QZnXCy5J6CJ28CQcn5DXEDLJoUvcrIYuJDzbdKvSeo3/
	mcDlcjNbCsqGWF44pAOMnSo5E9Dm/iaIszCxcKX+b+LXhoWAjCySgdYwYnMFPQ==
X-GPT-Reason: This is a legitimate technical communication. The
	message is a standard Linux kernel-style patch submission with
	a technical subject line ("arm64: dts: allwinner...") and a relevant
	body describing a specific hardware configuration change. The
	sender's domain (d-silva.org) matches the "From" address and the
	"Signed-off-by" signature, and the content is highly specific to
	technical development rather than marketing or phishing.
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
Subject: [PATCH v3 1/3] arm64: dts: allwinner: sun60i-a733: Add SPI0 node
Date: Mon, 30 Nov 2026 14:18:38 +1100
Message-ID: <20261130031840.3709230-2-alastair@d-silva.org>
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

Add the SPI0 controller and PC pinmux nodes to sun60i-a733.dtsi.
Omit dmas and spi1..spi4 until the DMA controller is added and other
buses are tested.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e062b08006da..a749dade0ce2 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -197,6 +197,20 @@ mmc2_pins: mmc2-pins {
 				bias-pull-up;
 			};
 
+			/omit-if-no-ref/
+			spi0_pc_pins: spi0-pc-pins {
+				pins = "PC2", "PC4", "PC12";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+			};
+
+			/omit-if-no-ref/
+			spi0_cs0_pc_pin: spi0-cs0-pc-pin {
+				pins = "PC3";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+			};
+
 			uart0_pb_pins: uart0-pb-pins {
 				pins = "PB9", "PB10";
 				function = "uart0";
@@ -467,6 +481,19 @@ i2c12: i2c@251c000 {
 			status = "disabled";
 		};
 
+		spi0: spi@2540000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02540000 0x1000>;
+			interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
+			clock-names = "ahb", "mod";
+			resets = <&ccu RST_BUS_SPI0>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@3400000 {
 			compatible = "arm,gic-v3";
 			reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
-- 
2.53.0


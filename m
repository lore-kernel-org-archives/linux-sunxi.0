Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016955;
	b=pEhluzvCH1O+SYN/XPqdquecVG+rwGzLtFf7osxWFNCZcZ16i0WDcoC2rsQczlk0VIiW
	 RLcdYQs+J1ctF2aeLQmdSWZL+FoaRKKF3GJyZ1FHQPqoONxuNWEDgeiYO44CvoHt3d+so
	 LYmnoEVPP2YGzKzFwmaOtXKZwAUAHaAFcuQxyWH+jZbSIKe9Cnn8EoXI9HF4NUzv+QCKc
	 1xDJwiX0cowAXzA8CyVKAq/tvK/ahC5PEpbPCJC10XKzwimpOhYCNPsZO3t/Q+b7wO3zR
	 Q26NNGEEjpxwMZHy1krLdPKs277mEwaQAMPGM/Y5sXjlsmtToVuDwNH8a/ynXSnZy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016955;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uICpPy46156Qop/jp3ZmypF9lqZQuvSym7JHzzWuGSk=;
	b=KPH4ql68WlVTGTAc1jkzNwbqFK7vKFixNCT930nYbBRVUrXEXIuqTWGyckjYK2OK5gdK
	 o3cgamKpReXUcJMxSsCRFv4v6Q5Zqp2jNh3kOPe8RwW4P2vEgTRIGga3GNKnhU2Q6INy2
	 YGsMKFAVyGJhnLQ161tD+nCyTdfO42Vpfr4PXNEiaFsJW9y3BYrQLtRWM+lz/oLAPpWFa
	 hoZ+WkiwKPaKgim+HoU57f88J70yQ7PxNstNRTgypAP0AsenzsPLBQWU00PYk2Pi5jRIt
	 zEYkXFuQJGlNoL3YmVUhvF+RkQbSooTxttCyN4i7O4L5vvTz20MdM8TfKn9FrJMTV+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2zWVfVie;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A76606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 05:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2zWVfVie
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id A82C345861;
	Mon, 30 Nov 2026 16:35:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016947;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uICpPy46156Qop/jp3ZmypF9lqZQuvSym7JHzzWuGSk=;
	b=2zWVfViePCgVmYbHkweBIAFwVakIJ73W9+F9Sy3Y9on167yXQLqz0xsN6FkSQmkJGLM22e
	J3FY47e7F5OJFHQkd9LXRi5cS9yC2EDP9ZwwHJPXx9agaXeNWG29hcS0DuF74j31NIRdiC
	QiJlRxSZ69uY1roRmiTVvvUJP+I1HFaRLS+zpPisPfePeWViwUzs5u42oOocsCZEh0fSkg
	Z0cHTdUqNQKEihVX7YypwkWpccN+MarYUoBrEplj1/VUJNhZGMOPb/NKQEOhAwpYj1xsZ9
	D+/SEbOWfs3ewDA1FjGYxOnioaNIpBpbhlE+246n/p/VoVGu3Sg/k09VwzAyRA==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The content is a technical patch description regarding
	hardware drivers (Orange Pi 4 Pro) which aligns perfectly with
	the sender's identity (Alastair D'Silva) and his personal domain
	(alastair@d-silva.org). There are no phishing indicators, no urgency
	tactics, no suspicious URLs, and the From domain matches the sender's
	profile.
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
Subject: [PATCH v2 11/14] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 3.0
Date: Mon, 30 Nov 2026 16:34:06 +1100
Message-ID: <20261130053428.253765-12-alastair@d-silva.org>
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

Enable dwc3, u2phy, combophy0, and VBUS regulator on Orange Pi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..0e66e4761454 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -21,6 +21,33 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_serdes1v8: regulator-serdes1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "serdes1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-always-on;
+	};
+
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpios = <&pio 1 7 GPIO_ACTIVE_LOW>; /* PB7 */
+	};
+};
+
+&combophy0 {
+	phy-supply = <&reg_serdes1v8>;
+	status = "okay";
+};
+
+&dwc3 {
+	vbus-supply = <&reg_usb1_vbus>;
+	dr_mode = "host";
+	status = "okay";
 };
 
 &hosc {
@@ -68,6 +95,10 @@ reg_dldo1: dldo1 {
 	};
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


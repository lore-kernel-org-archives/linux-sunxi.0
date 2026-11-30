Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004579;
	b=pP+vVfTobnP4todE9q2ovrK11P4O5o8VQ0xs1Dgq9ta8iIljPi55YCtBNUMWEk9Tz1/V
	 DxUm2gP7nWuFLh7zaAdVCsc/LWTt1ux7XYDkVzLQv72c59XdcE8f6LNXbKDM2oB2BF/ce
	 w43sP9YZDDnjF1GTz4pCH4TokI8vPH7ARPso4bMVaoLes2tzbEfcPN0HM9l+pDOwDPQqt
	 2if/eLo4TRFUBXReCqBut7l9x7FfoopzfMTgG9Fn7IrbZ5RmM9ZfJl6FLksqy5kGXiRc/
	 O5oChEQACN9AWIMhANdd0RI5xIDqxAzQlIrVrm88ZImUc0wBITkc+jdYETz/r1/H2zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004579;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0/mOQyXafZKjb2zImPTBytiZ/1Wl/V1Jud7ooGqE0rQ=;
	b=FNT3zWeO+aIBbX7NbGs+txgtQhY94S1/z/uR8gfSnzjUpiUh+l0hgscxKE3cOLK/v9qf
	 zfOSJhQbNOSnieDYS/nPybPb7nITdKpFCPMFTx/dInU8eLVwynZhA2HSLkPJ/8jr6qKkx
	 5C7vuUbq2Ag1zANAvxVxwCxZUi+wBbc7lTXeQhw8hSrufRsIUhCTvFNnRgW0LUH0+xSWk
	 JT8QblMBt9FkmPVIBl4ahaYKX8WJw0CH3tu1+1REPWFiVO9DllTuKCwoEgFas2IbFDYsk
	 9EtGlT6rr9dJ16ODo2InCC7BPNzHLLv3kQEREuVRBrxvSglbP0GA8zftwH/srGaqmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Dljx8XhF;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1968C606A31D
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1968C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Dljx8XhF
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 330A845867;
	Mon, 30 Nov 2026 13:09:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0/mOQyXafZKjb2zImPTBytiZ/1Wl/V1Jud7ooGqE0rQ=;
	b=Dljx8XhFPCx/R4dWhIpVec+F1ay4xp+Gws7v7/7yRKu7CXuqZ2TJF8PiekyzbgiV0VnRVc
	wfkOEp05prLt8jTSmQ+6ANdGktk+/y5PojBE+NqR3Al3u+Hd/xo8kPdPFQ96Lvj0+H+/ka
	4rctyk6D3psdAtx6atJoI0fy4otAQ6obgAm+I71xdeDd0DikDfu7EiLlbPjJYrw9TQ0uq4
	iE9ClAz+heQEhpctZdVD4qvFYrwe6xuNviA+Wignn7mlSeEghWyDfxhokP9kYtdTDdl3Mh
	TI3IvP2dIY1k4iKyCCur25cF83VzajEaaXkTS4noGuaIZ2NWU2Piv86vw8DoTg==
X-GPT-Reason: legitimate_personal_business; the email content is
	a technical "RFC PATCH" for a Linux kernel/device tree (arm64:
	dts), which is highly specific and matches the sender's identity;
	the sender (alastair@d-silva.org) perfectly aligns with the recipient's
	domain (alastair@d-silva.org); there are no marketing elements,
	phishing links, or scare tactics present, and the subject line clearly
	describes the technical contribution.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 13/13] arm64: dts: allwinner: cubie-a7z: Enable HDMI output
Date: Mon, 30 Nov 2026 13:07:58 +1100
Message-ID: <20261130020758.3593663-14-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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

Enable the DW-HDMI controller on the Radxa Cubie A7Z. Add the Micro-HDMI
Type-D connector node and connect reg_cldo2 as the HDMI 1.8V supply.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..1ba0542ba347 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -25,6 +25,17 @@ osc32k: clock-osc32k {
 		clock-frequency = <32768>;
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "d";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -102,6 +113,21 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&de {
+	status = "okay";
+};
+
+&hdmi {
+	hvcc-supply = <&reg_cldo2>;
+	status = "okay";
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
-- 
2.53.0


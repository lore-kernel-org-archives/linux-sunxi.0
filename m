Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004566;
	b=INm3gX8gxP4mvtUSbvrrhXCSCpFW/Fpo2N6cb1FYro15f+hUJRBsiGzHqWdgWVpAkZMq
	 WZubzpMukkFQYRDAEX8uAvwi0Oj8clBwn7ttoQ595i3NN+qIK3CikQpRN7UxiGSTtp5pV
	 oZMGpjhYECg9eJtAh8JKDKDl7lfghMKQggom5vsB2ghG2qEuMYYOhPl3ci7VY0LwExSWF
	 wR8ma0yFfJ44CMXlki9ugOceXDERzl4xAB7VKr9uT+t6q5hqFk3eVvzi6bAfMVZeII7un
	 eIKAl4c/PpReHSWE4/LfTtkoUF79Va8TJBQJH0yoUAfxHyc2ot27bym+943f7xchemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004566;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSwBDT9uiBM17nX2TNHbndJ85Dz40rJKI+401EHyQio=;
	b=xMDWNGtmDPFQIE6Z18U85wbClqxkc6UDjJTQRm9MCYnHxiCdmjo+1mFjECjLtHwwLO+a
	 6EIBzahtAK0SkPn4LwS62vD9Xc7v2mv7WQlz5NBK/z4SvnmtGzF3UWO0dkk1HsLBZrJtQ
	 FBsfgndIhTF15NDFi2XzE5MLd795Z3aT//6jSiLI2cQIK3N9+800TSNdFuvmlUBprwFxm
	 w7QVnge0iTbw+bLGHcfzAlEHAim2LQJ4umI2SdyudAkXtLERDaTwNImUhxfSvdTmWkerj
	 h2SQDIHdpo8NUt8ToP9G2Co2e41N0lI8jW0ANlJt+/8I5QLI0MHcOtjYQfLBH/zTSBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="r+ScUVn/";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCB1606A329
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCB1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=r+ScUVn/
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D1EDE42A36;
	Mon, 30 Nov 2026 13:09:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tSwBDT9uiBM17nX2TNHbndJ85Dz40rJKI+401EHyQio=;
	b=r+ScUVn/oroMO+7V1hvN1HHGFQ1La+2USiG11lb9/L5UbKYOSqud7aCYXoZEEmgEQCGAQF
	fYspzAUEFO6p39NaqXGl0hPHeq3yGxibUuetEXLT32XWrsICudZmWFaLsPSJPgc5gwU2U9
	hUek6LqPDilVi2x45Xay0WrA56ozXq9poeIp7CPTJEAyvqLpeHbKapcPEw94dUBBYcrkLC
	QD538Y4IGG9ZB/dIRSfFyxmzTZzxTMmDrTXSflGRRVjf7cnQH9VEIBvTBlD6TYxRypfmGK
	j3heFCgpB83fPpL4X/WIyJ10T6uuapFpsSRQ3LI3GINZaMeV76haYGcG4/ntSw==
X-GPT-Reason: This is a legitimate personal/technical communication.
	The message is a technical patch description for a Linux kernel
	(RFC PATCH 11/13) regarding hardware drivers for an Orange Pi
	4 Pro, which aligns perfectly with the sender's identity (Alastair
	D'Silva <alastair@d-silva.org>) and the recipient's mailbox
	(alastair@d-silva.org). There are no signs of marketing, phishing,
	or urgency, and the content is highly specific to software
	development/embedded systems.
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
Subject: [RFC PATCH 11/13] arm64: dts: allwinner: orangepi-4-pro: Enable HDMI output
Date: Mon, 30 Nov 2026 13:07:56 +1100
Message-ID: <20261130020758.3593663-12-alastair@d-silva.org>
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

Enable the display engine and DW-HDMI controller on the Orange Pi 4 Pro.
Add the HDMI Type-A connector node, define reg_cldo2 on the AXP318W PMIC,
and connect reg_cldo2 as the HDMI 1.8V supply.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..a11b195a0f57 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -21,6 +21,32 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+};
+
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
 };
 
 &hosc {
@@ -51,6 +77,12 @@ axp318w: pmic@36 {
 		#interrupt-cells = <1>;
 
 		regulators {
+			reg_cldo2: cldo2 {
+				regulator-name = "vcc18-hdmi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
 			reg_dcdc2: dcdc2 {
 				regulator-name = "vdd-cpu";
 				regulator-min-microvolt = <500000>;
-- 
2.53.0


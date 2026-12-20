Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806026;
	b=NTPaSWDoySPhLz6SKQGXftK2Fxlt11dKR3IFwVm4ekv16HL35UZ748yGl5V5kYeiyDD8
	 6xzisgkIZgzRm8MIqsge54EoWSippqr1LdlfdMYYqGuRlvtFgMyjOwE8s3wMkkWhpl2x+
	 UuUc/1ofJ20s28KuP9ERu2BFIgHyUGZR6vFID9Wuu71eMiBTH+OatKg4GH7zp3DVR59h+
	 QmAncrpdLsn8weSZ61fpvyt/a9n2v0tGgLlcEsi7Vok4iUtWyYk0N7RS/Cga4NyFtGdo+
	 Z8sPDTw3h9PXHapypbPR6qzGrzLtOJRv7Mjlz1ImTeXqiu7+9/nWpKrUH3tqzIYWIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806026;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZiip42yReX0kaPnQlOhmF9VB0vlvP4WbOooNv0xrAk=;
	b=dr6PF38py2PnNUjrUFNKsw1wgEXxg/TzeKCzdd+reZbbRfV/Bw9zi0gJHgR0+Q0rwFz4
	 IFRkN6YJYMTMu6sg46Pmy0up3rNy9Dg5UHqPg6pHWFCi7kdT3puuVH7v3EGdvUYWKtBqW
	 SerwqpsYMe9GrEAN97KDmLTJdzbwG2AgfwsQIjiZMLFdZHmwJ485nFdH5p4W/Gc/M5DwJ
	 HuVEBEWQDO1blPUX0mL8NGaQO8Km3LztPBqkY0npvgU2CfKzMQsSKbmdoAkw9svEldG/m
	 mKIl/1ltluUeVk1MdrVGJnbpX7tKFDwoWjuYgAlENHbSL7bHoLpu0vmh5OXO8OOqnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=tHZBqTAY;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C98606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 22:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=tHZBqTAY
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 72E90405B6;
	Mon, 21 Dec 2026 09:33:38 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797806018;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iZiip42yReX0kaPnQlOhmF9VB0vlvP4WbOooNv0xrAk=;
	b=tHZBqTAY0yRadgghkP00SC7DiC3eNlplKF9uX88gVzyJFGSpGExCqAHQw0emsKj+fcwNE1
	bwrHsD77QHGBVrWu9R/REFb49q+nIzYX4uRwpZ8ifhRVI4O/n4VN+kprzl8njeireeRT9k
	selReClH6pBJ/3EXeF8h5lP48dmYSzuyRY1bmlTVJgMZh3YVx2t66MyZmoDocWAzSKvROr
	h15Sqh1JPMHpPvPMwcaaVBL4RsPhmfX/o8DusG0y8Fgdjm6uxGEsMLrch58YK+IxMKHL68
	cDZBkVjHOqTUweFIIZsHHO8CD24QeRW2DynH6ZKhIv4GmKVrTmyjynaAGxsR2w==
X-GPT-Reason: Legitimate personal/technical mail: an LKML-style
	kernel patch series email ("[PATCH v4 6/8] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host")
	sent by Alastair D'Silva <alastair@d-silva.org>, which is one of
	the listed personal mailboxes on the same d-silva.org domain, so
	From matches the recipient domain exactly. The body is plain technical
	device-tree change description with a Signed-off-by trailer, and
	the message contains no URLs at all, hence no link-domain mismatch
	or credential/payment requests. There is no marketing copy, no
	urgency/scare tactics, and no brand impersonation; authentication
	results are not shown, but with self-consistent sender/recipient
	and purely technical content this is clearly not spam.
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
Subject: [PATCH v4 6/8] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
Date: Mon, 21 Dec 2026 09:32:52 +1100
Message-ID: <20261220223254.3478569-7-alastair@d-silva.org>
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

Add the USB1 VBUS regulator (PL2) and enable usbphy, ehci1, and ohci1 on
the Radxa Cubie A7A.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index d3f2709d6de2..cedf798f2b19 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -67,6 +67,17 @@ reg_vcc5v: regulator-5v {
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
 	};
+
+	/* SGM2576 current-limited VBUS switch for the USB-A 3.0 port */
+	reg_usb1_vbus: regulator-usb1-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb1-vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&reg_vcc5v>;
+		gpios = <&r_pio 0 2 GPIO_ACTIVE_HIGH>; /* PL2 */
+		enable-active-high;
+	};
 };
 
 &cpu0 {
@@ -101,6 +112,10 @@ &cpu7 {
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
@@ -377,3 +396,8 @@ &uart0 {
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


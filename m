Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125562;
	b=DaF+MmLHRs8qiojnESC93mtzwzzwYJdVNZm9Xve06u+yTkfh52hAsi9iP8CN9bMpC70D
	 psNIlAON+Un0iMo3gKY0nSXav+gsLPi5naVMFAwvH+PfJSDmKLYBO/1Y+UyjTDJMIp4nF
	 kRn7lzeGy64xegdce+pWvgnC/Xlvx0pomgzYxi9/x6tyqCWQYUOiH5cE4a1ujDCCKwNmC
	 annI1RSidLMpJWO8sw2uPRrhuEDsb4lQHM5Lbx6URyIEIwu2FY3YQc5mxfxirojQ9xcCe
	 /+N5idZGLUu5T+GDqKadkCEXzcyoyxn7WpDvpx6uAHjJAAjSsuYTqu3JjvjTtBZFUnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125562;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8BxcIYB8383ylJ5BeUHyf3nN97IhWrLVqtkWKWoNArw=;
	b=4Lvki5IUQSjNYZRy2U6b1fNGk/5iMnBknpbf76GiZHCoGGAj1UknTxKVgvch/f68vNVB
	 vDBUMGsDqosTM3k4L0zsjHXwuHDiz4YMM6MGgl73CslxeVll4sukT7DtbUacowF4AF4dS
	 Q9858JzatVdKd7XR5XL948Ql+LfiAMHwCkh66T0z7DjOkS3M01X34WjJu8yjl0jjpfGsW
	 0mAD5A3XldLReX8NP05haOAC9lzwksK6TAR7aFNC9PEwdGrOSaqYuwJ90vON/codAL+s1
	 g57OTfQK0Jgru/C1bI/E9AAk1QiFpUp+t0kRvNUdj30VnoGXEugpa7Ubif+mcP9f7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k1ed4gsq;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A7606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 01:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k1ed4gsq
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D10544036F;
	Sun, 13 Dec 2026 12:32:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125553;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8BxcIYB8383ylJ5BeUHyf3nN97IhWrLVqtkWKWoNArw=;
	b=k1ed4gsqM8WdLdc/DrgTEBKpKCexW4yo4sbzWWCWDUrvmjPBnwiuRabDwYbCt3jfulhQC1
	x1wZZ/QGWnuM5j+Uxi0rGgserPHG8fUrPcYt5nhfqtmtC2jRC+HmD6Odhwjso8JYuCYSY4
	N20xCHuuXYQYqrVXBoRHZ8HhP8L7zbBgbc35apw5Pn7JQXeHZ89UvG2hZjvxjFqw5GWP1s
	CtphRLKXTbj8qI6vJAjqveD/X4i5+YkU3ZMe8UvJ2Kerrt89dK84K3OUQR/ENCCXPkzoM7
	fnsgioyYuayfNwXzoR5fDt2dgWLX048mnQUHO2rjzrieNvIzbTgIfDi7VyL5kw==
X-GPT-Reason: legitimate; the email is a technical software patch
	notification that aligns perfectly with the personal mailbox
	(alastair@d-silva.org) and the sender's identity (alastair@d-silva.org);
	there are no marketing elements, urgency tactics, or suspicious
	links; the content is a specific, technical description of a device
	tree (dts) modification for an Allwinner sun60i-a733-cubie-a7z
	board.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 8/8] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host
Date: Sun, 13 Dec 2026 12:31:27 +1100
Message-ID: <20261213013127.3204917-9-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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

Enable usbphy, ehci1, and ohci1 for the onboard USB Wi-Fi/BT bus on the
Radxa Cubie A7Z.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 7db69cb83ddc..eba5d0d49631 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -99,6 +99,10 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&ehci1 {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -114,6 +118,10 @@ &mmc0 {
 	status = "okay";
 };
 
+&ohci1 {
+	status = "okay";
+};
+
 &pio {
 	/* VCC-IO */
 	vcc-pb-supply = <&reg_swout2>;
@@ -338,3 +346,7 @@ &uart0 {
 	pinctrl-0 = <&uart0_pb_pins>;
 	status = "okay";
 };
+
+&usbphy {
+	status = "okay";
+};
-- 
2.53.0


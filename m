Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404427;
	b=hCvkV4VguaBKcGZwzBZOc1qTt5rDENZFF/urR56YngFpmN5h3EgmZOFkVhRcOhV8bk7b
	 T9tw5bttu9fRD+AzVDXZieH13C2raSEVgsVN78vDqI9eywMW9jWc/zZekwJGLngCZ6/M4
	 Tf7l833wCd8Gly1j00Wcgo6AbI5Bg+G/6665TIfv92zrxFmsQSBTqyiGgZUCt6LqKlZjh
	 qyl8tLuPvUNtNBNaqOZQBYrS1PDmQgr+jQou7vWWmwvjZ4y33UpozMbyjgDJkZ5prckGs
	 qeHGnz36TWgtq776dimFAjjT0UtZ2yjyG8HsnKeLpDuusHHsuziz1Zoa+mOfNMXvOkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zRihkFdhvVpv74DT4RkGcuOVqa83oyZiHp2v3UGSW+0=;
	b=H5gMKuS6wS0rMQTUXv+V+E0zU0B3gnFar/MnOXzBVYoznOLCWxgfPDSVSm6dT/twDdVw
	 1MahKU9tQCZE3fp7OYiRvtMHJEggv3w5dq/rz6DvRYpZ8cMtbAvDTS+MqAeYCotsISW6Y
	 fLpPFQCoM+rZdkodpm9kVR/ANi2++tL3xu/cm/BbHg80tcESw88Yp13HmsVM34GVXZqAa
	 2fajKMbSX9XQ23R6A4Tki16mmII0dk8OQ0knnFAzvtYhKnNXsHP/u82Fi1I9FalO6MjC1
	 /WNbexnyTtLVm7jYc1e+TrBgvcGV0cF9qF4R7+M++/BPOKEiwujrYaQ258YYk+xsMIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq4qqqvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2007B606A335;
	Fri,  4 Dec 2026 17:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq4qqqvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD511F00936;
	Fri,  4 Dec 2026 17:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404426;
	bh=zRihkFdhvVpv74DT4RkGcuOVqa83oyZiHp2v3UGSW+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hq4qqqvcYrejg3yEaxw1hsJOp/jofg3gNJYgAxzcsO68uCuC+FGn+rEotSwaTugq9
	 AFtUpUOuSojl7pasVvWjlR6d9EnupfoO8dFkoVn0xgqJ8fWiAB9///I9ABTw2/l2n8
	 FXaQSQyuzWcUj9rUe42Joyv6wAKtMz9PYxhrOC3KANQ4scRCYL76sfDlee2pJ93njw
	 XAYLr/48ZJP9LJe46RrE6hYVort+Ebw48+L/EqlwH1vCt2lPvOPhnAfLlwABTtrTXn
	 5F8q6EJ4strVWTpW34L2zDIgNThpqAncTBWrhdWJ22aw9OzWkJEsvqsjUp1yeeDQqg
	 9kAiFzYjwq29Q==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common dtsi
Date: Sat,  5 Dec 2026 01:12:54 +0800
Message-ID: <20261204171319.745792-5-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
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

All four Orange Pi H6 boards (One Plus, Lite 2, 3, and 3 LTS) power
VCC18-HDMI from AXP805 BLDO2.

Move hvcc-supply into sun50i-h6-orangepi.dtsi and drop the now
redundant override from sun50i-h6-orangepi-3-lts.dts.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only add
hvcc-supply referencing bldo2 on the hdmi node.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 1 +
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index 4c500ccc34ba..7e3c8e88d5f4 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -82,10 +82,6 @@ &emac {
 	status = "okay";
 };
 
-&hdmi {
-	hvcc-supply = <&reg_bldo2>;
-};
-
 &mdio {
 	reset-gpios = <&pio 3 14 GPIO_ACTIVE_LOW>; /* PD14 */
 	reset-delay-us = <15000>;
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index 0fe3e417f134..f1ce38fb3e04 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -88,6 +88,7 @@ &gpu {
 };
 
 &hdmi {
+	hvcc-supply = <&reg_bldo2>;
 	status = "okay";
 };
 
-- 
2.47.3


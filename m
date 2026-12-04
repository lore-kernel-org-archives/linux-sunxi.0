Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404424;
	b=zLVf0tOj0GQJCD/ayshaaDRYyzkiHKSBf0sciz+pXryFp/7awj7dM8U6LOMvPhXk7tXo
	 3LMGWxZvt7KkrWG68hOPBv5kyu87eLNlZfvkEnR4hHI3jfrvBaSMrZYPy0AzUNDymuqlK
	 L550WS+FPj8RwZdww4oXFXEeBVPsGSEvH3sZXYSvxkVPJG0Uz2Ap3JGC70J9B3BniDo/f
	 0k87c/UOW4S3oobvlfgah/oa6HEUKMWbW8dFpQO3PL+0Mvh/sYatXqYVL2/9uMl9kfl/P
	 QUu+N1nGMp2zD0digrvNq7cy/YIDnM8vJyDo0mgBe1ZOoG2SYKf8ERUSmOCGMH/tB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v5zwC0W0PTPnDx1gGCO+snhMAO26t2jUl+4O7bEIFAw=;
	b=CecGkqL1UXjQ5ka70gdQjPzZqFmVST1n+U3+YlNPzROuOVwvuHaqUBRQrLXHn76PoZ7z
	 iclx9rI9P7/xiwCEBcV/bQScb/IL7gTWzYF16k4Qy1/WhWoUOeZHBHyNohGZP+GIinSsz
	 6gwLVrZdhesVfATl9d77AtQIlisNXwmkfC8E/p9FJ7Db50FEFHIAKPFO3YywKktTRFID4
	 mfnG7YsFmSn8C5z0QvPkjrY9EY5iWsBGtLoj7MA7GaNUmK5QEoPGm6eon+RwuDSBL/Of+
	 E+mKIXUmtj9pBPNzsVCJeDTsAPS2EtpDmMppcmw8S4APw7W1z4qIWVwe2bdDIqnK2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfUjsBBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C788606A322;
	Fri,  4 Dec 2026 17:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfUjsBBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D23C1F00936;
	Fri,  4 Dec 2026 17:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404424;
	bh=v5zwC0W0PTPnDx1gGCO+snhMAO26t2jUl+4O7bEIFAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mfUjsBBtI1StbpxNPtnA4dMyGYVQGTdbPY+kIW1TlT98qyFYCHQgSp8HpK0FuLdZU
	 IuhY8655hl0Bsq/dSRaET86HzSAAFMJA10M/ip/peYn032Ug3iBU61Cd1tGlGzNtGU
	 axrxgQIGl4GtsCdDeIiZXsyg0inl22uzJERe3LYG0jwQmx3dzHmvm1rWlw05lOSaZ3
	 f9ZePGrIrbjvPQGy5OJPLBilzMMHWVHuGXv69+vNfunGKdfn6sOYJmT5ZfSgbMrz3V
	 CobNF6vJlvJ55yXgsrHQ4W0otL2/njkzRe+p66Vv5Qg/CA1TSzfhfRJWR/nx4zX715
	 Q0TGIAec7ChGA==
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
Subject: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
Date: Sat,  5 Dec 2026 01:12:53 +0800
Message-ID: <20261204171319.745792-4-wens@kernel.org>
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

According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
vcc-wifi-io regulator.

Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
and One Plus configure Port G for the correct 1.8 V bias, and drop the
now redundant override from sun50i-h6-orangepi-3-lts.dts.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
change pio vcc-pg-supply from aldo1 to bldo3.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index 06d872a78ee5..4c500ccc34ba 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -125,10 +125,6 @@ &mmc2 {
 	status = "okay";
 };
 
-&pio {
-	vcc-pg-supply = <&reg_bldo3>;
-};
-
 &r_pio {
 	led_green_pin: led-green-pin {
 		pins = "PL7";
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index a6e9731b4e2b..0fe3e417f134 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -116,7 +116,7 @@ &ohci3 {
 &pio {
 	vcc-pc-supply = <&reg_bldo2>;
 	vcc-pd-supply = <&reg_cldo1>;
-	vcc-pg-supply = <&reg_aldo1>;
+	vcc-pg-supply = <&reg_bldo3>;
 };
 
 &r_i2c {
-- 
2.47.3


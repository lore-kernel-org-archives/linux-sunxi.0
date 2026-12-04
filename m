Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404439;
	b=olssezy74cEZtXFy3sQV3MGLx4fwFJhgtuAe3OxqKI5IqflAZ1XMLNgSkx756AEkd7fr
	 1gTBfh1tjWwJYoDIrV8tWNjcBU8FrL7C3+m7+ffzTMjQfRFx0D0KKkj8j5HtoeRkWt+cn
	 Agd8PgBwE/N1gGUurudpAGEy2I2DCjLl2K1Wee2y51lb/LUTYWdwgap1GL6qTwhnVs5pk
	 W+UECRsTBUaMJQ+/1A577iPNEiVzBdjpVV7v45oMeLyzke4O4TTbGg5G4D91Q2wtRpnjx
	 2wsDu0P7HfR5Xhow8SMH9dqK6AFx+9zOlh6eg96XgdUI/HUAhXY6F2LV3m0DjC6OYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IkutB7E1wbV7fxQhDXIgw7Sz+zt+f0ChmyRsjvaW9ag=;
	b=jLVkMqXspxbltgCo4XCpxFit1qsnKWtADGExGg7/T9ZKCVnJZXFZSTffWBtE6W2tsrlD
	 Uie/JHxgsFgazcE6zPrxnp+unNRl6Bgc3NPc3wTZTr6aMTOxGQ/wUE4AzT2bvF6xvWGIA
	 aPOldaXxKlALFS3WjINavWJQcMmzf1k2cb4y14OUYWCJblPOZ2wQsMS8jpcXEUICcajGP
	 0s1hxd+oQhiY9arqXdOBPKumA7TGSZ59eEZ4Zf9dydpT3KYuhw6edDnp4bKuZA1ZUnQa8
	 Rw81KlCcEl6jJXCHe40OBVLOHdPf/T807VclCYhrHM92nKCm7wjZMqVwTUqbTt6PHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeu4eYsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176D1606A32C;
	Fri,  4 Dec 2026 17:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeu4eYsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E143A1F00A11;
	Fri,  4 Dec 2026 17:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404438;
	bh=IkutB7E1wbV7fxQhDXIgw7Sz+zt+f0ChmyRsjvaW9ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zeu4eYsbg3mzGQFyug4cStknT4eIAlQHnU3yyND84PJof7R//UsAthHEnAsuupUfZ
	 ideGnha7WnNwTlDbHeiSMOlVHOYTvb/magLHMsLE3ebEys34asZmYkhUI6UCwBN26p
	 fxq5yiYdQ3dnui+OJD8JP+UZXOV7CrqqyC0bsgd/T6sCSM8zJ2al6H1lxhfCyRxD1L
	 77/h5yoxcVdtVQ2woyqqxYvZwHSufHvMLzZhYcj5syI4ms8bLFjrGVF0j4sRouuSiY
	 nuUVQ7k/DR8iGL01CVHyPHE7x2t27rJr1mrj7gm+KJAzX2/fMzgux5FhMi6DEBAehc
	 j/Lx1M9hz01eQ==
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
Subject: [PATCH 9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS
Date: Sat,  5 Dec 2026 01:12:59 +0800
Message-ID: <20261204171319.745792-10-wens@kernel.org>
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

On the Orange Pi One Plus and Lite 2 schematics, AXP805 ALDO3 is only
connected to an unused DDR4 VCC25-DRAM net (both boards use LPDDR3).
On the Orange Pi 3 and 3 LTS, ALDO3 is shorted directly to CLDO1 to
share the 3.3 V I/O rail.

Mark aldo3 as unused in sun50i-h6-orangepi.dtsi and define it (3.3 V,
always-on, named "vcc-3v3-2") in sun50i-h6-orangepi-3.dts and
sun50i-h6-orangepi-3-lts.dts.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
One Plus and Lite 2 drop the unused aldo3 regulator properties, and
Orange Pi 3 and 3 LTS only change aldo3 regulator-name from vcc25-dram
to vcc-3v3-2.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 9 ++++++++-
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 8 ++++++++
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 7 ++-----
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index a571fb1adf89..67fe3adc47dc 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -46,8 +46,15 @@ wifi_pwrseq: wifi-pwrseq {
 };
 
 &axp805 {
-	/* ALDO3 is shorted to CLDO1; both inherit regulator-always-on. */
 	regulators {
+		/* ALDO3 is shorted to CLDO1. */
+		reg_aldo3: aldo3 {
+			regulator-always-on;
+			regulator-min-microvolt = <3300000>;
+			regulator-max-microvolt = <3300000>;
+			regulator-name = "vcc-3v3-2";
+		};
+
 		/* DCDCB is polyphased with DCDCA. */
 		dcdca {
 			regulator-min-microvolt = <800000>;
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
index 27bba0455093..435460af174e 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
@@ -42,6 +42,14 @@ wifi_pwrseq: wifi-pwrseq {
 
 &axp805 {
 	regulators {
+		/* ALDO3 is shorted to CLDO1. */
+		reg_aldo3: aldo3 {
+			regulator-always-on;
+			regulator-min-microvolt = <3300000>;
+			regulator-max-microvolt = <3300000>;
+			regulator-name = "vcc-3v3-2";
+		};
+
 		/delete-node/ bldo3;
 
 		bldo3 {
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index de8f570249d7..668fe0f4fd2c 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -167,11 +167,8 @@ reg_aldo2: aldo2 {
 				regulator-name = "vcc-ac200";
 			};
 
-			reg_aldo3: aldo3 {
-				regulator-always-on;
-				regulator-min-microvolt = <3300000>;
-				regulator-max-microvolt = <3300000>;
-				regulator-name = "vcc25-dram";
+			aldo3 {
+				/* unused */
 			};
 
 			reg_bldo1: bldo1 {
-- 
2.47.3


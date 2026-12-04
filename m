Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404437;
	b=sugGoppYU/WRXcDrahiwWb8e/GvppL1vQLTu1GhJOJgzCwT1UMbkXPvAZAmiHzqbRI2S
	 ASHyrZwvWBXeZTJ6Ymo3zELsdHfSP1rxmG8wiGVLm9V2Je1jz82CmsGDFXkWsZXekKAQE
	 G0X5sYuLYf7EZWHsPxaRoLgIQA88n9cvsZ2xvtth4THunPnCFKLRShGZUec3RKUotFkxd
	 AtxTERKZO0E1c+wBSnuzqQ5ylz53ANGsVwBzRytX88lWa9SewC+PXncdnpZc3YMsLN5Mk
	 mZwDuFsmUQ1KBGo2m1HeLRSEs6BeSmTunFTSvUUhRXjYp/f5XAYAkc18paz8Nr9erNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zk348rISyGfyMIzM1Gl7sDrK4b+CvIcQizVvTrQ2qXo=;
	b=x4wDLdt/0i1r1fH/yjEGXxLN/UUP7xTZEdCVtR2uxnvZVu8zLnEWLhPKfjdRmYx6Idk/
	 F9giBD0ri7cU8rlLuTfmmLEtHsrEJuBqbxjyvBSrutU3NQjYwGe2UWwYYV7wTXh4ntfl1
	 QaTHNg4YF7amNi/GlA+WXhwfP0rsoml3yok2YaMfyeZc1i8f7ZhO42UP3CIr921KAXsVN
	 UJMZgMU1ufpVfuc51rdzk04QG3NQFNtFZuhG4184iB02T42zCQbya+PTUr/wP/x6bu3VK
	 /qPuXaVt9TPR33dDiInbgGfLdCRN2t1Gf2Y68ZezVi1341dElfpHNassZNFbIkh/z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE3q3lae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2401A606A32C;
	Fri,  4 Dec 2026 17:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE3q3lae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75BD71F00936;
	Fri,  4 Dec 2026 17:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404436;
	bh=Zk348rISyGfyMIzM1Gl7sDrK4b+CvIcQizVvTrQ2qXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hE3q3laeSLCv7B6QG0XKiMvTxQYS381KWGTneSuaPAu8bx3qCt2tHsrKXwfOyWrT/
	 We21HTK2vVugp2badNogNw80HgLP3ztPBlhtQr0AKIgbFyHlHN4Fqwsh+sIsrQ6a7D
	 8Uzfa5NZA1L6EJbKQanxog7LAlxjT2R/L7EfBuLroS5wWc+102CimkjYDbrOy3RHr1
	 ls/tgbzA/SFGaS5/ukytf2Zty8FzfzOfi/tu9YZuLkm8tSASvfPd355IXGpqDP8d7h
	 60EN6xhCIPQYOxHaZunzrR1ezYUsvz0jFzLH9YrAqgEt2eMSkUjMRzFRyvQPm/xTZI
	 CwZFXgmoa1Vgg==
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
Subject: [PATCH 8/9] arm64: dts: allwinner: h6: orangepi: Drop board model and compatible from dtsi
Date: Sat,  5 Dec 2026 01:12:58 +0800
Message-ID: <20261204171319.745792-9-wens@kernel.org>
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

Every board DTS including sun50i-h6-orangepi.dtsi sets its own model
and compatible properties. Remove the leftover OrangePi One Plus
model and compatible from the common .dtsi file.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
all four DTBs are identical.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index 7e97d72a7bfa..de8f570249d7 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -11,9 +11,6 @@
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-	model = "OrangePi One Plus";
-	compatible = "xunlong,orangepi-one-plus", "allwinner,sun50i-h6";
-
 	aliases {
 		serial0 = &uart0;
 	};
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004213;
	b=C6KO4NfUBc1vJD568ruEPMPxvkyydnZp2c9CtD/ELn58AMCrMG1xNpW7k2HogkRv8ehj
	 pNapDH9Bmr2cOkYbR7l2ldfPpXEaaR5YQxChCedMIyMZXEKvk1Bc7MbZ+FGfrMGiLVr1p
	 BVRnV5fF6Q2Gfwoyh+gUXBHK2yrojxbbTELfIkJUi7mWtrJKB59ILmCV1vGDMKIW062Te
	 SHxtKJ1whXJaZYGI0CiAnz8DrHka5gRBYiAzDXvunb9VdOrKCIs9jTRdF/ILdwCp4LGJ5
	 S0gQkmLbEmPzx8erA+5LhUDPwa+gZwuT1YlqFRNT6jdkbu94lDLIkk2ml3t4UAtm3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004213;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2IcmynDhcuymEjvez2ex4HrDJIXyoy0SeNEUZYR+jB0=;
	b=tU1eO5yAa4EpHguOP0+T7dHp5rXmuKvKU5Cw6mkslr0D3+qZHo85VK7UPFykOObj2OOP
	 mZhFFTQ8ctaGdQ+j52mXd7YDef+YgADq6snz2+g6sFfZ1hUgssvGU6u7RF3BgXvbk5cyN
	 4F4GUx2zDCfUKcPHe+R52cLLbAh1+eilNiohT61fMo61R+vRoIDAqsctUKZY3yXfU0fVq
	 kvIFyQKJAxMF1dYs3nNRwd1dg0HSEKG6CxTt50FDLT/WwX2L9xPkSLh09egbgTblI0ygO
	 FraZZ+YqAiLRgGEzkO9WrgfQdnV1bezS+vEpzuOHiBUztTvJeOY8Ik/WQ+ihuNrxF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=d4iEFByx;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64D4606A329
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64D4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=d4iEFByx
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 6109745A6B;
	Mon, 30 Nov 2026 13:03:25 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2IcmynDhcuymEjvez2ex4HrDJIXyoy0SeNEUZYR+jB0=;
	b=d4iEFByxcbIEqy8vyf2a94mVy7B2HV5Ij5w87CGdKyre7QryJ95o1J8VlVjebH9sK2RzxZ
	236mnBKNjKOx0Xm5Wl/bHSIrTbxh04/7Dr9T4DUa+ypVC6lbL9xbnlWKBwYSXxoODMMVmc
	YYDrrOHCa5iG6UNjqDzPiNfO+Lg9kn4CuUouVdz17CMCRL5N4sLaPwR84IgiQCLRnwk5e4
	96atWi88Ezl9ptoY9CHGnNQy+LDucAGaU8u/oi9Y0gdQ41uy4NDKhN5DicYC0S9SVQWO6M
	b6JMUUnlivYXfWEK+fV3i7uoGyFjQOwzFQuFlNyJBOrmkMcr68kqStxXcc0a0w==
X-GPT-Reason: legitimate_personal_communication: The email is
	a technical patch submission consistent with the personal mailbox
	alastair@d-silva.org, the sender's identity (alastair@d-silva.org)
	perfectly matches the From domain and the mailbox owner, the subject
	line describes a specific technical hardware update (arm64: dts:
	allwinner), and there are no phishing indicators, urgency tactics,
	or suspicious external links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733: Enable Crypto Engine on boards
Date: Mon, 30 Nov 2026 13:02:52 +1100
Message-ID: <20261130020253.3574516-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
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

Enable the Crypto Engine TRNG on all supported A733 boards: Radxa Cubie
A7A, Cubie A7S, Cubie A7Z, and Xunlong OrangePi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts      | 4 ++++
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts      | 4 ++++
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts      | 4 ++++
 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts | 4 ++++
 4 files changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..fb12a430933e 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -71,6 +71,10 @@ reg_vcc5v: regulator-5v {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 98a878a2d739..a318aa698bd5 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -68,6 +68,10 @@ reg_vcc5v0_sys: regulator-vcc5v0-sys {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..14e899b85af6 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -70,6 +70,10 @@ reg_vcc5v0: regulator-vcc5v0 {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..332b3fcf6941 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -23,6 +23,10 @@ chosen {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999981;
	b=q9c5xUk0bXoJDedpRZawNdwnn0OmMKPHmx9NfI+Xq2Lm0zByhX3mHNLIr91Wr0HX0gJ0
	 6jOgCgMzysdn5EJMzFN8Qq4RiDgINXEXCubo33Etjs6UIx2W+jN6VlhANPnjuQDObZ9x/
	 OkhNOArmRtoCNZ2E52weM0xJKDosPI+pCFg+RTUhcwLepUENDoDtdt8pvMXD1cOSrvhU4
	 uq9r7BDEd2ZSXRbaVobxjnCQwz1XVkz2VtfiphZwX58TT3zDjtuAh8hpn9mjYN3On0qzU
	 b4npc9gs3XPfi3A24SHwq07+e379YEGAs+XzQm5dNPVzRty524t8olw0Ew5hsuHX4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999981;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PMGp7j+VZMALPuEDefoXKdyreuPF7vCsQwC/AC4sT0o=;
	b=up3yp95Y2qxsN/0Y8Bd+cZXD0rZyExOLawemrmQvoaWtmdsSLkYTQULQX/lTp9bvlkXv
	 tQWVQMwAC2jXbih8nEQA4tdTGrf7sv2OdENEY828POlhJSaxM8caGivJdALWZmhNevli+
	 qdQoiH3zXKilFl9tlhzhxT+9UB5p0mAd1i8Ink7s9eTFIlmVQE0rnCnqvN+ysBtakQhkw
	 jyF72QZP+IXKFYqD/VYfDcXgR05vRKj8CMemsytJtVJczzTw4UnPK28tiHdPwUeZeiS/C
	 4sPWLkr0TD/JivY7wEiBLnlUmZJiyt0Dkew1Gfj+Rc2BFpHKvJRHLP3A56QyTpoctEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ERtjtr47;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E446606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E446606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ERtjtr47
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DC6DA42A36;
	Mon, 30 Nov 2026 11:52:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1795999962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PMGp7j+VZMALPuEDefoXKdyreuPF7vCsQwC/AC4sT0o=;
	b=ERtjtr47EaCPawk/tQqUF5DG/sS3u8fPFgkggEFvcyeeLDlyaEsBxaOYcY169ykcXmwarr
	ItQcm8eBgGt+ZNodPzxtwHxe1xq3yNZuZX9s+VwCWEvD4S3mDS8JSTvlaxePXqx8mKzDHB
	lnGwVwpjQRM8aJ2SJfX4urFpotjqzGv962kpHRhSMINOqhgw9PxeOdziJ5r6M8JoEcNJbP
	TMh7DEArcEex14DvaKS9FaWoD7+2IMU2Robvj6PCwJlDjduUyLACgZgh/gzLOd83DemaTP
	XYP1oSfmtde+IZ7gU/31iE0zXlUQJB1oKJUO0i+KtsalljMUxHilDE9bfciJOw==
X-GPT-Reason: legitimate; this is a technical software patch submission
	for the Linux kernel, which is consistent with the recipient's
	personal/professional domain (alastair@d-silva.org) and the sender's
	identity; the content contains specific technical diffs, a signed-off-by
	tag, and a link to a lore.kernel.org mailing list; there are no
	indicators of marketing, phishing, or urgency, and the presence of
	kernel.org links aligns with standard open-source development
	workflows.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller
Date: Mon, 30 Nov 2026 11:52:42 +1100
Message-ID: <20261130005242.3366676-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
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

Add the PCK-600 power domain controller node to sun60i-a733.dtsi.
The 0xb000 register window covers the 11 power domains (0x1000 each).

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
Split out from the obsolete simplefb HDMI series:
https://lore.kernel.org/r/20261127080649.1982883-3-alastair@d-silva.org

Changes since v1:
- Shrink register size from 0x10000 to 0xb000 as recommended by Daniel
  Golle (11 power domains x 0x1000 each).
- Drop the unused dt-bindings/power header include.

 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e062b08006da..fe62d0e0b013 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -595,6 +595,13 @@ r_i2c1_pl_pins: r-i2c1-pl-pins {
 			};
 		};
 
+		pck600: power-controller@7060000 {
+			compatible = "allwinner,sun60i-a733-pck-600";
+			reg = <0x07060000 0xb000>;
+			clocks = <&r_ccu CLK_BUS_R_PPU>;
+			#power-domain-cells = <1>;
+		};
+
 		r_uart0: serial@7080000 {
 			compatible = "allwinner,sun60i-a733-uart",
 				     "snps,dw-apb-uart";

base-commit: 3ce19e522a53b81f208b340b30534515f7f12b9c
-- 
2.53.0


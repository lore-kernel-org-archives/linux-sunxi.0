Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973030;
	b=YWRTc9grSdTne6WFUwC5ftz3jUbFFAabyBKq5/2TZ5Orw8qAfA79Tx6ZWrhmvGIGuYh4
	 4vTCWlFbwGfyY1XPGMZlmgZgpX65BxbwUhImJWGzKGhJRvHHp4nP47jRsrs/d3wpuo9yf
	 GqZBpG56uSjecgKL8T1SmqoiPvk+AdUAN5YQU1Zef6A7R31ZfDaD0L8/KzFz4ztt3sxwA
	 NXb9QGdHsuJfsIA1W9HpWxrmP3BLoqgHf9ZP/WrvBwu8yHZbCrnKtShgTuitpsUcAS6x/
	 OwKJwuZWSGJfh7gCswQvEUDBs7PxxkJb2FUKSS6oLzcEw7WOYgG0sy3y9QFHu1icvNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973030;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yMmhZVM3G3YGUKC6hX463aPJF2G0C9VUU4JF1SQ84bw=;
	b=aoeoU0uPyfUaXP8NpufQQtqtuhU1gWkiJEq1KiLv9jbAgxJ4sX2mmtZ8RFpM/IyQ1zjV
	 k4+0bEIAKQdL+bBUj9Kh3S4qsNBWcsOmz5e+x0W/0axxFZZglq4HuMPRG5t/q63l3t2p7
	 HoTDYbvUPWwKCjiK8VZQ+rt+t0i5Xd1LcTBaUiP/1mP1beYPENcmdveGcQL5gUlK/scrq
	 +p+jHJrQjjOWRSwOncgkufkWxrTFO6UIcrzip88jxKJKu3exTHPvP5LELd1Wq9oC37WX+
	 hwOEXIHobpiRrNCarUdcMIb/+prjs4h39BPR/5axoPHBXNG+EywhfCb9cFqnohcVBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="GX/dTX1h";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7D7606A323
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GX/dTX1h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=yMmhZVM3G3YGUKC
	6hX463aPJF2G0C9VUU4JF1SQ84bw=; b=GX/dTX1hFl563sdiLj0TTCHN3xxGztx
	8QQ0OO3jH4Z3BFCfuLVNP2YLYZaacPsOiGD0PV7mrYeSzXo9AbI7IgyGFpeI8R6h
	ZT4VdhtjBUZv/ydqyp6N9RJkb9pmmJ/a9SfuXymjVJmQ7rQnY7YmFLyiR0ECPruP
	JibGSFPNwXY0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnH3GCXwxrKOCWKQ--.12618S2;
	Mon, 30 Nov 2026 01:23:14 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Mon, 30 Nov 2026 01:20:26 +0800
Message-Id: <20261129172027.2410-2-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID:_____wDnH3GCXwxrKOCWKQ--.12618S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxur1UXrW7Zw45Ar4Utwb_yoW8Gw1UpF
	Z7CF1vqFWfXw13W3yxt3WxCr45XFyUua1YkFZrXrnrKanrCFsYqr4akwn0v3WUAF4xAFWS
	gF1I9w1rtrnFvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUxhdUUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC5wPVcWsMX4N4+QAA36
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
compatible string.

Signed-off-by: Zunyi Hu <roberhu001@163.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac01..f91c7f6159f0 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -579,6 +579,11 @@ properties:
           - const: allwinner,mk808c
           - const: allwinner,sun7i-a20
 
+      - description: MR-DHV3 V1.0
+        items:
+          - const: ailian,mr-dhv3
+          - const: allwinner,sun8i-v3s
+
       - description: MSI Primo81 Tablet
         items:
           - const: msi,primo81
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..80315fd860b9 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -76,6 +76,8 @@ patternProperties:
     description: Aeroflex Gaisler AB
   "^aesop,.*":
     description: AESOP Embedded Forum
+  "^ailian,.*":
+    description: AiLian
   "^airoha,.*":
     description: Airoha
   "^al,.*":
-- 
2.17.1


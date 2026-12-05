Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485233;
	b=E0Pvlw69PeG/TEgab0pSUoXtk0DkEB42YcMNcBH3fv0iWnT8ROnkGComQRZraMe8NygA
	 X9zBlWkEN6fuSXYheNyKEA8x7DmS16YeNxG5ElBpkJXPptHMgtFE607+30GB4cjN4X+jG
	 ENj8ppsm1OEUOpIK/k0c/W38a3j94trGZKz66tHVsaMD7krv4dqZefb3jv8ksrvoTtX2W
	 XK2aEkxtZqUd/e6SPPePn3z82D/WWY+Eya2+ruHNpKkMSGKrBmh4k89VgvBuf/cYL86Fu
	 6ZoUDBXjJgsFtCqA5cK3n5/VJm3xsIqksHehMJm1wUM7ykPSthcr2lfJc3L3PJ/yqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485233;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RPo/eTMliYsB85Wd9ybexsAD+l5qdlmVfqIlaxXJUqo=;
	b=q/GHsIzR/296FGP5ILVyMDqnNf7GkjjMCBcvgL6TV0ubfIbMtx4OJh0oZDfQdEsU+Oa4
	 vQLIWg12TD4M00nisJq8aq+p97sTr6kml5dto7Zi1EwGid56+hDn39ToTKNqeuw4JpVC7
	 rnmu9biRPSOjghLwrQnkOID4FOx4nFtipSm4zfADBQHGMgXGjbdNjkXb8POHIFUIFMyc5
	 nhU8O4J2cOkxDFvrkpRn+zTj+il+RKDizrUJHQeZIELZxmYPt+tJHxfx283Udr2AQNglm
	 dsEIqZh6KKXYTZMTYTD1HpbGo50wpnsnWdGtv3VTazajphxmfN+uK4EF+VRezu4X79A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCt8bJtW;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE4C606A32F
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 15:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE4C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCt8bJtW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=RPo/eTMliYsB85W
	d9ybexsAD+l5qdlmVfqIlaxXJUqo=; b=XCt8bJtWIJ9NQanA485mxWSD8xr5Mej
	XsAToPXc7P3pugAJdp7FppfKEOzyHWhlY8XFUsB397YdFWitZl/CEBXesz0WIGtd
	yJeOJuRniZBVNJl6mUqg0eHr+5wcN8JaYVC5artTQMut1sZsHnTd46V5+B0kr6Xb
	JcNZw1V0Y2ds=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S3;
	Sat, 05 Dec 2026 23:40:08 +0800 (CST)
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
Subject: [PATCH v2 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Sat,  5 Dec 2026 23:40:01 +0800
Message-Id: <20261205154002.13537-2-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261205154002.13537-1-roberhu001@163.com>
References: <20261205154002.13537-1-roberhu001@163.com>
X-CM-TRANSID:_____wB3ZzlXMBRrYH4nMw--.1996S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxur1xtw4kAF4rXrW5ZFb_yoW8XFW3pF
	Z3CF1ktFWfXw13W3yxt3WxCrn8XryUua1YkFWDXrnrKwsrCF4FqrsIkwn0v3WUAF4xAFWS
	gF109w1rtr1qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMJPiDUUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BgCnWsUMFjfBwAA3g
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

The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
China. PCB silkscreen reads "MR-DHV3_V1.0".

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


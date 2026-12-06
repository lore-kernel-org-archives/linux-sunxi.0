Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525296;
	b=utsKqH4cuyWF8UtUiX2G+aeYY43kVX5YtpKAyJuEVed4acHSTXkPbwkUNntxQC5TXbpo
	 sJKeREpOM5zN59RdPRi+4ZNA1zDOZ+KV4jb2hVdvDdHCdww8kztv1iJDLLY+gzIT9UHi3
	 TImdocKiuCba0veF6PJS/F/sLoCf7bOoivu7B319c0XrisI2GzUN//KozOOo1bTFucEp7
	 vIer20QGGlgu897rqlioXi26QjdmImJCFJ0WmKX+Uav0QHOewhJu9jhYm8Rt8uiHHZ5bK
	 lFHWgn77LH/K1OLHBDjBG+eUgUnxFRjBVbSpPnSMvemjIUR82ZxeFsFA9021d6GetRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525296;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RPo/eTMliYsB85Wd9ybexsAD+l5qdlmVfqIlaxXJUqo=;
	b=c5zLtUyqieATGk/2vmF1GtiVfC5GorE7+ihVdBvSVZJzPZaQ5UXxIgBSGtp+u2+kbcyd
	 TbXKNchsjp9Uy65j9xkMFlwTqhiJ3jfndww2CeRdHXKXVFZV72gHlynqdaWyb+pkoXAAs
	 FQKx4VnceaRu1hjszBsM1ZzcTMC68dy1MEqKyI61BGNeN0D/3VFFNJ1elp+nz/+1PAIgl
	 R0c/iQDiEUGLuInRoNUHBierxhh+iqECoVfj8eCirGw9CKAQKjm/5a9t2LFXBV2RtkD8b
	 23iKNf1nkU+/HWBcq6FVH9u3vG+B/wpiYtjYXcrd/NhLp7huHG5PY/AX6Dqffvi8TQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pEk6Oq+p;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B201606A31F
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 02:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pEk6Oq+p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=RPo/eTMliYsB85W
	d9ybexsAD+l5qdlmVfqIlaxXJUqo=; b=pEk6Oq+pZxJdS6LrqreRKZG6cha+lML
	AgRnx14gnjMXyf2Tb1JCK8U8wbuZ+V7bpW8lqGnyQOh1JxJzIywbGeD/IaDxchaJ
	yIf7VgRpeQV6NJbIk+sVCpzVcKLgE0j1ZBouAI6/Jq1DWzp9uGX55g2DtBZw5s9Z
	yj/yI8XTZGh0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UDWzBRrBUkfKQ--.57256S2;
	Sun, 06 Dec 2026 10:47:51 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Sun,  6 Dec 2026 10:47:46 +0800
Message-Id: <20261206024746.6838-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261206024158.31959-1-roberhu001@163.com>
References: <20261206024158.31959-1-roberhu001@163.com>
X-CM-TRANSID:PigvCgB39UDWzBRrBUkfKQ--.57256S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxur1xtw4kAF4rXrW5ZFb_yoW8XFW3pF
	Z3CF1ktFWfXw13W3yxt3WxCrn8XryUua1YkFWDXrnrKwsrCF4FqrsIkwn0v3WUAF4xAFWS
	gF109w1rtr1qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR_uctUUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BdI42sUzNdbKgAA3B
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


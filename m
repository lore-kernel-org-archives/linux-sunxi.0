Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812873;
	b=wZqpQSU6qs8tHYqtDgRo1Oia5H8gxhGNfE3FRZ6V4QvQqeTltiHhgry+HkstV4uPoOLO
	 ib7xqM14xjnQniEohAJK4fwYB8FDSIWp7n7M1WU5L7tcQkTI/g5y1o7lXdLFKlEdaLBU7
	 8TdsJH+N7KV0SZ5Ex2j+glokBFWnP0q+02UUlY2Lx9/MZuUNWTii+5KRz33GQES/wz1Z7
	 vHszbJkTgx1YPDti9SnCKfq/Iy/kzoQIjeg2wshEiSgvL1zTbZuJzWhm4UYCbjjDTOSdG
	 yytdQfhkxW81b9TvchUr/It+sTGOGD3qRsYpt5xJnWDkySUOEuWk9M1ztc1PmTVMbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
	b=n5ud4pWvc0YsYH8VDrOeyOqpOdrYIF0CCabTbFJnuGajJbYcV+139qCFY4mp1IXYGMfc
	 Na21gHB8HE745kHSqmosgVNuXtCp/D/BIV4RxU1WbdaHwGECnaRf9vpe6qf6TraO6zUKS
	 l8ztsSR7cufSw5gEWqO+WO5gXLKJo7TCWsxfYz1uX++C0XdC36pHl+W1u1zDP6inlx4Mh
	 nNZNKBdGYi0kP3QpF6KYb23TsOWbaLX4xKHAw+Okh/YSBY1y4Yk0z/wn+qbIbmhF/f5X8
	 TfXiihaOEfyfB5y2a5nlfyfH2gMMpmrUFkn1uKi1jLkl2yHD6ZY9bikQlo9TA2hRrIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xa6UO5Gx;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2EF606A32F
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 10:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xa6UO5Gx
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-18818daa3e7so1011088c88.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812871; x=1797417671; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=xa6UO5GxMlQFQ4zdzelvqGOFCKg35XEDUA2Cz/+W3bWPayAdSEBOK0WDE2YjUPu4R5
         zb73D6Vw55Dx8pXKF94viJBIAb1e7cABpKqW1FTVOYkQgRtjmDkOqkQWEQ/i/xv0DtkS
         dh5TiAubYNZafo7DJNTawpS6NVPu9yo4SMDsl2BZAKNja/v9aWHC92ZlAxnbEm0wBB1q
         wOdz2cVh1pipGAquN1uT31vhb6EN6ZwpY9fUfaVjaei6REmaHc+NUdscd+jX7vguoKjT
         I+L8XYM2BAgBvpwWL5TfGvru6u1jL0/NhU+id0SB6Mf0P6VV1sdAKagB0wkTLEiUyWkc
         wAfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812871; x=1797417671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=27LQt9kYuOqaGax1r7IXk2ITgvE/Xb5R2I+edd+JrodYRHqLAT+GtTDhxA5BCY9Zal
         YjlJ7QG3WP0P7BEyWPZnJ5lRJ4kU2XbaieNdkJbW9uT9Ab9y/fuQzpkJo8zhovJIyB2C
         dP2ukmt8hR2zQKXLrewAeM8/YLJ1/ckii4+Q5Q/ecUXGi/eTZK3z5pvMmY9qUbMuWVhj
         lxtuGzO+eZbuAKAr3j+sMZidzi2QTJjtwnQbCF8tDK+XHl+K8svpjKiCVQyjUAQg8M/z
         G5Y46o/LECQzU3v4jqBUQokbZSQlHzbi45f1QJYSDCnfdsNojXS2NFKEIB8GykQNamL1
         UuLg==
X-Forwarded-Encrypted: i=1; AL+hErFu0TWmPom2JZ9KGdnjuPLjgGfHtgoUJuMmz3xpylCKmT5O58KQk93hSUBomOLwIMalB+1xj8VE7k+xYw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8epXRDJjvdn9/6i6HXNFNTgNjyAAIfkXoUqE82rLrJOQkOfibk
	Glg1MEKHUpSTs3tv/wtmDuXH22u4yGUQcMqwv/VNBOq4D0OqwgDeK4RU
X-Gm-Gg: AZFdTZdqxtcYoGtStCzaQUzEWL8vsOa6ktY2YS0919ZZn2hM5NaecCYkZYU2EU/ODuh
	hutMsYmapQwPB+heM0kFtG0fiPYJdMITZuNVZq22TCa7cF+qy0AgIqFKVcAJVLnPjJt3VckCHZv
	TN1dQuqsUvkCOGuuIlUoHmKTnKEpx6z53mZCwyj4/FYeVHtf0TudHR0bxIeZXFeH8Wzf3wxnl6f
	uyMuFJjWpL9qX5gxb/12LbltUiPGhnOZNebgvENm+hRfrgxKPRsKlIANTc2+yYRgNd40uGbLj9t
	VhFAWZXpLp9kIc1ZcAZ4eb+k1brVVmSBj3i+4XV9lALvRN8hbj6Rq57uXy5NsGyssDASKuuwd/K
	MidEuqikuyr6mlqT1v0QJme+rAaowkkRd5REI4TLl8rMT62/VyJL/MYqviTDK9myg3T2WyoFPkl
	BLjrBGEiU0pFi1uoDYAdvm6K2n5QeXcVJHn7naERqpNA7duewKL+phZbWjWC5NKHE1XHDgc52qS
	hjksWg7VdU4GyD24+vvntnAY5XiorV7c8WGKAZeJHS+CwyBLPfJNjVC8B+7TElScppdhcxerhZI
	G3oczEeoHrVQsIEUak6MfUQW5W3N3BGDj2CsIs8oL5GYN4OkzvJwJlfWN5j9RwMn1/T8CgX2jhV
	oNyEBEAl0RtVVCkc8BYN1+6nn+gxSdxow9ez/r2EBvhnmY7f9TmZEeRSjKzY3Z+zEkAXy
X-Received: by 2002:a05:701b:4246:10b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5f3840602mr4662696c88.15.1796812871434;
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Wed,  9 Dec 2026 07:40:23 -0300
Message-ID: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
so add its compatible with the D1 fallback. The A733-specific
compatible lets the driver clear SIDDQ before releasing the PHY reset,
without changing the PHY configuration.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..d9e4484c2a3b 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -23,6 +23,7 @@ properties:
           - enum:
               - allwinner,sun50i-a100-usb-phy
               - allwinner,sun55i-a523-usb-phy
+              - allwinner,sun60i-a733-usb-phy
           - const: allwinner,sun20i-d1-usb-phy
 
   reg:
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0


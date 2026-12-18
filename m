Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582738;
	b=Lx3IghklKwVo4u+3GvMhOkYdvSY5HYV/2bzFZmUsYT1J1V5hO0PAUi9XzLaFy1vwC+dB
	 wVVTxWTnhMqO6dC1+2uO+yEwTv1t00t4O6eGfKf0smmG4pAJx8OndMLNiqH9xsFpHsGpw
	 nmq3ddR3m5isUJCRMRZqPn3xsHPG2LoOfr1ilJZNalMxix4eKiwVfW4ffSujBPuMDIWOT
	 vT0o6wkSG3Opmx6dCZkjxxknZwIU5xbn1hxthYNL4PxT6wnQHngtkLO4Y3APXZwNcIHIX
	 5oSkD5RP5p26fcPrwKIRi0Cq0kOkBXcJVx/XYjEu46zIP2FecoW18bpUwFGsS7ZyQHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
	b=ibObhhUGQAhOhElENRh9qN0Lr8jqmUYL+P51mEcU3mGFqgWfiABb9FiJhmk3pSQphjfd
	 2l2k7F0rXxg6jE3VLM/vatKAYD53I7feIagZu6R0zDnktt8+4ZJDWca1uXFXSg0F7zbPv
	 NPMTWbrkvMlFPFm77MGB5k0ZcgODv/Q8WlczBalV6af+DuCAixkI5tam+vUaPC5sJA0Oc
	 hUX5gf4GLr1ZmyG1ylSF38lIuvitvnw22WQhMRcpzv16v9tsffO4NP68WSEiab6MBLSKt
	 yQBGJgvixHVtR4OfX49UnSNZiKpx86o+HFCEpHgA0sBP4elDptO/b+Mj/b++qTqfQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFijtrYs;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C29C606A331
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 08:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C29C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFijtrYs
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so235674f8f.0
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582736; x=1798187536; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=JFijtrYsHHBOfi//G8nbHyKhifa3Z7MNt80EXTAdUV4KFkoMtbX6wBUf1ZbqNOX718
         JMcL2vuQUuRWPiFBIDsJ5CAcbWqsDXvshbKyL10dutn3L7sV99+lfWATvfdqKWHhSLng
         eQHrgzgwsayLm31EbCv1exUZd9NXrNFa99fLZqkahn72AT+wAPWhJc/jkfD9Svz++bpy
         2DCg7PnIYuy7k7XbtDsnb00DGVAWIifOf1L+P25j9Zooeq+OfJP/I50Pxa79FxJEfDah
         UVK8iYA/ryM5K1oiCvdDVhpRyeaJpa/CmzBpEEpdEg+nOJswlJQa8DqrR4byURv4gxMq
         T2eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582736; x=1798187536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=rXdwavg7+uai16mqqTcVxdxpX/pp5Tw/f9NJN9U4PPPogRvtGbRcFWcU8Ov4ObT/xk
         9btHU68FBI5h2L8LRJXuK1SacFKBJmkzJR5hpqneL140jpixNkR8Q5bPCA1WLpSMtTaS
         faWjgeBDRlQfTIXrIvqmdezHRDYzQLz0FfeFt7CvYSHF0CXFJehkfSvGGFKltodgOPaX
         eApYsSldYAkxLg/oCI5pKEEdQGnltcPlEvKXddL0yJDMVbw2R0PCROjdP2PvFe+SFzpE
         q4nzyWHqffPJbpyvC0+EkqkV1vT5CPt4p+S18xv87c/2iwpnWFVx0iq8RhfAKLyWC/w6
         njvw==
X-Forwarded-Encrypted: i=1; AL+hErERZ7X0EG5VkMEHXWdmUR4rjiKB9Onrk8zx6ZhK8bqgtbrG0N41TgTMnIRaCdu3ZoTjkuLDnFp2mYOFSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQeZSSPRB6ABFHTiilFdD8CnexLPmo2JNm7LVJ2VtvLEiKTkIy
	j/gU3fzINS0xbfcnjRIjE3PB4J9wV4CkyEf6ZtVMyQQH7EvwD0+cjO1m
X-Gm-Gg: AZFdTZdF0tKrDEa1oUjOQTfrIpFIXQzZP0McKkFIADyKqLlEuyFZEFskAXb0omREpEo
	zsBJi5XPuqJd/AfSP+EbKjp9vxKPKkl33SUrJ2zn8MT8NALeNZr4V19wHIsLZ1ux5SISxz/fOFu
	h106TVvR1lUfSijdLP1aGHIMMNrQ4FIhYRaswkE0uaOlMblF0tuVD+FgvDzvTwu6nE4e5t8TF6n
	w+J4Vpq2Yf4aER8BWMavp0EbkG/wxwYWOCDfVWQY1Kh3d4/LadnyMTdKFtOfjc8+Qo1LKwNne6c
	1Dsr5WCVkTAuvHXzoCwbrfgCZWpMO2zAM+zNnmOkyLHDUPCqlvxT+5SsA/Y53yCh+f9zGpzRGSL
	2ILCXYC/2i6oBP17kpUcae43N3H9CwWLJqOnQ09iSftj5UrfyUaa4tEQ6UTHdz3/WASh62Q/inx
	6kamkAPrgYkz5rMDNQBflumrFRurBYPpmlKpvdPnSUs4B1LwH5mtmt9g23pfvA+nIS3nP3DLDJ5
	5+8qL9lZnUkU4y9zEDYCjUf2l0RY4igQ9bbMEFRrl+kCeNAG2hKopbatb+PRwJXIY1HW/519MPl
	WB3vcOliJaFomiJQMtkpvRbJepHReuZJB5WGJtn5M/MAjDpLHiaO5cqgD+RMxcjOPC1QUIxU
X-Received: by 2002:a05:6000:2dc9:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ec1d0dd3a7mr8511347f8f.4.1797582736228;
        Fri, 18 Dec 2026 00:32:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm19556541f8f.14.2026.12.18.00.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:13 +0100
Message-ID: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The compatible is documented in tty-testing by commit 1a0defaa83220
("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1"). The
driver change is commit 031a3d6de3fb2 ("serial: 8250_dw: configure the
Allwinner D1 UARTs"). With that binding, dtbs_check of the T113 and D1
boards is clean.

Changes in v3:
- Sent alone, for the sunxi tree [Krzysztof Kozlowski].
- The binding and the driver change now come from James Hilliard's
  series, so patches 1 and 2 of v2 are dropped.
- Link to v2: https://lore.kernel.org/r/20261217100130.2445917-4-angelo.compagnucci@gmail.com

 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;

base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0


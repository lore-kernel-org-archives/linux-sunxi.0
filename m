Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496837;
	b=AFDbFgssI2PlR2HZtub1Hu6ztCIAwP7qsWRQLMNwgJRwSgPqoWxc8Kg2SIXfLJFpzWGA
	 8RQupVLYE6CRHZL0rzKviRJafGndNyAwA+aEbHSRILG9NKFFJlPI/C/3STZEGMmYe0Tvj
	 QN7qlPEOZLTe8ILdxsuO2EdXteqV43wXWZ+OX91pPRzPJPpNhFmtocVpvGsdG5+x0asA8
	 /4ejvRqQhu7FbX58Ii4cssV2Tdd7lc1z9KQ7Ca0vHPyrnMm5GGqJgUyvxPPZWuYe/y25W
	 gPGch8g86+pH/79VwTX7DELGfsLsyqbmIL9kqNZpk+XN5ZQ10m8QjKiHRMEAra5TSKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
	b=spaGevaeutAFKVO7/8xwu6tbKGAFFsBIVQbKQeIzD9M9GflWHdQr/PsyFi65+O7Je39k
	 cz2QWHxGyG0YZrwb1HkRcX0DPpw/Mtnv29wfsoY/w5+M8rI8EQXoKcKKTKaJFkDTyz1en
	 ddz5mKfEUFBlOrR83JSLDj2RskL8D8DrW3KWRKDSheToG2Dzetmz5k5K5w2ab1Wfn5yHT
	 5urjdZ95gnRw94ueQ49Wo2mw1KAa2SX+jY86DwFGeFF7tDoclc2+UUwvoLxlwudjM9M4A
	 nRNR7qf33Dl9KjVjk6MB+Y3N9E1FelbTZXmKHsya7V6cB8vGjYE0P6lc3hF/iNmgCzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAikWCSD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B52606A69D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B52606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAikWCSD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so3579385e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496832; x=1798101632; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=NAikWCSDf8XHOwlk9Ql45jFZ+0i6gg6NHbmC4hdGQ7ElGuyk5WpImySjx/l5/isbDO
         dL7nWlKs3Ev2+ZAslLJZIXwKkvoaq4xhS0aD41q7kBomF6GakQ/Afm1JbEWo7cnNT8ww
         DNUhqjvXqpNHibio3c8AHePhWEuNtxYqnv5dKho1joH9rQ02BTP6XL7mvsu9KJrwYADN
         8dWEBcPhZ13XqHzHuBtgrhgq1/Muy3YIEpwkEidXq0ElftG9TWYMBqHcXw3k137+LHxo
         efLUR4r9UVt/dXSw2pcfWpurnoQpxWKyPm9N04viuaQmGnV1Vy7BzyHmcQWFE1cGKROr
         MzUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496832; x=1798101632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=PGTMs+tLyy8X9mqD1b+JIr2XSk8R1zuotLBNjw3Nv7F/OhCyahwci4HTJ9gCxdH4Mt
         eL7Ka1DA/LK9ufdpEJAecUyg9iQOLT3jIDCIa66Cl22UvL2vVqf9eN6ogivYVgVLwoDO
         nCqhzfKNUZh2Ad12aECpRvmyrSBEzOqnr03oyBebzCx3l/yU7Tvf+i3NMwet0JAA7+uz
         u/bT6xM63SbujcdZRhfrHryX07Rq1m4Vu0IfW2CiktSgbsOhrsBXBmKdfHhagVCocllT
         DkPtaaZu57PbyNeCWgNrTrHPAcLz9MOjCLy3xvYFrktAlG/6isO2d1y70ComojlJZ9eT
         LL9Q==
X-Forwarded-Encrypted: i=1; AL+hErGiA6SkeH/d6Ous22FFjOPkrChTm7+Jyw0PrU3gqT7Ry+s/mAozGkuuBm5aLtN6KS7AWaoSv82HOQsN1g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLep/ggqP1yGJZtSjIvpHx/+NX6is5cX1P1iqNUqjyEeZKFYsp
	d9pze/bduDXLV5+o6esJtz3GqyuMM9td8ClRneClYAsf6hoiIIcHjMA3
X-Gm-Gg: AZFdTZfT8vIhv+kkAVl8Dr1xQoXhHJQmOiNkVz9bxPuO6g9XimqkgaBkJv+jiE+NpiO
	WTQHBbvr/XMULzhiVu+YdXYnCoSm6lvoHugSlvWYCoq4mwabHuEFQP7u6Vp5ALA39HUkNPTpuhL
	n2QAstUSOiiY8bgKSsxlPgYzqRWVLsLX1PRt8n8pZmCuJItl98F8TFCqMnn0MEm4fD99NbqEeIs
	aahXrEVXWlCoUukFdTTnQ/3PI/dOPndc/u/R5j1Loq1jfYyK0lUGQefSRlN0MeFgdmOqF2132Hu
	c4ub9EPBMZb7GPyKPwqbRUyYsXIbl+PHkq32qzMZ+Bm6cF3bzcOsUnap53kuoxDRAEETl0Dbrxg
	FZIhkqrTtnXkJovZEoUd6caOwf3lxciDPTepE57lt1Xelhl3WM/z6UMi74Czmn1OCqNMNEV/3pP
	KbMezCozSVl/tKN3DjTQN+rtqtjncqAEe6UrKrgAY77Zl/0DLfomLfWtVzwt6VEu+Iu6czglqS0
	ZechljV9kLfK79ZdvJHShqGuKcdyvBZR2r7tRhWk7zCEyYIMg5s7ngDAWMhqQP2hzNUR4lseDM3
	qOUr+jJ2OYwR7RPDUhP6JUJo0A/GJ8uaupkcTrv17fOsl6pSm9o5Az1/4DdOkGsAzA2VCQsY
X-Received: by 2002:a05:600d:e:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bd9e0bae79mr16090005e9.16.1797496832213;
        Thu, 17 Dec 2026 00:40:32 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 09:40:23 +0100
Message-ID: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
register, so the FIFO size and the features can't be read from the
hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
fallback.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
auto flow control and DMA.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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
-- 
2.53.0


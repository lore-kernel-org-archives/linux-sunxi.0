Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501702;
	b=uXGayXJFO3Tw7zuuVeP4C0CIKf9XE1NhMPDcma0C8cYT1w+xnuRyFVrnclegV93byQOH
	 wNzF5xXRAOTK/pGHQ+3iylq2RYoYZYmgOqkiI2cc6ivooHcIPJcZU0o4vH44AMZHDkSoL
	 lM1MG4mXcQT5DNtALEMLAApVttFw1ijwYjtnr/izw//6Cn3lre42kbj9Gs+KWbbIwnVJR
	 e98ytU7JBZBm+tUWEiEpYc1hOLO6+sXEMJO9OLzNW0BlyrRaZFeAzued+SbiMOJowo+Fa
	 B9mxVMjPF8azRWt4P2Xq/GJNZ+v60FhH5L57ui7faxIYPr5V4KMVJeFWACePTumh1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
	b=nwwl1l/taf6urKaXC4ymREpH3oSjNWpE585zGzKGR/PWGDtkgBrAwpGVQd2zw1I8T2Cy
	 DuDU4U4utoTimsa3fmuDw/jcVpzy7s27VKokcaK2rVjsXWArKQ1PsRHHs2tEkrbiVr7UL
	 m9toc6eSkZe4g7Z9SRdy3oqUBbvhuAhxwD9+ZUU2YhoG2miOFtsQoWjwRbCMZKFr7q6La
	 t5Z5A58TbmNk9PWcPcwawB993I3VrZzUsHIL4QRc5qWH9y+wU1oAAYgIKXDd79wQVdX3b
	 3p5J1YuWHPm0HFaGI13Yx+JmX3JxoMbQ0h29SCD/CzFwDaqZ2BJXpIidIAi53C55i5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9U2bCdW;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D29606A68D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D29606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9U2bCdW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4670455e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 02:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501700; x=1798106500; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=v9U2bCdWmaY7jWFsnGia8TV4MPqwFBI9tDO8BkRojp6CDnUa/r+Q1wM40MLAmp97iq
         jy6rMAwHvgAvrn4C88cJYmmYXq3qVg3O5yxaq0vPNl+a8K7ggBEhSMl0SK5ubIs8C0c4
         A4+RQu4ozOHRUlvVXGcXjUW0JIs9AyHR358DvU88hsOPcKNeB0ulf0f4Cp2Vz+2++Cwz
         31nihXLGN5X8PR42ahcEqVBZQrTaF27iOP9c9VDxNHwg/W09vZyUQcPPkbOYKJHpBbYj
         4s0aY68Sp/ZmRD5v6MEKHJuUya+4NBKhy3ixm2EjBf1cpwaorcmPhdmBlTqDXhkaO4qv
         Ki9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501700; x=1798106500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=EH8YXiKQhzEAb1OO7fC8Gu31aaunGw5vrmFzjNPsL8aHu4qpOdAGbXsnyWUiisc/0l
         DR5bibRL18HkEF1nCiYooESfSBHEhz8AeyRntOAfFYAsb6sZYXOro/qBSd0s9Juz8EbA
         TdiKOaGpH1CP9D/cwBlYJT4FvlP9Z2P7IyeYZcPgVDY27qFrAwbsXa78EYY27LXnAXWt
         gbCYNCiE4b6l/GnQEldxLMA4sDz/rYe5azmpYGUZ6VYIHbu/hOpNnWQgwJIIPQ3Bzh+K
         5UIhg0RRzPByZ/GAmLmlx0jNFWprlElZnuvg6lcl5urIx0XdTs055mwf+7LfcgOZhx0j
         Fk/Q==
X-Forwarded-Encrypted: i=1; AL+hErGlUaJZss5dCzGEbzMZusHkaMTAH9f8ic+eXpQJ4glmxCT7nIWfPjvlQmAVPigqQUnucA27c7rpW2jHbA==@lists.linux.dev
X-Gm-Message-State: AB4q+uENhraq2jmoyZrJ4S7dO1ic6n5nkFD6dCRZvCXmr6ntOt1YStjX
	Na5kt61pgjnLJx4hWAidbP8ywBAXGYrTfS244ZncwTjTRnOP934fSwt9
X-Gm-Gg: AZFdTZe+g/Cxtbf2Ok+d0bbrZrBg3yHGDm5xx+IQWLm0U+E8GKgtb0LMY5fgNoNwuY7
	SVWx2spGyG8V4eZkp5veQwHyNZGcIUd0wSnCFl6N4oaLenj+mQnye3j6nhF3KzYg+IcsLO43c23
	jbUo7QyjBUhtZ3KpBmi6yiFhcQJsacV8DuboQ+gdQtev+ROO7FKWGs6TcxztFSGT69gU8pWcNyv
	7XwfLMb/iUhcGwg3cX73S+azaLwudNYWDX1jY1ZqswsxvSJoaKlPGewNlwqIJyJfrA/LcNWJw12
	Fv7tDFX6PLiXWCOw2fJ6KBP/t5PCSzJViwkr/meoWxGj9zcTuA5lGL8P51QDm1dj1jOGSpjwpyb
	Yp8/rFHz2jdfbzO1y+d1cXiHDTDIpWpYjTuaZSHhYIXPbnoPJ0F2XqErs8EVZELZ2n0Rikruqct
	+TYGM+iG62vPg7WmSW5+s5473amb4hVbzUzI11rBsmxbQTRKNasD9KhUlc5aL5wmUwKPaxtz5ds
	t2ryA5q2aWy/u3SqmojzoJiuFZMNhBLSA3HKjwTK8z+e1tfV+QmbFlnC5GBGMYWfFq8RfMl72O7
	aoduvJoBq9CXO9HKr51nrcPls/n/2WlaumptxaUsj5Wu8t8UxQo9NwIamYQfT6KhAdMSnSN7
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr23181715e9.6.1797501700418;
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 11:01:30 +0100
Message-ID: <20261217100130.2445917-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400144;
	b=3R1ulgC211BmDgGgjpasXukUwzJeM0a+9I5p348+DZz1ekr7X/QU0I+SEy2r81yVpi1e
	 CsECCD0/om9QdudWmwpwNrL8oHAJkMlPmD76MN8T6wwHlqnzmjE50VBMImaYyjNdu4jYt
	 drV4BRkpZvTyI99t4gMt101MnN/eeEam5QOZKX9hGkCpvZQWVIuTy35+6iC65R03zF1pk
	 C4B0MtUgCcrxzeshVdGpku7AiFMWM7P/qosquVbdwAswqFevfftWI40zs/QUvHeeQJ4wC
	 ECX/Iae/oHI/3mchCpTFcH3d8yhccyyC78dOYHHVyl9VwebZR+C+ncuBKZPIUVAf3jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
	b=WIs4n618KVWmjpl6iC5SeNPZrFVxsSH1KNYRe1QRUrl7jDFYOH+6VGFjwbKArU0fdBm/
	 +wgC9yYZNNsppCxKlq+5hyP0A25jOowzaSiF9pYVg7yovwHWiClw3HDMIersgUr9RM81M
	 vsic4lUf/UfyJAdcctIG8IaquLiuWjwesjcQmy0v/Hiulg8xmsqQqBCUVRxAWaINPXH2O
	 yfySiiEUUeFp8B0pG47tX8mDBANlOH6RAlrFB7nJWUDyyNfUblQ8342+akAtGBpRxrkGW
	 fCmoXRG81G0A8Hgvi+jr8noj7adOE/NLDATUDXnqWAIM8en3LhNB9qiqQlvtP/5O9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTRr8ZlR;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D70606A68B
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 16:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D70606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTRr8ZlR
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so740579a91.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 08:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400143; x=1797004943; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=xTRr8ZlRuI2G2g0HnMTFrlrxCAlwsritnT7qIU6BbIj9VX2t8Ve/17G/o8h9lUzJHV
         Zd+Tnii30h+BaL2Y2nLmmMOl9+SZWj2EKH+9ESUgzoprXzN/esWLNzD9lEZ+rdqa+zP6
         zFi0P3M4mEsTFL7XFUppB5awFMd/kesjofETPqDoV+rRy0IjLnErr/FWj+0A3SBgBE9c
         hEGQuQZRKvqAMhfEhmj/v/tmP2oULkuam9r1uZOvmS0vwg/sHrdA8mmL8meFhcYK4YhK
         OKYDQ8UnAkvzajDTBICT3Wst9g6Q5RozSRWJop3Ryi8nuKqDPzCLKPVXBpnJ4i0XXbYE
         M93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400143; x=1797004943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftc0LGBtSc2488MAat1Chqm7QBcrjE8sESGZCJnKhNE=;
        b=nGN8nf1Ik1qpcs65Qq0Hi7Y7vQyDgGYNiwfBuX5aUpYB1cZoHRq9ybCFG9BbJ0t6xy
         dx8hq9a/BW7dC1+8w3ec+en13UmJlVQKAyenveUjouwE8KjcVl6MN3miAFYW/CaGx8+N
         qjrGFJ/cyZbuCe5AXDz5mo7iYTP7lfHlIEqS6EJN2NeuTknuXJS7EXTlVtf8otGMKvuB
         5R7OicgpeCx8hKi1kOIDfUt2PTGGlPanV61cDELoqlZ5TP84W+3Elc61OOs7whKTe4A/
         RaXa7jzICgckmDTpRf7+8uCIU5lxjYYIwMMKhPwXWrGbCN1BAgH/TpId0gNmxZpkaA39
         /IUQ==
X-Forwarded-Encrypted: i=1; AL+hErFMbH2q0GyMRA9qKLht57pZPWTwI7RIqLn7CG907MTpHY3AOszfixmSZvD6f4xBnaV+R7xDaw3ad1fvTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLud/BfcwfCdO5RBvAKZuK7bDa9h5NU5to0S6IawGC9ZoE/qck
	Yjyy4XItkhKgddWY5474WRc3y74gm5CT+YKXEH1e/b9Yz99dD3L8jh0KZ1oYgLNx
X-Gm-Gg: AZFdTZd59lyP0QDvjro918TEBvcGls1M25ZEQS9YSTAirxttyu2+ePnh+4/aMfeQrhT
	zCH63p9OUxlIauarZ3O5YO2M8/ZYyBqGE3Scsi3HlSkTNKZnE5ymi1+QUhD2Fb2Uohpge0bBjpC
	BV4PPmxp4qUSNZwV96Ec0SF5atl/c9sm3fYP8e7GfwEuM+JzktvqfTOzSOd31CVyX3KorM2bw9d
	O2Li6R+NdL11POSvzT+xi1ltR8UgAbL2nZXZOFwlFVSvgpBIxaTRGnYa5cQSfe2OlIKbVsaWKyY
	4YsBRwS2ar2bfZTYKgc5tJkWaeCNedtajqpMWDvF5ZuCgw8ZfPjxLmFB9tasbhhST1gERx/FmJI
	9swhrysagDgzafH7xluQrnPiEOOBvKoSCBkIRGR8eCfQVOluu5rUY4nIWpPAU55Q28U1oUaEPHm
	tzw18npK+l7M+OjVTcdLCj5/JTK/tF5HRza+LufSnP3Qw2o7dSKWxEpdCZjLMoc3GNoxg1cH+xI
	AjAYrH1KTzjUNnd/32Aw39yVxCGPD7me3Mm0E9ZnToKpLUX5RXRWmr9c9Kwaa4beNr3ZNfNdqpM
	8qk7HchwWq21SplP7StiVA==
X-Received: by 2002:a17:90b:37d0:b0:3a8:6045:5a19 with SMTP id 98e67ed59e1d1-3b5e0690dd7mr2156206a91.37.1796400143328;
        Fri, 04 Dec 2026 08:02:23 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm9886080a91.14.2026.12.04.08.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:21 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v3 1/2] arm64: dts: allwinner: sun55i-a523: add I2C0 and I2C1 pin groups
Date: Sat,  5 Dec 2026 00:01:42 +0800
Message-ID: <8489f8669cee9778a6db7ada124ba9a6acdb9b94.1796399781.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796399781.git.iuncuim@gmail.com>
References: <cover.1796399781.git.iuncuim@gmail.com>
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

Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
that are used on some A523 boards.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index ced544154..eda571c8b 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -156,6 +156,20 @@ pio: pinctrl@2000000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 
+			/omit-if-no-ref/
+			i2c0_pins: i2c0-pins {
+				pins = "PH0", "PH1";
+				function = "i2c0";
+				allwinner,pinmux = <2>;
+			};
+
+			/omit-if-no-ref/
+			i2c1_pins: i2c1-pins {
+				pins = "PH2", "PH3";
+				function = "i2c1";
+				allwinner,pinmux = <2>;
+			};
+
 			/omit-if-no-ref/
 			i2s2_pi_pins: i2s2-pi-pins {
 				pins = "PI2", "PI3", "PI4", "PI5";
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265966;
	b=ZS8/qPNfJ2Ce5rY2ZLA+H3KdLYkIB1zaw2tWmJ5Hz1SewQI/S0bCOzgloCmZX/GPENwZ
	 eZ/+RwxJ1I/BgrI+ixf7zNbkaEP2ph4Cg6AMXOoOzev8z+aicNgfIV17Pqq+CclcXwUVh
	 XJajmxBcYWLOxuLxpGY6ghk9HfljoJh9EYMNJYi3PKNRoPB/05Wx9SiNV2eEuri7j2rnM
	 GkOmZT2S7U9LLct2+iW8uQVR/Chp+EbFuEaTS9xpoE/ZipYvptbBnRyMvFyflJfLMX+3F
	 0/o+GHDpEpHhl/Phm5sBFDwkEXrjHUC7/kkqNdR4UHFPwZMpxovVFrRpebcxcH65hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
	b=xAVpGr2tSkLrj8zGQtC0wUCPD9+85kkwxSqb6AC+CbAj821IgyliOZXWCZHd9lW+hKdQ
	 JUivx9I/DqqAzcEsJ5CTIpyzP6jOm6TliwOMchTGhyZoLjOG5S0LckN/1UoDR+3teTPxA
	 +KhuMYpesEDpcaX0DeTbVIdE5iG2LcPPYXCJ0Px+bor4v2a0kssvl3gr7q4XU43o0DuOq
	 9S27XuHpVA9jDyY9DmkGLsA32oTJCm21cctmdVJ7OCBf9YkERnR7/6ybu/8Wwe1vRx7Dm
	 jjiEs3b+EdnJY5r5NsCJf/k1Xt7gLRO8xQG8bYvkEqGq0X9bZy+CA9qQlL8iX98jOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ku7Oixdq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3CA606A33F
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 02:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3CA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ku7Oixdq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so3773594eec.1
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 18:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265965; x=1796870765; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=ku7Oixdq1BJMt4iaHE+02p6gaS5w2HhrzghbQ520jgBkv+ImVianNfla86Yg08PLfa
         +M/1qie/9UhsVBNs/l+9oHtyp8teHVLE2kmYLINz4UacmEhC//abVnKHhsWSAUDBvX+M
         /6Ww8dT3JntciqgDFH4ZfFtA/RsSZoe4NtYYUm13H4DDZdOSBq4Iv/7MdWh6VZECXUjj
         uzx6/usjtl7OdBS4rSyPjTTVZ+xXU0mLw3J10OxvudQvN8zB9Huy0A5jK50VMz9+GnSI
         asLtsqAcAiEsTXKcJ4TqrSyvFVNYbBxgskGtzRUh/yVUcS33/Ugq1Ol8OKuLgvhtpxfq
         ew8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265965; x=1796870765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlxvkyWgtjX5gGCGe/ukIvYTHjGvHLqJNaRiVOV9VjY=;
        b=Umy/v4hJ9A/Eau3Frs2A+bM3OY1KGFm3Vb+Gz/A+bh5p1VLvUholns9fIFjREZPVOe
         cbrXQkCoA7vXW7sKXSLKu/fU0wMcWmDxzuGryz6CQ3nb7Ep2zZ0qDVrA1KQc9vPNnV7Y
         cswJTBv0Oog7YJ7qIYkSbJQ6L8tU9uOzgNGUu4tF8g9gsA6hkWVf6NDWrdef4DqM+VYv
         C7TinfoAkq8jh4Lvm/yjRTYQC8LSDnR/nqjTfGyigs3tOjJrnsjdfAjWr65opDWcLecH
         ivqn88gpRgjJp0Kagsw13xUm/5fcWViDKlkkKfxAghEuaXelT4g4kBmzNurLjrkDJByx
         k/IA==
X-Forwarded-Encrypted: i=1; AL+hErFTugqAwRTvcVbWM5yk0OyCZ4bwmpZRneddwgw2ECHP0SWSiph376tPXZmv6R6TQxgRu3mcL/Pk9PHvcw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8GeQ5Y+/8ntcgpSEGCzEQUCnPjn1B6LbE0vJ2XHC+950lQRXyl
	qRMjqPrQCLpgmVtqbxLZaiJSRmU3FZcpA5+WRjlpI2wMFD+2MLq4LfuB
X-Gm-Gg: AZFdTZfQ1cwYQxjFuNhIk+qNEptU06ONgU+K1zpEz/LGlBgI129iC/d213pX/s1KnyU
	2jRNYBTIuyl8ldcqUfjOPC18GUhx2LDx/ElmcS+4xZP5+CHXP1yqD/mex5pP0PPIRsM0W6dWGu4
	P+GbVdgWH4KEKSYE2uIJ8Uy23wZaMZLREoQ77VhGHRtWTPcL7SWwZZD7WIDzkqDlfjt1TOeA3XC
	8Wm3sFszXE9mkL4tkeOz4T4UG4yZuXZMNVPPCIzRywe57N7jD1S/s/YER7H6dOAb+HvmrBV20RN
	i4BkIwC7zNUjTRF/PiiH2RBe5Oh25Pcj0ZEZo3sp0Jc93EG70e9OCAPWdakhY/Qv/03KiIzzMrq
	SImFtgLo4fptYFDLuagNIYumPioZg9ok+PG2snDjwRcclqP4TmiltsFme6GxzrDY/U0ElBd+BxU
	7JJL0jl6+CmW2kJVFnAtsM3MDYCHn6B9rdRdcnSfWne3cYKCtUK4pQI5ZWqoHfRHYmH/Uafad1x
	JiG78nGfDcJqBN6Yb95BjKOnLhgzb0HEZ1rtLDoE7am2QL3aXlG9OJoI06f71kRlar355Iq6K/c
	ZgZcsJcNutlJlt3mxaHLcUxmehHfenfci1o19aL7cYu9+51bNnbSDgA=
X-Received: by 2002:a05:693c:80c2:b0:35d:4185:5395 with SMTP id 5a478bee46e88-3856eb492ccmr44750353eec.16.1796265965309;
        Wed, 02 Dec 2026 18:46:05 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:04 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu,  3 Dec 2026 02:43:36 +0000
Message-ID: <20261203024338.13729-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.52.1


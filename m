Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916591;
	b=K+vXNMOFldFaN8N/ubLo5tnJf7tP2HwFWFO0z4avZaE1IJ5s1DqHsKpG0fCDXc/kxL/k
	 BbGqV9H6rJdA8rJ2Feks9ZJ6vplm6KoCoDALVPjwIqZ0xtQ9Xz1go46eDBgAIx3DdFTed
	 n2roMPLmpsd490WRKicn9PZqVtlLgTNrgO9CdAvBdqWweG4+gnK9nH7w6Xus5L5e0Srf0
	 axu0wJbpmcU1ZJPdHfbZiEgjcGz353xDAx/hxaUPA7VErBjUqTh3Y2Qs6n/9cvA1rS9Ss
	 86wIA0QaLWZlpUWBeNaFZEPUeuv12wLwE5ba6uqu08jCPi0fGltvZElW7THI+pT4tPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
	b=ByYU250+Y2yGVPktwmr8Padqxv1hiwg2nfq7YU7+SlC9OBhSVJh8hdDXDdSv6e7OPnhx
	 VLoBGbwtn3Kua57FmQ1YMWWeRuMVLQmaTfXm1v3cmvSw5+gOnNQb5TFcO4q9eMmtx9jGQ
	 r4h9TjN8u9+bAg15ygYnPxV3S+AQgA6/Wg0NlSuilxEH8+xzG6oU8feWa83lxktY3XqKe
	 e/5DY/f3ulZq0T+TXUjJYkCWbP4X+y7680UXowgGURjG9yH3AAI/liQnlRLO2Yy/YuhhP
	 TVCjmZ0jtZDq3v8otI/ogWgZL8cNWU86lGG0A2lbgd8VSZO4WqYVNEapvZHwUuTqtOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+VQYC3N;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A83C606A32E
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 15:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A83C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+VQYC3N
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so614384f8f.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 07:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916589; x=1797521389; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=d+VQYC3NSkzwzycKC4j4s1Ce5lRL2nsJBh0ZtQ7pSCAKMGpkAmwxorshMEePNQPSEQ
         8mzFz5rMWuXGk3wRKt2yWpcLgHUC9zgAj7GKhqlqEDsMatmm2k00b6ZsxcNVLwFh7Lit
         lN6g85VMNmhs9X3p0X2YcKHbZIHKmL8a/cepEqQ7GCWDb+3Xlb8kbVFYwAB0h1Sxg1S9
         Zww76HCp4bDOcxqh41jACOZt6cThg9LvME5iBSzbVTDWec0YU8gbUsJicO9DyOdg8tCd
         ZscXLJV7MCsWT+fnms5gHPbsJ1vUImtQM4UP47EodGYDfeQoy79Ok473lHQR7xeodtwh
         ltuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916589; x=1797521389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=JBN/ZCwTDc6eMaNGP04kAfGP6Nn2e8eYfvGUIBCvG8g0NNbg2GDjn3v8qjcsgcEOmN
         cbEmOBMkWWLE0nVyKzTkp8KJHAIOvEv4/hpPCf5MNkGgRQ/n1/Ti6rZk5/EWxeBdizcp
         naWvHV8K7rcu6i4bsnz/0zzNYn73SkoR9KKlFuJRRBMe9ovvX+b4ceNw75TVRG1ULeVx
         5RlWPFDjjepGP+vUGpm8rWRX9pHCwBonHVCNN8nh70UeC3WcFHzOEq24Ixw4bKkry/Nu
         vW7PaPK7eNRsWRIRoyOFPMTbWEj6bi7VTAmHxSQUPLMw4QQVfh+i7SZ4AkXJpzx682or
         I+Bg==
X-Forwarded-Encrypted: i=1; AL+hErFea9MRSaXnRYjFqTvU8OkC9dtV/6BGXEOFJ62oHs1WGefm0QQgjPW44ODMlZkuLONWT4cuESuFbYXNAw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/0Un1Pl83K/Y9NSSXl1dRrCV5Ow7vpUt2RkJlEO8jlszOg4lc5
	j0MAvjFXRsxQweXwshY12SjWbJAxFP0nf/IaRnAGWBwWsj71fea6yx6E
X-Gm-Gg: AZFdTZdSsyZaoVjAXiMmMLtsjvDPS2NEUVzevnDnsE4mvoI9YucylQzoCcs7mZtAdHH
	S7Vf+8scBghMVYtwsTBkk0YdXtdQrcXWdsKQL89RRMG4bbxUqO9Kx4/WKoF9Pe5CYoGhpcxChex
	gNQ5EiaeDLiRGSWHnNZULLRtTH4Xz0D84WzE7zV9v4t+ZSC+mOv63ySm5B4fB+k+4TvIT+GlP7U
	0JNA9DV7MCO7Z3CZm7OsBY5M2bxlNqgeepSkt1z47/IwLk4E5oTggCx8zhNH6mLKot2XtnY1F/G
	Kl1c9BKygSF5o4giIA8mnXP5YVr9yxKH85tIfmqk/4xQ681j4e3WVezwmXFAnhh0SqWInDdBI+G
	EcrGIh+SxhdwcbxdgdAjP4BMIrZPmuv98kTRNVN98uZ+inXoAiCsHVElSxODfekxUihaGZ24t3Y
	93QdrhZJOv7Z14aIqEk5nSfhmDj/KPVlG0+DJ0LZ7v+tzZ2B2C2UZHZec+RZVQzT/KPSEC8Mfq1
	rmwxmSzvSZy6NonYNdHG0/ht54ADe09FqOYo6fcBvYY9n0EHjHdYxeJBWtOY9DXTqrOVaOwihyn
	aP0TL5R3PUGpInW9o3XaBRcjuHU88TKJFWM1dcq8LBts4CHOA4KbRg==
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr120985325e9.3.1796916589417;
        Thu, 10 Dec 2026 07:29:49 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:48 -0800 (PST)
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
Subject: [PATCH v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 15:29:25 +0000
Message-ID: <20261210152926.355111-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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
index 40fd54af871f..651c11de1447 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -38,7 +38,7 @@ properties:
 
   interrupts:
     minItems: 1
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -65,7 +65,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -135,8 +135,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
         input-debounce:
           minItems: 2
 
-- 
2.53.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927213;
	b=OJGjF7ntehLuJJ5WJtYtPPdY+L5zqzuKB5fczB2Q9vwmhuVYItj4Y4fY0FkT/rMDluGN
	 YZEyzPpYJncxX06U9gml0JkHRMpg02091wwzZaHUkk0BUin6hLNYcMGKWSEIDEKyeGaPG
	 2wDgOfsKuhNxsv1XA6Z45J71iI6DHmKz+XFFL55fP+r6Bd3bfyFVC7A+Ae5xETIFuwIVk
	 Wzleje7/T/yNtR8G+B5wBO68tVsMGtT+bOCGXwNX+ESsYsTjq5rmIUUgwQBfAj3G8I3PU
	 UeVOhiejheqpSJI6gWrs22hwlyK5v+u8OD8mojwFFlzcVjb6xVHgfsNSpbx3NoX6/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
	b=ii7a1XqC3zpwGiOW9Z/NoY+atfr1eisaHL+5sMD40o99j8UXuSWsGGncqQyRetRU/n4i
	 pd+BB7yd7pNOse2DDxVr0xWK49QQiDVmn/3e+qcM2QdoshAewStIs62oJMA6nOdSIFthA
	 O8dHN4Mjv2E8oN43N5RUXG31Sqrox2M8KVAemRpA8NS9F9yawav30bQP4+eauqztTcpWu
	 +HDTf6Csd2ALoj9BbhE3HLA7mJQgXKVo5X7+57jBNql7pPPJaxfOxRyPvJA2p1iQr/w9R
	 gn5glvoeiAOpKhJMdLQoNbMDueyWBiLqTw9bg0kS8JnCZgxyDBJVGWi3+CH66Y2aKmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUVk2GFE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E94606A327
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E94606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUVk2GFE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso915373f8f.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927212; x=1797532012; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=AUVk2GFEqsj6XNwuHMSjLMFTYS/F8YG06rpfh8Tu0je9Atb4e41KniZs9fSGZDWqhw
         mgiLihdu6lDIm6vzfOzbNOXA3Rs1wrobPDd0HqtDNTal8wa4Uke98w9q0is5au7LePPA
         AIk2t6RwmaoRVoB/YIHnIZumsA4n+SCVrhD7X2R/KiDxcwvNmGy3Lgz/JVAcu1s232oN
         IbqUAVyYS8tVA2NBpoFUVIEGxVR0q7tG4Jh3lLm9V+SDuM1W0u0nVs5HrzwfB4fBg7Be
         1QGG6cgDWtlQeqSUqtc5049sbnX3QnLCl0lH5oWlRRzeN7Qj6SIo3A3tn1EHn6Jg3f2O
         gM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927212; x=1797532012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=DdrGWNo4G9DMfhW1KpmIezNzEmovFvBCHL3vc0s57UJYa0nxENMsLV0AUNEUxuspDi
         8MwaE6yQNQ+9PbnoUohNVVYsA75xiA5YkbmQb1sjb2riTQvd+/Bxh8OGgWnNSaBfriBs
         l8nN8R9/6c9/lJYLiea1Mtp5/juW5zL5RkyXisCXICGYMiqwfsCf4h2dYhG3GSMZo6+l
         ojfsPSzAaGkR9PoCSJZ5Cux4ExTLN+JG+ppv9frXCn5Fr0mVlMRf5P1yakJRxjktp6nM
         sGV193BSYYLSkrQ6EofQQnmVXSF0LBhxnlvq1HlPWWVJpp7qz3RlFmib2HPO2HFPP5JR
         qdng==
X-Forwarded-Encrypted: i=1; AL+hErFTlPcOLS01GKZCe3oQP1ytBWV3UDWmMcCG+puPHc6dLXIt1SAoqaFrLivJFIlbXnitX3q38aMWgNSolg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHgwdixTg++5rNYXpU1HxfmkS/lDCSq1hOpUTqccpOqtfM6s6QB
	hKNqqCFkR/U7sxzQrJF8l0jpzgWMqNhQnjwoiVN536vKjnhsm0atSvaA
X-Gm-Gg: AZFdTZcSlCVKjMalsaQ5PfZCtAyLsTG7pmtfLH2zxXAe9xpwgysqkxPOPIHNYtqCUjA
	/62s2ipIOB8BdN3/4kKvv8WtH21F5vdSECpKnXHFY6+mcjnUuS6q/uHb3MLNgKsxKfB8MvvOYGA
	XWDWUS4A8UF4fwI7HzYJr0zHQD8kndnJm3vO6HCOB26gvvom341cNzfhyy7gcJLEjYlrsIPjip9
	/zH2eN/2lPcScvfHcAgrf3xnu9LDr5q6cGKqk4CqvUt9EfTnE0a8Ni2azNymSIavNR8M+kfVjUG
	xC1C10wEZLgT8pC7kV5wrMuWPbBGDpvmKjCjYGQJTTwbzB0asgeXCuLzngAFrC2hqABdkkGVOfQ
	5+EVTbkOPdFx0FaZTv2XVT3Xf8e23ZOJiSLLgs+WXXzyKdL2z6ci7KGULauXKhhZxqeSmAlmf+T
	ea5L0fVP6Txoh7uDFWRkdQ9HtZZiZkbOfke71GEeuTlkEMaxj4zxY68lrlh9jSjhoToTGqG8E/B
	Rd70T/jI2ZzyqOgPN7r5naAeSuAhCd8v4ycCJ4KOQusM37RPnjq8QgqVAEbw7zrKpRTlRw/t87+
	umoQFLBGtU0n8Dt/LKjXIia2nJ3WvnNnCs9r9sN6cd0F7dz8ttstz5Q=
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e1b7328de2mr5262090f8f.1.1796927210310;
        Thu, 10 Dec 2026 10:26:50 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:48 -0800 (PST)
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
Subject: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 18:26:18 +0000
Message-ID: <20261210182619.377618-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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
2.53.1


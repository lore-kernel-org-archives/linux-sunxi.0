Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813975;
	b=HicbE2PaT5Q11AA8d4WNfqwhK4lQDO46AU9QgPb0GIYBJA5nO5xI1dPv7QJZFxUpOfP/
	 xhu5hcyXPUrjF4SiL9w//+1TyYbrWps1iMh8ir/wf9KEnUZmEZdT5q0agj+GFp+z13j7K
	 LR9wzIuSjnOWZFEB6v3PGKgNa2B/ztoh6mOpcZCGPzby2xMzDjNip3jsMwn2agPhk7z5O
	 UcCjJEeeqYHIm21y0DE/lkCdfpANSX1ehBpDDR7K8U0CZFy2HXT4Shb6yg0iz283XHhQo
	 xXswjYQyfzpX8Kpf+N0sWRvV9VR6DA6R6o6eXtCYCjrbY3rSt2vNTRTvI74GGn8zE1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
	b=GzUUrFPHLcsCeAH6c8Jok6vHQcApCe5s5CPZNvDAJPb5jqmFLT9OgubrFyjATB+fl4x3
	 8pwAmU1L8zop/Li1Zd5KQVwNOPNXf9ymVpKnR25cafwfTWe+lWdG1hnwI+Y1wm3Rf7Lg7
	 aTfK7i4lfK8NSuPoGsk0X521z5MebOeHIauvHEUs+dA3RBad9F8P28F6pJAt478v7p//1
	 a8uMscrSjd09mGVHvafgv0StjyIYPj+mzNx1aVFZrSrhCtpcnPS2HX5XqjC8Uj0uej5Kw
	 vTdwf+SG7BM/FXkKHIsf64DqZsL2QAWPyxtT2NSAGZY5PugTkHQ/NZTqCErtKh88m3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvWDP47D;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD616606A333
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD616606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvWDP47D
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1712810b3a.2
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 16:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813974; x=1798418774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=CvWDP47DWtbYRE7J5T8ykb+oj20YmLCs7QKiB2/mp8+owj9lC6Y4/bcTJVApRCUiWy
         IH8V035Y66UO9Qn5LNwUo4PkP85g3nOt3XOdtQfLUtHKIwDiJBu31DON/wQaQaLS6mZo
         VEy1kYw65HdCZ5igJ2zM1pUkijmj+XFfiknrjgC5UIrPB0v3z4bppiyaO2ZTw8btlMAE
         /HGf+gvst18gCGFmtQSvl8UIfOHf/vBMJ8qEAnyPAMc2WYLRUah8pC3LP68gO+P2Uvrq
         We9D2NvK3QD8SVrj5jKwCjWx9zd8avzz2rJRWfeMxTHuZorjciZUQ/Mp5VXTJjOoSDRN
         EubQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813974; x=1798418774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=GEIzegQMcSklksNqB3TIluJcNHOgcZbzdhEsr5jhNoRIJyeXf6j4//aMi6OjVulxqR
         KJISmzD5U+dRVeO2uKqh8ixBN3WtVVtqdXoTCwrDPBVpMm/ubyzlfqulirDgvRzSf1pA
         tKgO7Saz72s3emQ9qjXosTZ0f/IV94nkfUwWKysbf5ZAa2b2AQQ5RbyUd1Ch4CVf6v2g
         i2+nUv+PGx1tzh89qVxQjVQeDwEzn0fK1KP81yINfFDyrv/cF5YAj7h97qpfog6hJ7V8
         1GvQjHwgn3iveOrtDQb/9hsUeXaFeiJzxf9TLBJ4jYA4tgHjMbEIqk/Fk/rpYShT5O2p
         WPeQ==
X-Forwarded-Encrypted: i=1; AL+hErHfpWg0UzmYH16Gtp5ij08YFo1edmC5GlyTFawu7V11cP/lJvqSIqmNLztPtOCOAlIA2nlXvGhQ5Z6BSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHh9lgx2eKfIpvpNHuF32czRAV2mU1IkSVCBb0tfVh1Zj3WkgUt
	3SrKKF1RrRhVHidzSD0iyBI4ryvg6hHQNSuVPP1Lan6JoSbwqc0eX2m3
X-Gm-Gg: AZFdTZeF/qMqeViA7GH3nXJGiJTON19cF3tsvBHHN9eSmrzPgiNwrw1xsMqPftGSpnT
	O++jO0pAAybqX8OiEUlH/DkbA0U402/e88t1cfP36Rs4L3gLNBrtVTdoE4srm4CLJ4B4v+0N+d6
	MoZtiGZf0LzHWK/559ruz+kLX9n5sS5vvnzySYIeUeevCGLlwX/Pu6jA218QUIgDh8YJ7W+2qRc
	EcpXdkejae07Z8J7CGtZ2kfUqDj4M6A3RXImIYcKr5ABrwRS0XvByYrM7vSG99TChpFj4d8qyTU
	FeNI6kN8o6ZIjZp6yS0tWnzsms4hX4ee83QIhHmKTgdqwelyhT8hmrOIdFciDiV7PZ3WxzuQR5z
	fgtzbbzLc9wjC2Lphez37XUyvgKbU5naUqeCWaJe38AuSZpHAM7mw4gZJvym2r4CrI0M29xpJKI
	cXNuaJauL7jmELmavJ0WxkRrISWaPzhOUHemRUJ49T0/GeN6p3BXyOjwbdS4zLU/YmZfd1Fs2Rj
	bScEMAPDzw52aJERs4GjgsiMKUPeF9ezYzgqHKeSujCvo3B+uWrZuMfrk32r00CgB4SNva6eGwM
	Y3bt/DEo4ggXpVya9SULWW1NT3e+/JWhH31YwNpYHUiotfCAdCw22hmcZX6R9sje
X-Received: by 2002:a05:6a00:138b:b0:8e1:4e60:edb3 with SMTP id d2e1a72fcca58-8f2460f875cmr3729013b3a.47.1797813974082;
        Sun, 20 Dec 2026 16:46:14 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:13 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: arm: sunxi: Add WalnutPi 2B board
Date: Mon, 21 Dec 2026 08:45:32 +0800
Message-ID: <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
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

Document the compatible for the WalnutPi 2B board, which is based on
the Allwinner T527 SoC.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac..31bf943596 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -958,6 +958,11 @@ properties:
           - const: utoo,p66
           - const: allwinner,sun5i-a13
 
+      - description: WalnutPi 2B
+        items:
+          - const: walnutpi,walnutpi-2b
+          - const: allwinner,sun55i-t527
+
       - description: Wexler TAB7200
         items:
           - const: wexler,tab7200
-- 
2.56.1


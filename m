Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016613;
	b=CZdVflKS4wcMqxtq9Zz3Amvks3vNC2Leo8XeG5j2uqrx0x39vE5xyq+1lVlm/9zcqCVP
	 9IxKtetPF5aiDdGNgp6gU9rEMCyKg11e3UrvDGAsr5X2De5tib9eYEZLiazKNSZlyej+R
	 d1e9ZFDGpShjGnKFmITVmSzeoGwbPV9OPha/flEGTEglwsWQNvVnifcII9z8jEqaj85Da
	 kmnIGypllbFMFtCkgSkqK6AygGrX2gP778ujy+ZvQyKwvrPmXybtcpLA5PdYAra3g8mpV
	 02eEKovp0KRx/oc7tCp1usVFyavkOiqOk8mYVcYgJuqa3p5pkV3qozbH1IcX10RKzaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016613;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncDzTHpCPV4lwKcdX/E+CqJ1ByUzIH55tg22LmuRbMI=;
	b=wpiGe5xTGKJ+FYGibYm6+wUiXbTPDZjGhZ69lyvachxIfGUrDoqTP1NymaeLb/LlHCWn
	 AMgA/r880Zo8N1np+4ydEIBGdhyPzvas8qjx0D2RTehCZtGACi5adYUqVfw/umgE+ce/V
	 xFwTprepCQvt5rgjvcd7PAIGmeGQBiry+Zz54hc1MYm7VkeuRdkr7mSSvNXmmb98ZDY/C
	 E/HFv9aj11AnRiaZ9eGTuOjbW4iP8ALkOI9Pcwcovgxr8K1JJ7SOf8zK4DT37mGb5kyip
	 h5x/v7YhhLdbR4V1yTJVarJnIXM97jWeAeB//fOHJlWExYrlfcuXn/f3+Y13+s8C3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1Xwwvy7f;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCE8606A329
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 05:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDCE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=1Xwwvy7f
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 37E0745857;
	Mon, 30 Nov 2026 16:30:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ncDzTHpCPV4lwKcdX/E+CqJ1ByUzIH55tg22LmuRbMI=;
	b=1Xwwvy7fRKyKDQKccZ6qfNVp+tfR/oWdmay5H31oT4ZEqW0B3jZOQ3ESBGFj68dxDEnMF6
	9brYvszum9QVUfEi3lzi04cfHMBm2Hp3bvbLDhFe0/YPwTun6bI9to6eIeiAXW260YW1Eg
	S1SUvy+x84zg15QMvRltUOADb+36Rn8mjQIKzOJWCHxtsj2T9WdIS6e0L1OyueDnOjdkVm
	jGDdgmph+xBrVOUL2UEhLLwEMrj3atuwJwYhMSAcDy/XZmvOL7XVtfGTmEtxIuWXtkXk9P
	NEmELrXGG08WV8+7GPcLpSraCAjuvRsBUnvsYyClRd6F+jjnQqoyKYq1ubN04Q==
X-GPT-Reason: legitimate_personal; the content is a technical Linux
	kernel patch submission (dt-bindings) which aligns perfectly with
	the personal mailbox (alastair@d-silva.org); the sender domain
	(d-silva.org) matches the recipient mailbox, indicating a
	personal/professional correspondence; the message contains no marketing,
	urgency, or phishing indicators, and the "Signed-off-by" field is
	standard for software development workflows.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
Date: Mon, 30 Nov 2026 16:29:55 +1100
Message-ID: <20261130052956.216825-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052956.216825-1-alastair@d-silva.org>
References: <20261130052956.216825-1-alastair@d-silva.org>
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

Document the Xunlong OrangePi 4 Pro board compatible.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7a7f96f21f57..2fdf614e639a 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -1043,6 +1043,11 @@ properties:
           - const: xunlong,orangepi-4a
           - const: allwinner,sun55i-t527
 
+      - description: Xunlong OrangePi 4 Pro
+        items:
+          - const: xunlong,orangepi-4-pro
+          - const: allwinner,sun60i-a733
+
       - description: Xunlong OrangePi Lite
         items:
           - const: xunlong,orangepi-lite
-- 
2.53.0


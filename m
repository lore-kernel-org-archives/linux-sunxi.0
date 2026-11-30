Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004496;
	b=3inZdNxi52bD2figCjuubT0eFjDs55BNYrjPwadEpXepZ91m1ZmBm3BzO7RH5iRiqxeY
	 7cv+ubl6PITiy18jcwEO4np/JU+G0pBgd5Ay591Ux6Zzy+ybyZbTart03p8yGx/bje+hO
	 9qkNp6/S9xeNqbVuWUO1C7IWdLJx6+6o6KCSG/4JHEpMUFqjA142X0wfgSECdMnohQ1w/
	 gLiz7XZXENaSMUX6Zgma4Mf9JbP3zESNuhSu68hUOTF3t+hKVR9fLUq7CvVn05nBX18ey
	 CVc/qdAweD4ZiRhTpog25oqPzvrOcilR+BGdsgjejfRuDaqxYUz2R4Rm35SKG7WLtUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004496;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VOPoKxD96LyFAP/PJGvSLcDZKFT16yCCOVJ1dTFxaA8=;
	b=Xv0VdFHfJtvk0ROAHtc2b+ojwRXms7HMVCbtB+FuCQWnQv8RFmGXA2ys/NjgWRp3xYF6
	 5QDeGNGMBydnIg3VI9tVeI2ZLfOzq1o7nZzzuVcQWmOLBKhoFs3Fg+ielVUHCSCuHBHhF
	 mVfc+CAeheKm+aaFJSZwJ9ic6yF9ZIGU7TnviwdW/igCZaOo+NDYKDO1sJQRJoOsNHNv/
	 94KbCUkZ3//Bdwp4HcXzGU0nSvwuyNCFZ+7B12//Foh1iJdPOZRaJTob5Oyr5wSoIEGir
	 W1OLwabk6rTj73beQseKVSkQzxgnIdMWx/Bl3Y7SGbnpWLvYR5nU3XXz0oZfesFv8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=DaqGCgw5;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAB9606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAB9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=DaqGCgw5
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 946FB42A36;
	Mon, 30 Nov 2026 13:08:07 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VOPoKxD96LyFAP/PJGvSLcDZKFT16yCCOVJ1dTFxaA8=;
	b=DaqGCgw5OOjnAlBgZUtqeY5feB1BOf0gerYBMKfw6kP/g91QjUtVXFjjVOXLDDlHRngWvs
	AcQub1/e2E8hENtp+YwP6C99aw5FEjp/yRAdtg3YXXjyvysdyCxemwqNhu1ZjXLZQw4PsY
	EiXftQv/7OAp/9pjRwtYXoqNWsFU5sIPpgipnV2WZD5bacuhxoK5K2VdavHcNF/NPpoJ8n
	/XevHQyyvGLbZ1oiTc97ZKywPLP7Z16XnoOMUU5fxGv++PR9LwXEleWYH1O9QJJR3IwH45
	izcjzlxndJHdDYDD8w1tNI8HiTquR8WFEfo5BGJt2sYmDd9ah8tvRpvhboK84Q==
X-GPT-Reason: This is a legitimate personal/technical communication.
	The content is a technical RFC patch for a kernel/firmware change
	(dt-bindings) which perfectly aligns with the sender's identity
	(alastair@d-silva.org) and the recipient's mailbox (alastair@d-silva.org).
	There are no phishing indicators, no suspicious links, no urgency/scare
	tactics, and the From domain matches the internal structure of
	the message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 01/13] dt-bindings: sram: sunxi: Add A733 system-control compatible
Date: Mon, 30 Nov 2026 13:07:46 +1100
Message-ID: <20261130020758.3593663-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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

Add the allwinner,sun60i-a733-system-control compatible string for the
Allwinner A733 system control block.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../bindings/sram/allwinner,sun4i-a10-system-control.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml b/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
index 6e6ab2168a2a..4d3445a87f14 100644
--- a/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
+++ b/Documentation/devicetree/bindings/sram/allwinner,sun4i-a10-system-control.yaml
@@ -37,6 +37,7 @@ properties:
           - allwinner,sun50i-a64-system-control
           - allwinner,sun50i-h5-system-control
           - allwinner,sun50i-h616-system-control
+          - allwinner,sun60i-a733-system-control
       - items:
           - enum:
               - allwinner,suniv-f1c100s-system-control
-- 
2.53.0


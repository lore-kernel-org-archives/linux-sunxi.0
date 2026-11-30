Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001399;
	b=iu1RkfljAd2ar1DKzupX/2RmDzp54sxFPsQjyuBtKHBMtz36YWBKVNC4KLojjhAHvMeH
	 SkL9TIKrGYiGDcbGzk+r1SffC9jqdrM8T7OpOMH6pd/26SKHdF6hKAYv39EaBzI2CoPJv
	 YCEiAx9/Zkk0zQ8ctodzQkhcjXsqcL5AmYJ/nv/V4MdKTmVompBQa4OyQajki3Xu7WYBP
	 ByGqhe0KLf/Pgp9zzucya3zhvdZ7JHy4a5No0RMyiQNgesm5a/ZjliDkr/9LdZ2sEZ2G/
	 Cyp+5wq5lUOYVHy+tF2l6JHI1d2GkdVjTWxOI8hYcI7WlDpxO+7mW/8jt2PUvDZJCDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001399;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TeJd+vwhmTLCgDsuofMV5WXACzIkKKBVhaJxf8JRaIo=;
	b=Pjm4H731gc4MALAj7jK4NNEQhj9iiofj+r+r3bEG4SrCi8/iOSkZSdK9Xc5FcBSwVsY5
	 d1k7wMWHELFujS0q/rXNzi1dplxXABBVFUqBmcbUYAca0wHTb2JV8Av3G7M+jw/YmArfH
	 oVyq4mzFPm+MFuld5i1Ps+0NtLi+MT2K/GqD7BEEOCkxpF50l99UZjcX68elMdo6wxVlK
	 LCo2Wme99Rz9AS3BLZw+1pYTk+btg/Pb97WOjMQPSZfwc1vead9A1dNPIdxgIJpwafH9s
	 +DdnKSoW/xkSduc2D5Aotv/YjSJLxN8rSca7gEBUAd94JhtEOz6hHWipvtmgfQfKTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k3Ex8FO+;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E15606A329
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 01:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E15606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k3Ex8FO+
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E990742A36;
	Mon, 30 Nov 2026 12:16:30 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TeJd+vwhmTLCgDsuofMV5WXACzIkKKBVhaJxf8JRaIo=;
	b=k3Ex8FO+tEl5wcOexn3czMcG0lwS8NN37gIsSwQvTHMDiGtL4qkubNjUEd40dr/7ASB7eg
	QRadbUW5BJIgCpWe0BERZqUQ3znsX+GTS69N9MQ9/bhcuJJEXWxyafRui2HdIi8AChunGr
	tBVpTxP0fUNiUDV+KUk+MtklZ8rk9bdkKl6MgtmaYL1nOzEnK8bHs2+E3pxxEc4fYZr+xW
	+CvRg+l6prrqARhDW9Rvrz+4dwG4Y5NP8m4/mtXMujfc6ba10lM0jZ2Euog0bOPsWXHsw9
	oIsQ4wq9bwdc2ZkpUiIFMi1Xesdwio9f5WBjE0TylwYjY1Zyk49ddlNbUvue1w==
X-GPT-Reason: legitimate; the message is a technical patch submission
	for a Linux kernel driver (dt-bindings) which is consistent with
	the personal/professional identity of the sender (alastair@d-silva.org)
	and the recipient (alastair@d-silva.org); the content contains
	specific technical details regarding "Allwinner A733" and "USB 2.0 PHY" with
	no marketing, urgency, or phishing indicators; the sender domain
	matches the recipient domain, and there are no external links or
	suspicious requests.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon, 30 Nov 2026 12:16:15 +1100
Message-ID: <20261130011623.3475209-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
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

Add the Allwinner A733 (sun60i-a733) USB 2.0 PHY compatible string.

The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
to the two PHY reference clocks.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..4892c1766182 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - allwinner,sun20i-d1-usb-phy
           - allwinner,sun50i-a64-usb-phy
+          - allwinner,sun60i-a733-usb-phy
       - items:
           - enum:
               - allwinner,sun50i-a100-usb-phy
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG/PHY register bus clock
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.53.0


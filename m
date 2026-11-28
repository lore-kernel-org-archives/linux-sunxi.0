Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908778;
	b=dAlHWEaTmvd7UZpYoKuXh1hfDxGdMqvUlXPb71UiALWZQEKtaLMHf74plsb5dZIxxro7
	 zogZFDWq7yGsp71SNnUtXnmqoH/s+TyTD6LxA2bqdxzNvavizJpmo4r1C7gT1/vOeOqdn
	 RIHCRzOJGpG6/c0Y11aY5gP2wWROisXIKHT1PUrtTv9H1iCSMWoC0tAIVh36iGUbE2NKE
	 ESlHYxP7rNkp101yaUEzcRzmUnBYfDlsLackNWUocYAXnwKKsg0c+ToPA+Simoa79OXXZ
	 1MQI87um0JzzpNeP26uoPijsrorWF8MQAPNnIaGrcoiYyozRGSvqR2zFdXae0ulbBhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T1xIv2JvJHSjn/Wbp7SoMdiDchH3CFzXJcVJyxGrYIM=;
	b=elYRZbGwfgVoxNpFDyJjhS7xJ04CceL1IjORKkXsxMy59aPCV/hPzx//z4fn5Em59NQO
	 cB/hR+UUuXG4RVKt3SmWEOdM7NUkZANBQ2oNJWVVWskyPCtzbL0yJrihPI+hd1vU0QHf8
	 dlID/J2K0w+KSb86OUjB0aDIVIYfMNf4vEYWk+ywo805l6VfXXs41q0spgWYkthncqFBv
	 McioJxPN2ctz9irfRLD3nyXrz/sVleAJnjvgCK5bdOLqHLMp2a8x0puXDZ9UzckyNcnlL
	 nXh8fKn+1YMmSOL44Ezfr+W88fNwoIInudXmEM761+Q3xrwlbGn5L44lRbbIUQWyk5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tng1Fv+W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C77606A332;
	Sat, 28 Nov 2026 23:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tng1Fv+W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795908778;
	b=xFpnAbbV4HeG3Rl6NA9OZw4lte2iPE5pr2GOyIizPM8sNn/XepefXNmsvJlGfgvYq//w
	 8+kqUjNkDgXcPyABynYfbORaRnmG+qXC0EqElS8W9lwOixB37mTcPMAITMdRXxClauRXN
	 P0ymdT7NBjXAwxnViBnAVKBc23rYLBb8Ooj3j2jvY4iBZ+Xnh+Ry0OX8WM6Jp5lgVizIB
	 g9pbWkCdIswqb8F8GnMMlq14bnxkAtqUbQQSk3mZeoj7ZYB0VUBKyQDi/UwY0Hb1nKDqn
	 DmV7PJQKfuPojUUn7xhYy8gpllmOlbGrWOIR0C2pDzZcMZTzXqRDJgqluqo1Hy2ALQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795908778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T1xIv2JvJHSjn/Wbp7SoMdiDchH3CFzXJcVJyxGrYIM=;
	b=0Bj4iLXF1nKwSKF2u6yQ0vBGqZcekwrMMunZS/5lUoJMD/p0ZaS5FtQaKrYwIrp+2UkR
	 07ucZqk1Ifp/hkf/dp9ky/1OmyvOh8ykQfHanlG8SN4EJfeW6MD8ccfS7DNv9uxsZbjG5
	 HAWgJmkm4sZ1u96bfw5cJmM5Z5t1GoyZWZ5TOc/gdYk2Ri4Jn7DM+qAqdhLbVernOEnTg
	 wjHSq/SZMxYD2Og/0plErdpq/cU1irz0nj82SVJPM+TZGh9tRi/qgaUGbVtTGSfMyTvKN
	 NLuRMS88ogI/6axydI9W/JW7xIAoOs95ScRTGV930frkpUqmDjUXBeg0QMiC9deqgKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE2481F00899;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908778;
	bh=T1xIv2JvJHSjn/Wbp7SoMdiDchH3CFzXJcVJyxGrYIM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Tng1Fv+WGP6JkrUByDAynMLBBDsVB7I9geeUV46ZVfZoAJDGgA/pGal1hs/Yqtb5u
	 NOqj21ktSaYwwgBb36npDF+zFRZKoo8lGfqpQ7vDtVhKF5LvhTgTf7BuR8NgEPu7tx
	 l8vxS30UFpfDVKHX2uwAZmQGpQrQ8Xu876rQyFfu0pjZwSUSPvuDmjU2dY+NxLVLnf
	 HwQIKClHbes7uXE1cH7NOHj1YEOrTXncutpbWm8D8J/z4a/5SpyzIYkXSgpui70/I8
	 vJ3/tI3Vl8N0mGnKB9lV8KnwHfasxI9WSHhAkzVce0RVrCXG9zuAAA5y995iWfMKCy
	 KmcsZs70PRKmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B2794E2B8;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:32:56 -0600
Subject: [PATCH v2 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-k5c-dt-v1-v2-2-eac2647049cd@gmail.com>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
In-Reply-To: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795908775; l=1206;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=URv5cj4OXEjTgq7mQVOobiIz+ANbpqloXfreM/pbqHs=;
 b=64MjMjUO7oZ+EvwtdmkupIUDipCdal91Ier8pWg11eIy+82cKChwRGbXwUUlPMmrKWtLdA4ZN
 SOuiSy+BFB9AwQIkjTaaCIrjXKEVwdhB2lMaXCL9n0NpsqRdOP8tw8W
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

KickPi K5C is a Single Board Computer with Allwinner A133 SoC.
Add its compatible.

Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127
- moved AI note from commit message below "---" line

Anthropic's Claude Code (Opus 5.5) added the 5 YAML lines in v1.
For v2 it rebased the patch onto next-20261127 and ran checkpatch,
dt_binding_check and dtbs_check.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7da84e2de748..b21205f327ff 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -405,6 +405,11 @@ properties:
           - const: jesurun,q5
           - const: allwinner,sun4i-a10
 
+      - description: KickPi K5C
+        items:
+          - const: kickpi,k5c
+          - const: allwinner,sun50i-a133
+
       - description: Lamobo R1
         items:
           - const: lamobo,lamobo-r1

-- 
2.34.1



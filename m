Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908777;
	b=fkXqw6HL5fRUSAx/tNmovzHs3kqi91Zc3dxDAJ7179UxzrerMRxwlLZN+Awv2q/o6mk4
	 l+NBy1Ax0qqiAT2Xyfaz1q4e523Fu5MzREY7K3lKKz4qDkJ8oIOm6eajTqc1Fen1pSgz+
	 8W2l1k4YJ8cc9UDKDxQ52CrjiLoDNWV69Vqv2TXCenSAhGPBF8GAFSRhPmsQy1lesC8Nm
	 e50Rj6E9FSLzx8pYux23OdNHE8cevU42ol/l+9jIw8RbNDpmKlA2THxsR8YlqNrlyCqKB
	 Htu7ZPju9aNGfBc5Ya6o+EUuU73LGyoeEWyqrkSqNvOKI85IIaSY5vE9oD547LR5Ibg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908777;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zDhyJjcKPLTtb+taByALbKAiSZsC7um6gJqL2LcFhg4=;
	b=Rfd/pl66mzSdYaNAw6N8uy3fUDgusycSKVXLZZ7zVz3Cf1LnyGv1GbPwAHZuj5WIf71U
	 fae+0pN5V+OfSXpYqZxhsmA5r1xU8h6PhUQuBZQb/3YIez667e35hmiGdn/2LTGD1F7BU
	 TxzcfzWo44X1ki7b3at50MhRl20nTiCjJPNt76LqxyFufC29SvLtwYXvhaXmPEVaAfxvu
	 hX125rivLq7XOQe0offSH8FmkXa1oRityDNFTBoFZ2LgOc5HOjO4wtlc4mQ5w/whE40wG
	 bp1nr+XAwDnWFSSCouSw91TgVULK78cCglgkOhmsIxrjonOTku08r23Xy9vTQcj9KcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fLXJMq/D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B75606A31C;
	Sat, 28 Nov 2026 23:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLXJMq/D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795908777;
	b=L0tITPvYkAz7n5WemhsBJyKa4YNO85ZkA2LOi7Qqan+TRbkfNTALIe43bl3n5eZIJuGW
	 nO1fUDY4OXLsn18atFHU+YPi4B2aqddHi03geS7VlCGkcLcz2+q579jFHrCnMnP006ZuU
	 tJV4VKen/+/4ycet680xWmZOL6DOyH0k0TpU3jrGK/ggyfVUuvkiRXGWHo9JighS9ovoW
	 t6tQOmrxB4qGnWscYD/nMKXW+RQubqWpSvrz6wXSo/TG57buXxzE4yO1N2kermSXSScMz
	 KW3csPSgeP8hTDAaIHel8DA2/SZl+J8PsYRdVIeSplUSi1I2csDuWjZXaNGuOH25jig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795908777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zDhyJjcKPLTtb+taByALbKAiSZsC7um6gJqL2LcFhg4=;
	b=DQ8AcCasNdB5UniWaJnlco5PZKOM9e+mZr3DkF0PgELxS6fsHt2TcePz2CFoLWUsjDKs
	 wEw9Z+GCq9ug/K9mCA4D35T7NuktSwk3fuRqFv0tP3yw+TP205dVhnbd3bAn9hRCec+Kx
	 eTUEnAL6tGVlp/YnZCH01vLhS5Xl0ym8zL7fHzAcw6G8lVCaA3H/7Ltg4ezsa+YEG+Bol
	 s131TjjS7d0lPt5VPij/cyq/N6ywr+0NOOYAq56QgUh4PYscS9J443CE1AMODoR1RolKC
	 ekp0tmBEgy2OxXVyBh03Z3lRPBlEt9IkTw56vB8hTwrNYw+JmGGQrM8N7JeV32p7YKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B128B1F000C1;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908777;
	bh=zDhyJjcKPLTtb+taByALbKAiSZsC7um6gJqL2LcFhg4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fLXJMq/D/DT1T7EbY+uhN3i904HL11xxsucfNpCYSOBDmyp6jlmAdXlOp0Z1c0g94
	 rIzJvqppp+QwD6GqmiReu8ZycPHMmPpf/JD+Y+c0z9s6XmDRjqw3ayfdUa19geFqMp
	 w5hgsx1vSJWO7Xlgu1J08v5wRKNNOyirsAz0yrdoyyvFjYL3GOKGZYHsDuP4dEqIVW
	 aJtAl8HD5uIttot5QAAtXCFVgGA9fJGSrGEMiO+7XdoPgnHXtrYU4iPccN/KLQMKOv
	 qPESWuzuJb/2r3dIVH80JbUxkAwBAdkQ29BTh6Xks4cOzS/b7NJMdWJCONmoBRglHE
	 o+7wMFg2n4HCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38F3A4E2B0;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:32:55 -0600
Subject: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add KickPi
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
Message-Id: <20261128-k5c-dt-v1-v2-1-eac2647049cd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795908775; l=1315;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=qtduEcF5xcdlysL8TIQkwsicdt+h8xLmoRokkC9Xer4=;
 b=LffeeveS9vTabFdLmJdqcsBpMxfVMUdHe1lXkrO2a/7VtnvjmZj11fypBZaYytA3W/RftBnFg
 su7FtyrvIELDIJ9db2EbxmhHK+eE9xNIF2F/jLmei1ZRagL3xMxWvkC
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

KickPi K5C with Allwinner A133 SoC is made by
Shenzhen Kickpi Digital Technology Co., Ltd.
Add a vendor prefix for them.

Link: https://www.kickpi.com/
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127
- moved AI note from commit message below "---" line
- the trademark sentence dropped
- the subject shortened

Anthropic's Claude Code (Opus 5.5) added the 2 YAML lines in v1.
For v2 it rebased the patch onto next-20261127 and ran checkpatch,
dt_binding_check and dtbs_check.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index d307d3f6294f..8dac6e3b7e85 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -927,6 +927,8 @@ patternProperties:
     description: Keymile GmbH
   "^khadas,.*":
     description: Khadas
+  "^kickpi,.*":
+    description: Shenzhen Kickpi Digital Technology Co., Ltd.
   "^kiebackpeter,.*":
     description: Kieback & Peter GmbH
   "^kieweg,.*":

-- 
2.34.1



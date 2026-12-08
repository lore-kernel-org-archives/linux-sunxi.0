Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696378;
	b=a3iIU+CyFlp+EJX7MvzotS+Os+6a+8hlbRjx9bW5DlTCZzRmD5TjYfaKD9i+8sRsaLL9
	 gezI0hHlfXwBKatLIvL8anV0RDDgogVpSxJYReQVTV31Fvipi8sHs6ZnaVgG/7DKcW/MB
	 9i3h0rAG5hqOlRevrKFZQO+Ni3JaNPDrA5pcdS1UixDMqhfiukHFkAkatUm57flgvKZHf
	 cU81THo2l50gRLQJ6NJ9i0cJF44Fp79de0+RRElU2faQBIfWI8DqN6Z4umt3XzbxYd4ZP
	 J7WsI+dITuGvPjsYqVmt0JH/Ge+I7bPm5ub2o2vsN78WG993id2eQW6e4uXefMwX4MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696378;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	b=soYRhCahKHHWNwYBisOJqS4j2NAUf9oymObQq7jS4Gnu2mTTez3QFORSrS+3+JPa0B16
	 W+HmbYwEm2tYnjtJoFZKy6SjmCnypuKpzMzyzw02HnLl7urBxGIhQ8KW7KGzp5nnz6auM
	 M6nAA5Hbj7p/Y8sVjU7RJzMxVGD8Jz0TttyZICumL+XImzIh+F5t/rvc55IXq2onkk4xj
	 4w1fzo3l1NHFRY8akIlT3uB8YlLkGlid+E5PHwum7DyCvvYNW06ifFRQexGuhgPj5HHb8
	 ymLAk80JldlMEFuXB56wPe5xdedrcr5q0plHM89dRq1jn6kTSZ7NRmW41CWsRFX0XJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtkJgZz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC85B606A336;
	Tue,  8 Dec 2026 02:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtkJgZz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796696378;
	b=bGdg0ZUh5+DVT/jD5rUYFfC41frYGb5Ey+E0y8IpvxJX4iR/mAl8+Pn50cRgi8HGPQ9n
	 8jGOniShQKhCX2sdSFJ6P7iwGOuIhrMn9cP9KeDHhZ7CdGj0WMUu+4mQoVuHuhnf/ZSFw
	 5qsG3mKOI8ygO8Sp1n8wHvcBoA5UrgM7QE4fAq5ZBEs9L6bLv38g3ltRHRAaEJA8cGZ9g
	 Nu/qpncQB9M4/yKI2Gf5QSlR7+eBKXJBe/ToPLFQq9Tu/2dFijqMycrIK6hoauOXgaCwR
	 a88/+3aJyBTzHT86HKDWOqcCSgCQio7Bu3aV15/H66os7qNu9HW5vc6ZRaplkUdclSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696378;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	b=pOs30ktwAXTUOtR6d0lw/DDqrR65bA4ALjdncfrbmTcn/rhRRzDmqYE1BtwehjSn4NAr
	 S090m7wuTfREqOSCJI2sw7C+Z/vNO6oa+Z3OaCRJAwKnWgiHhmmwVUMTGatB4JLZ7emMY
	 jIS2cPTeWaW1obwP/ly//jSw836DvBciJ4nvBB4sT3ci5n4//BpIbBAVQtQiX/9Y8/mdn
	 EgHDIFAtokqbTMDe9cfCUwcY3z3/SjE6CvoWUZ8LY6smaYLceVXlw7OC60mCryPgWwvOF
	 XFEWXD8M31rnTpSigKcJC7LsC7G3E+slg50dWjkC8wtPxj8pdx2TPV69lKtdtlmGNhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C27711F00A06;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696378;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kEtkJgZzoiAO4xdYsppzoN5i/0iHKl55QvWz2GZuBqrnGAXe9w4KmxmI2bKEd0WaV
	 f42b+NBppcoJvzXkvrLGgBQkxZgS2HAzpjaq3Njqr8zSL4yN53kllyATOAjFJA/iCQ
	 dWBWG2ZxHRDSDl4dmWFHI2NLnTLAxFuIJmR1arZg+3sWbBW3658gcYaFQktNiajgA+
	 fnpXIcF4+UkaMdtrMem1Vat1ZSH2Ug0TJcwwtYJYzIHbqaasDQkvPTYvYhplGhdUwB
	 s1rmFUv4MYRYlYKsynoeEldsuCPuC/FINSHQ7l95gB4piKZp4Ph5SEtKnvhD3Vm0kj
	 N3oVJ8Q3fOd3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C5BB510B7;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:19:37 -0600
Subject: [PATCH v3 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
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
Message-Id: <20261207-k5c-dt-v1-v3-2-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796696376; l=1256;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=8+i000xKkmdHuhoV6powKHt85MIZMKnSCljp1kPyoWg=;
 b=SFc9XmdxNyp8/j0QfMQ4teHP0mKNaoY0BQw9i5RNrsBQhmN5cXjdpVtPPZ1xkSo4x89O4pMwF
 rRFX5KDiX8TAhNcbIpxZv6Qonzsmhc0xwwEI+brhrrh9V/5+IazPHxB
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

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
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
index 28437c47ac01..01a21df69b6e 100644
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



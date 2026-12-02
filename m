Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223894;
	b=WcDH9cUx66/0s2vl6tfaibGcnA8pNbtSaCumCtW5eDjX9hg8IQGb4P7v7SYfewXwCcWk
	 pAXuW8fx+joGjtsxOdXPjEqbFdcCu/H3CkJcJrFW5k3rF3XapnviOKs2P/nOtiUBy5BiA
	 CDl1WZt/4bJaq572o19Sdx7EXWPhmiEpHdXPlDwfa9+JMtMq9gT6DmDMbeNc6NK3gbmHr
	 XTP2uvFYojBFfuzUNVhKpC12NyylO3ZBeg0QUUJrn9VNEzVSbnW07ikvu6VIt6PLWwRpC
	 SemjiS4hgivhhEGFzBolk+7TqE3Q6HvlugDJ62t2iMS6XLAUt5GQzq7opDsOzXN2VoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
	b=A6IaiG2Qat87GIk9BA0P7tTpy0QBjkVEQcVheU4TKizWu34Dx176tBuWB4MznO2z5T2K
	 4P0AiPdcVLXTJnRtzoGuys0R6TVOWZyyeawJbI9sN8yl3fcVeF7BUQErgOPqbJca0UNuj
	 q+A00qC0zJNC5yg/Bsm1cB//9+vwN3mJqoDNq+z3lFGJZauI+UTIGrNxEAs6B3ug496iQ
	 MMMPKcAmjNRGd245Pzivx8Pv3fdpr1OoVIdG4C9ZJelLAnOvvqNUKqpXeeV7ZvGgm/x4X
	 SB8qt2FUQe/dbDBio0sKptYMHWpJQCTAN330TQsSSSjC9XicYCjwHB3QH9A2sFWmYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=yegk1qt1;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B1F606A325
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 15:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=yegk1qt1
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04f61282dso63147295ad.1
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 07:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223894; x=1796828694; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=yegk1qt11FEZZCiEuTp9WpPfh129zHZdbUC3z+whz8APYT7gq3Xx4q5GYusfgD6YvL
         LBrOYSVpUS0kMknpFmV2dQv7Pty1/aa1fontOuwPEv5Ah+jouvIjxcarrZ0aFcdccpDl
         9YBlNlTRuncbf+9Zomm2mt6baQWkCBmqWi/VvQveJr1PhuqaW4mh+qnrVz3ys9UFP2I9
         LZzrV1vweerTIYNajdsnUAdHcJqcmT86VEH2FwFkAKw41KVyIEOyr8Z6u/25yKpGkCXn
         fM5chB9a2G+ZWQtniZKrsr5NFR08aaNxiuedfX8viUH4dWn2BLsyRat3jIUclfBkXY+T
         oq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223894; x=1796828694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=xpDNsaYvyWYanzfIYr83BPpbFV0LldTHfE7b7DCNN7MwRqRIN1qyspQJkDOAMdUtBK
         itVIHXTbIMBgKP45CArjNNF36NnQR9u37O/UMxzdNXZGeKpsKtskna9oy5TrNq4lzU7J
         yg7vAaQLOsmYclTR0qNUu4sRK2P2UVyuWcuUtm7WYmYYjmMRmbr/e+qJ2785PoeuCtrn
         c17Lg7pMElD2iDoHjJrpf7TtC6kWPsgEbOur/O5JkX1n76l3/TIf1xgvwvUxEAYo6ZRQ
         DE402JAsPAha1F+AD2oeBhzlNZ8L2+qkV0Q92730SOs6EVvi/ujhFCe3WyI7efGC/lSx
         JgRQ==
X-Forwarded-Encrypted: i=1; AL+hErGNIyJETSdskPnodqmF9d18m0ynHzFu5id2EDfGOFWsP/0R/zbGgypo5JCdKB/N+EPs8rXndrsOVf4cSg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9JmMM6Ue3hrEDNtvISQrG+QlLizHFCW/XftrE+ZAKNWmUAqsmC
	t5cl4xGZS/V1JGwpwoI+p5J4QINFkz5gQKKzsnDrUwupmSVAljND5VdVovMtOVxSERVm
X-Gm-Gg: AZFdTZehDIzRRHvriJbonQWh1sGLAH4PfoKIvF8MxFxOTc1ndhzXVUNWhJYKrk8uhQR
	LL0jmYXAVBEYwPeOxB47jZ9kLKdv6lVS9XzTFDt1Tx9GAgeEFMLllshZ/9pjvvsUstro2YlrBNb
	FK/N0evXbzrU0tyv98+XGv1uJ8h/CF2yOWaMc/2s42++CPuWopg28UcBnDAISwg9xXUUi8RDxbp
	G5aNqqivZv6/3XOlR4wGXJWQh+X0oed13ATPL6wMmozrhfnwoepHs6w1tBP+3HJFVTt4BBpvC+A
	0UWB6OHKtJN+bW1JxY9jq6APVcImRBgJWQ7zQv9w2feOa8kHdSW7ShLYAPEs3k8qf8U3hkpvSYs
	95eZ6V54sW8oIlYfCYPvPDZNt+exuZ8rQuRpTxyybr+7DAKwu/Tjr4as0DMFTfRhagXaa5aXjGE
	LnfibdlLHjODTIFeMmCUmoBwTtJ99ilYStrOPs9FYR1Z7TXFttvX0X8NQ9oArnlI9TzaubGAwjJ
	1nP54FCyXJvV7diIgZFQvkgSujpHdxc0rSSWXA7ZFiYkZWBI5J0Uaz8rGXoMlbr7D9h3gAeqq66
	iJQ6oNW31+mtfFFBoB2EPQoTyYDpUdhK5d+8DHc=
X-Received: by 2002:a17:903:4b07:b0:2ef:de9a:e59 with SMTP id d9443c01a7336-2f03f1a1767mr393098535ad.23.1796223893791;
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm145454695ad.31.2026.12.02.07.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Ban Tao <fengzheng923@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:46 +0700
Message-Id: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 DMIC uses the register interface supported by the H6 driver.
Add its compatible with the H6 fallback. The documented FIFO-status
reset value differs from D1, but the H6 driver does not access that
status register.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
index 763b87604..2dd107be7 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-dmic
+              - allwinner,sun60i-a733-dmic
           - const: allwinner,sun50i-h6-dmic
       - const: allwinner,sun50i-h6-dmic
 

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


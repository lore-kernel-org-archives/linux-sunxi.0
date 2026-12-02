Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223867;
	b=fsi46FYe+RyAHsblzdxwyUWj3YYnupUVnzRlqkLTT/dbhaXXxvzR5aN97cLlB/nHAQQZ
	 TvLpjUWapAiI8ZhWRrnADYY0ruM0CGtDm1hcw/Z8E5+peKXKBje6v7+j9c5vHYAmxCyIB
	 Eddns403IC+/6MqKeYklhdBDhxBclJevqblw6S5dFH2CoQgfOSUSkwguXwtRLPKtTIQn9
	 DCx1g2KijYq0j0Gm1kLfOtTQhDOjqMQ9Vbcz1Y9QDAC3p2iaLEuL8HKCW8FytxLKxxrJK
	 sdnhm1tWvKuAiVhrEwcjFB33i+yO1byp+2lyOR84aJZ69bzU+NJJPc1FM6nkV3dz+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
	b=XTVVeByePbOfJ8Z4JLOcUblOdZ/MGim1fxwF4ri9AtCBdFuARd1Ch/UmIaGjU+aVY1z/
	 AK/HGyvjsm3yqYgEKu9L/WX6AZeBVVFUsJf+6vc1R9Q0SCFdQRn09fG2cJQ7Yg0k3ovI8
	 bt6lZQbbalBOnzC05D+yW0atAxvcQRKWmc8QMJwVMwX7qd2ZdDoOGqRKtf+Fizl3P3rUi
	 nzlWB3z+cngXtY2zc3gMAqkKwUfIe+3wvfkhC8hrr4uaWjy5PJYX3gvSR0f7puL0AHTMJ
	 tIw9GMD88zEt6uYnYcET6/KTDIATupXhG6KaL1cPXgfj1M2FZVQ2hwvGMcSUFl4wprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=YCBiNpXB;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAD5606A322
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 15:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=YCBiNpXB
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so6220500a91.0
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 07:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223866; x=1796828666; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=YCBiNpXB5Br9IXKkmbJjilnDLzoxJZhsZQ1yoqLk/w//Y0yNzwWsOZzKKKWshGknDU
         QwE/fQJQRN+0d8yvfGgTjRaW36XTJ9Bey1t39YkAkHXbOI1mVqFXnyFO4Fb+86X0oHMD
         QQiFd8KZxD9f8f8tBaLe7BiwWbU9a41oCVXxqJzPDOeKCIA5mEr2aEVKPN+3VVXjBcxd
         27Q0ctS/hilue1b4ITUMaiWFV07cOPIILsU5J0KgbuZ0VeAix1hAu2S7XEfQLzfF0tYX
         fdeYwqieChMBYenOhjYVuLWQ5zwag03YAUhsVU8BQJpr1tnpo9ztEhInY2y6kcthEycV
         Rwmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223866; x=1796828666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=Oa4R8ntI56wP21a+bQ/63KfSeq3rqewZj6N5UiVZJNdKL82tBVjaxhtDAqEI3hKLnN
         2yM0MremLA4YHpwD/dR+OYYLZhdlp4hxqpl8MvqjEAyzY9XGgXGxwFZ3c59U5TwE3wnO
         37zw/4RC0d40gagP0I+UZPLGdXsGLq39fh4jf+PUpnxJBx7vCYf9FNtbpRf7qNl7nAE/
         kvlnZPzJ7cTHAsaKPBSOVdrztwFBObBdSwFelx/djjUJHgqyrrvGj4t0JOOl5HhHnCIF
         AXYkMraTV+VWgUxc+wJaESpI6LQ3EJNL3T0Wpk8zJtuF95y2AkuY2bvZ2Oz2maXOJ5r9
         q5iQ==
X-Forwarded-Encrypted: i=1; AL+hErHtsgIkg1wyGRu5yF9hSkDCI298rT8+8ZAedBnyDYH603MnSAkV5ZU4WwqqSGsHoUWWAVmq41UHzsQQ4Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+WU32fvyAgkk/OwKmi3CnxVGc/i0bMhIfPUEsMQTVUdSbQJ0i6
	UPLpfDw5Y3bfJ4xbXOZSHtHy1WANw+uoEFiWNk4V3Mx5l4HftMGP3zJfj9z4l2s7I9QU
X-Gm-Gg: AZFdTZeeMV4qtd6c6kdSQMkrYZ46ey25mxWBNpvvcok8iDgqqNPyRtaEbOLGmAMPPXp
	8MyLVafMT37r98arwUSIC53BLgRmygKbNXMzIomDDkzCQeC839SAf6zdpXmZQh9JpWA1ubaCyBC
	23hKY7haMNWqHI+3fJolZjGW4F7NeHOGvVZgFhUeI1vSCXUgOEqrIExs+0Wl53epoVupcPZQv2t
	jLDL30HxZyBBhqfYPFt+4vAKd978OakRvtSdTSjiCQxuf8EY6GeBet8X49xI81Ug47Mb4tD67Xm
	RDj5r7Wfcf833GgaoyywJMg+aPhkV2DFh14twFsJpvqpqv5miTUhtgOiDUEJC/G0fB8k83L+phC
	aw0VN+dCQpi1snxuy04B96UOX5Sc3yOi4wTz5P5BxrPtdQ7dQ4RqMU/SCBTCAxPW9GaAWP3c4Pe
	ZhUeFh83K1DQf77TfshA91J6F2BUNRZVU4th1pAbhVdNRnKUhw/05RCHX8yIeS0DtedyyxBW3H3
	uoqA1fjDpCnevRG0mz9CIZVUcgq+DRza6mGpzxEh9kjyib2uHjJp080PQPP7UnGBgCmjxSz5RGb
	l2YqS7x8S8XPfsYdIKPhhyiPWfREeNgopjoBRfk=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr42309434a91.28.1796223866314;
        Wed, 02 Dec 2026 07:04:26 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm62687492a91.9.2026.12.02.07.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:25 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:16 +0700
Message-Id: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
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

The A733 I2S controller shares the D1 register interface supported by
the R329 variant. Add its compatible with the R329 fallback, retaining
the existing clock, DMA and reset requirements.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
index ae86cb5f0..2391d1cb8 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
@@ -36,6 +36,7 @@ properties:
           - enum:
               - allwinner,sun20i-d1-i2s
               - allwinner,sun55i-a523-i2s
+              - allwinner,sun60i-a733-i2s
           - const: allwinner,sun50i-r329-i2s
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


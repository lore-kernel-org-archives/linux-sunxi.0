Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969296;
	b=i9Yk9Msw87Z5FmtNi6ZZFF6kpF0FRWrLS/30+uI3ykg0BFGvtcpPezM8OZ2tezbPCVWr
	 AEVhWX/4zHiOIvYbqgB6Dx6FvXqbise9UZvQLuFJ/4bMlknYIjNek636eoGJDvzQbAFg+
	 mokdqY+WVVJIYf2HUEFrkyLBfN1fiOF5HRKy/xbjmcDZBZ60sY+XM6Gd8iBNRUWOGix41
	 LqIVjUrGNGcRRgJgjRzpOCFoVudYssdn9Il+sXusrsTuRDTy5TE48U3aZ676V8KlpZB3x
	 iJYlL5hiZZIMlJruR+kvUT0ObynqY4VJ+571cV/+uly9dk06hLzy4tSZvPlD+Ed3X7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
	b=zt48bYoDL78HNJr+UNVsj6Y3xMe4Izmme7k0I0Ya9E63V2v2WjqwMRGR+5zSn+YitXgC
	 g59pwxH0cmPv/SadniLkMojRzU7i8jxAIhx4muJihQ5GOACKp8bcOOIM0oVAHN/kvY6mw
	 dTlO56MIDhSvDxgDkElnFfeUBb3pr+gT7bAhoCFvlyMqiCIZRg2V9bD+kJoZ+8suIOkhw
	 boZtvu68fsiNUgI6a6q6RkNhAS4mHyZrc4qhwEyBMaSPxzTQl97YVryfGOGUX+vaQfgAd
	 Be3IGqrLnfLO0jpJnuq3DViFm/DkG4xOkA83mUbtf9u+jEWx0hp2dLBQ8neRrp9mV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=OomQkIYS;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83427606A32C
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83427606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=OomQkIYS
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04b676219so51745485ad.0
        for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 08:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969295; x=1796574095; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=OomQkIYSLBBt9y5p5kBq6vb7U7vY1Sn04aH1wHlxVC8vQBAE/Hra5S1HO0C7DZNWEy
         8sA1cY8kmRKx426GTAOIg3rE/zSj+0fz1kcOWjYyMKT1IGZaxn+3HtYqeIMJivS5gMLy
         P7dzt6yVrt7Ppp0y7l9sc9g59OP8rUVfgNgHCQdRF8fvzkGb8q6GaHgnpPiUj9hQqi4P
         dipokbp3XVxKBBXkn01O+fAcGbSEP2MwarLW4BcSL5GQ/Qyyeu7SdSi8bTV9YJjGGjP/
         x67udHJJonsLUq/+PD44k0T4Q7Mag2ko5SQF3k2076aJy7AIlaJGcbr+rP/vv5+ivnUg
         sfqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969295; x=1796574095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=fsOjYXyRkrwNHxiM2XFJhhDJ35SFlHr4tAT3f7BZZMp+9iJPVJ2wQXbUWynEpHFIeG
         mryXRjX9Xf+Ae74i2cy5QEuHhjcqhbmrQ+pPiPZ0mnuQ+iYr2xpi0z3Gi3aYx4uD/eUz
         gktKLnQ+DxHprkpbr31+0/6CebIR4R+QW8Euh+h7+/erLDaelx49mBQnMczGpdQmJIzG
         c74BzqX0mnGiyyu0WSY1VI+mqzFsVlG1/OV+OqkYTr5Qqhtfu2ntGq5OampKG9z9Utfy
         pcQDcdbWomlB2wIy2fywSZxAtX2lBH0HdkV5BxUpqGY2OyzF0QFHwA+RJt5YDqH5DR6O
         C4yQ==
X-Forwarded-Encrypted: i=1; AL+hErHnCdYjVdIzdqPUTOF0d48PM18UyNcqtDlWQO8JeyaGKd4x4ML2/hHIXdJ7vh0MbXClNAqwHpnVpI4k7g==@lists.linux.dev
X-Gm-Message-State: APuU4Z93E7AZ4URz8veAB5Qcud7WSfMLFZxH1PEDgdz/8AFhomwvjXW6
	KpFDWJIcUD3+yTWW29Gx8cOgOxd6I7p8T5co8tuaOf8QUP9x83Hg8F6yNhumhThRAjiR
X-Gm-Gg: AZFdTZc1iPt4JP3nO5myAFJYprboOgt8UQivhuK+9XpeLnZuzOfOltP33L2lxX7pEtE
	o7398YltAhQENnAc6mHyrCpfl4e4vPteJVxOPdnMPY3wK0RRL1DGO/U1EbDUfH27Lo2DpY3KPr6
	c50B0Iq5KCx0jFB3yOYduAenBMlwxbIvuaoCnZaWakK1LlTmfbuH3NaVBDDDbWsKZKqp3Yi30cW
	NXpkzNTyhPY4tT7YZTn1F33M/EllkDhVtKVTLBcqVev46BThnBQQKoHucG21DtH2kcaVQyepFEV
	vitMMf6BOr0WF5BB3TlmEY9FjpEwpsQJNwA3rY1vlN7Ar+Ybd03p+lcxiVrGHL4gAU/CIbLB9Yo
	IZr0yvbZ+zPtaoyV8THrQwmAUbOzsegq360iSUhzv593nUA/0zoFuzpudGM1qYtXV/D+nHpnyrI
	MWYeSGaxQACxTaibily+Z0z1eHHVJrf2QY955mfPWJFZkTPiHN3QH5q4+8F9juIARjkIPejZrFj
	l/ZxTrLG7dxMspQNiUUYaQwUOP5IRZbfHsGWgOL7QJhp7KDir8M5nyvc/Jw9RGt7/YJzChvD537
	EXWo4AuuFZMF3y9nscFt/RJdvVtSfLrEADd7J/JwIA==
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f03f1cf406mr361997835ad.57.1795969295496;
        Sun, 29 Nov 2026 08:21:35 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm151622885ad.13.2026.11.29.08.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:33 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733 compatible string
Date: Sun, 29 Nov 2026 23:21:18 +0700
Message-Id: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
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

The Allwinner A733 SoC has a watchdog compatible with the one in the
A523: the control, configuration and mode registers sit at the same
offsets, with the same key fields and timeout encoding, and the same
choice between a clock derived from the high-frequency oscillator and
the 32 kHz one.

Add the A733 compatible string, with the A523 one as a fallback. The
A523 entry is already in the list of IPs with two clock inputs, which
the A733 watchdog has as well.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
    next-20261127, built as a module for the board's vendor 6.6 kernel,
    bound to the watchdog at 0x02050000 through this compatible pair, and
    keep-alive, magic close and the expiry reset all worked.
    
    WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
    with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
    32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
    from the 26 MHz DCXO side). That is the A523's assignment; the A733
    user manual (V1.00) describes this bit the other way around.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
index b70a6b45a..c49abea74 100644
--- a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
@@ -34,6 +34,9 @@ properties:
           - const: allwinner,sun20i-d1-wdt-reset
           - const: allwinner,sun20i-d1-wdt
       - const: allwinner,sun55i-a523-wdt
+      - items:
+          - const: allwinner,sun60i-a733-wdt
+          - const: allwinner,sun55i-a523-wdt
 
   reg:
     maxItems: 1

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


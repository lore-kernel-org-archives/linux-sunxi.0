Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969314;
	b=Tj7Tw5ukeDWomoT0ewBlpZowM8nyBpVDERmm53kHfkhRuK5Eu8tN7lm0WaFJDKjjrQkj
	 W9CbMLsqZO4uD1hQS/jt42X0LXMyxb9pO317nZpaTffFYA2zrAIZL/TPjx4Dtu6E+faWZ
	 CUA0OYxeKBGsdOQ2Xb4+VSRW8VE7PFXNv/Rye4qet/eu3MRA5L/Oj1SyFvDF00ys9PZSc
	 r9AkN9gqeX3+Chj6LP//1btyzI6sPMmMrvEpNglYeED3UNLEKFimfDy5S8zRBeI82sfkl
	 0mRGhx+OTw/j8ybkeAXsqxjsuMJNIxDk1hLipxrdsbxbM7VRnVQbhNxaop33SLnrMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
	b=P2TtbDwr2uWN266k5RzuzfGO67AvprZ3r9AOst05fIClwaE7nQ1ZYnNFGVCo6qDh6K2f
	 GDW8bGfI23rfYNDgoZ6nN0py9T2/ATwCiVCsyJFXvKvPyZPVVNHdK1JfymKrbhCUuBS9b
	 wQ59l0LLoj5J/D3ppzwdSia/ezKSQPVPj3USIx49fhLUA2UdPCKnwoLL/YCsBmpYz2sXt
	 uKkglrfGM3iWSg0FY4ypyptLO0ji9uLdbYo5kAFt+C8Rx3uMkvB5/KO7jHYrHzHPPUo+o
	 AXX3zAnUYY4xfCghm0uH1xABGTAuVrzvX8XKvWwGsNnctSPVSDA4997ZGsN6ge6pgDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=2M0J2FHL;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB4F606A323
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 16:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB4F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=2M0J2FHL
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso341195a91.3
        for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 08:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969313; x=1796574113; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=2M0J2FHLf/W4Tmy5Xfr/Ikf171c/Jl47TltDUswndrdEmdB6ni6yUDYmldzjNdu9Be
         UoIt77/khbrz+PU6jhOdI3SF7bjzaXMYZhJMiN89ZEA+RwoP87q+v5TAkT6x581FWrBR
         sdu/sJ4uZfhxHeIlKjKDV6HBvVdLbNBjkTjyRwMtO+WyA0C4ops+1hVbBuMVSWnGhgbR
         4I2SMz49UDA2qj8kePUdWHUNpvqqYbYO+bYkhMZDDs1sg4oe9bnOlYcgEke1Kob2rzRn
         sR4FNAnTK0MAD7nXkYUPRmE5RGBb0Kz9s5E7cKdl4JRjud/bRJVvpA75e3Vl/MwPOS74
         WNKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969313; x=1796574113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=uuEwpEW2Yoj4mHJG6Jr9u38RpC/6pXJeLjS5CjlWji5vwDdV6Z/bBzsf2lF6q1IC/n
         M+3pYvffVbOcV6+yr47y+TdtGljcieEQWX+jbm3UzG+gbbS7ZTD9K5Nl16dzWZT5M3k2
         MR1Cg+rL5i8hLJi4AqoN1dWW47aPue47OO+EX7tbFenCrztfWWThMus/Rcmwj/LFOAXo
         unLRNMiTEtGfu47iHyyKbCg2wZHosFUdS3wos6zOgJRooWXgM589CAX53FOUbTcICOGX
         LDDjUWPIv0gtIRkGq+bhNC6uNdiV9BIqyRuzAj5A1n6ofHNsZx7rfY6KQ5v/Xg54RF8p
         VtlQ==
X-Forwarded-Encrypted: i=1; AL+hErHHMlbfaLH5F5FjUwBfabGku6TLlK34l8BCLJPUPpHMzBkclnxKqktwK07pEtpK5ETv3KBZd0DNMqRqHw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+d615zVTwUm7vCtUxnEsXiP7Miz0roQziqe/K5BygnwwFm3Pzb
	iTS4tCYR7y/BgHBPaWGtd4mUPn9Ye5ZR8m8f2FZBlQE2lu/vV4E8GMgUzyVYzf+TAboG
X-Gm-Gg: AZFdTZeb+z0vAXlbolnjOG86s9ulqYw8mAyeGInXXZlTEItyscsqk8MxqU7e6WOkOHd
	DvTeWsD6Buv6ogJwYLlQRG+7wLiXZYiX4wVTdNRMvcOfLuriO5VVDmb9QA0hUqXCqR7TBLbSUtr
	jOgFoDDfJWbq0HZSXHjfcA/raa2Ab4ZkJVy8lTe2/s/ElKtH872WLCC9WR/LQyci725aTw/vk+K
	OsBArumqVPsMv0nfy75BuMFhRgWIi4RtaSlj5RPBP7Pd8sTTAOYRedOI52EKQSMM6vjB746CQs3
	c5sjvuTshr584p6mCXeUK9mU+yW/gSkTf6Dy8VXl4gIFE9+mMtN69wMKYOWGV/hC9unuOz1UUom
	hJNMKhcMPXmbhjuP+WzmY5UtQWwegKOuj1Ff1fJfpCuly3KnADupb+z3OXzd0+X8G2rMNK388d8
	CZNCN6dgqj3kEBhW1Gu2K4z/nKXsS2l2eMBJld9o4sCvhDGXUqUArlZWn1PJYGHRYUJ+ikCl+nD
	9wkhsSZdCk2IWLEJaZyn76lTBUisomkJnBtcKoG1rsQm8xS8/GOGrJ7WD6S9xBn/BQismoVIcE/
	c/VTSFBy/ExgocK6ZnJbbWISngaugj5kMCKxOjjd9RI9TZrhNBYT5uV3d0AxHg==
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id 98e67ed59e1d1-3b41c96764dmr31787118a91.49.1795969313397;
        Sun, 29 Nov 2026 08:21:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm23367352a91.3.2026.11.29.08.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:52 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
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
Subject: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID controller
Date: Sun, 29 Nov 2026 23:21:36 +0700
Message-Id: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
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

The SID controller of the Allwinner A733 is compatible with the A64 one:
the eFuse values start at offset 0x200, and the fields in use (the chip
ID, the CPU speed bin and the UFS calibration words) all lie within the
256 bytes the A64 variant exposes.

Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Checked on an Orange Pi Zero 3W (A733): the chip ID read at offset
    0x200 gives the same serial number as the vendor kernel, and every
    non-zero eFuse byte lies between 0x200 and 0x2bf. The vendor's eFuse
    map puts the chip ID (0x200), the speed bin (0x24c) and the UFS
    calibration words (0x260, 0x264) in that range.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
index f67470b8a..52de91285 100644
--- a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
+++ b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
@@ -28,6 +28,7 @@ properties:
               - allwinner,sun50i-a100-sid
               - allwinner,sun50i-h616-sid
               - allwinner,sun55i-a523-sid
+              - allwinner,sun60i-a733-sid
           - const: allwinner,sun50i-a64-sid
       - const: allwinner,sun50i-h5-sid
       - const: allwinner,sun50i-h6-sid

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


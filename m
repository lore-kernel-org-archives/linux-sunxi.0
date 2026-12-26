Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274805;
	b=x3CVVuuxhL3ZFsydcbL8lhihyrfXzZBRYCy47b8AZoM0GjoEyq1mrWeJsdkYTJI0U/v0
	 bc4VrdPzoEpEJebrp75SDvH3x3+dpkI5LN1AWfr4q+1UiqKxkq/fw1hYCzzC67XNAMK36
	 bQLjFTdbyJNQtfUCw0k53VhAQCXY/Rp2DbSvHfIfuP8CR2pDGbMXA5NTZQtK7NH0WMHZM
	 eeiJwmDrNoyOud2stgs4Nn2vnXw3P+gTnRQ9+pCSWnuV61qOGSiSpg0BIACa2GMEQR0e+
	 DUUMQu07o6IZTMywY1xWggP5Z/WbYw2bKP7GUNCne6J83pRPAJkX6IKVKoed4L4240w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
	b=sUgd2yXDCVtlvwn3Tue18pKa6XMtXc4+UYxYe9Za8kar302WyyKj9NPI7d9o+RJIyxnF
	 wungymErQzqwwkp6duicoaKCT20Vh6+6URlmpzf9PLUh1Nbyb8SRcQFQVDvOQOwW9guKx
	 9F7j8sUa4fNuJjDwgYGuzqKTvbtWoHv+muzrXATLUc7QXTOYWf1HeVn8EGghlVo8JEb/D
	 ANoBoU3GpMBydTK2U5EptOAG+xcvbh8y9RPbAnKQe2rfLBINKM4r0jMmDlkCJAq3BBpz5
	 Vu7A0dgIcNUJbtO4kUA2oUyFKIB9K0KYyV2BhtvohxAvO0gfDgjmQLYkqTNxXANCS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S09LfViw;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BEF606A320
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BEF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S09LfViw
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1154397f8f.1
        for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 00:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274803; x=1798879603; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=S09LfViwQAz/z/0qrVJclTegkQhHCGapMYlS3tPFMLuGEX4kvjmh0lZlUvm7TR5nEK
         UUDGwarT2fp6KOf6OtfPVZ+BCTEaVAOtbsR+VZb+YCYGlwBhTqcfHuLf3etgw3C2vKxn
         bElQk7b3iVq2tv6o0kX8HtjpYXJwQcBzH+owgSQFo22JgqJqORX1AWJZctJqcwfcgqhc
         RJXrnOYGv6tOgdMJEL0xg50D9nrcFlYM3d9vDgbpPLeohmmwvm9MigBOLL8jPa4jlHDa
         ZDgfpzrU6PNG3qQzoUq4Q1ZR6dACKDMEfvoy3cuV9WxbLeBDtPyXMLnKd9mZo8JQVS5I
         1UqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274803; x=1798879603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=E9o3KCn0qwCdeqUIBSmbK7zwUNgAnmR8KpRhKzlqrkYAeCzHD3o1ajOrb2rD6ggT3L
         dIs8z+kaLIeVP2PJvsnFlmlBrG9s4Aj/GwAz+BGqtTE0vEgRvjznmEijPpfRg9e7zlXm
         uhAiIWp1UBvRx2VLyFFfaDvEoqxyleLF/77G/lBQQreoLoVa7EfqMgy+POnfztVDhh2c
         /M2h7eMtJvMi7LyVShB2kMD8NqpAXbuvSdQhF9TnvXJEr9iUMRUPsCDTK4jElLtd8QHs
         geD8fUIyzbI8qv4lhY8KCgJKP4hoaIj8z1P1E1HEf5HlaG12OSZGU9PXj8tFAgoDYPO4
         ub7w==
X-Forwarded-Encrypted: i=1; AL+hErEKspP0hnl3mXIIjx7eSWGr/hVojnigttX8ULVABfnj61Q6rD0vnr69o0mUvgcZTwDwKKtic5TwpVZqxg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHxpMDH4FUU5EWIFoPpwZ6r3jyOhuNteESGPGWUrXxlngJjwYDz
	j27YODp4U97CXfbP3AWgQk6VM4nd8Vy0V5F9ZccnapD01BK2blbO46kxRcYCR0pD
X-Gm-Gg: AZFdTZcnEUBTO7C/72hP0DdTe/rgGqwwyBfuVFtMEKY7ZZpdNpyM+bbtDXHdGWEge20
	bA8rUG/sFToST5uBx01jVOMkae/XFwZ3CE8zJT+JF7BCnNg52hYp1tw4TWvH9mjHc6xK4l2ZTWT
	wZ7Blvnh8mjbL1MyGxxerhg+B+kFN5WQ6UWxSBbFE0ECBS37xKtvDpEb7YegoHopANaSAFe4lNS
	B4Zs/zbS6KcChC+XHM/XRcyLTJO9azFjpF/Cf6YqUDO0PVIfyPe3vPyyVRWiG376NpwJ/tbyynO
	CEzEVPB8VzS9/gG/1aW95nSqiASOGQQBcvN7Q57drCCc0vRB5Pm/P40aTeBIvr0ImniGOYzo9Ev
	fN0UNyj+OsVyP2HSFwJOMCyKM5Pked/59hxmFNJAK6WZN2Z2DxTcWJlMqJDuT8PhAcuCuJV3929
	5AgT4YAOuo3DPtDcsHZJrU+z/s7Zz/SnFSqKrDxoVL6y4KIwcAA9IQI5lj7+WhjiG+2tXzmAvgr
	Xqm2DB+2sP67p7whtage70uq1D2UYd8l5Q7OWcIRh5a76x7lpV+6Rjp6apZuiwWkCcFPfk5nt8M
	B/UAJwxX6NuzGFsprRnpRfhM5J808oGesYiJ65nspVjYIw4ti2r4qvHMPL0+9gU9fpGUsjz+
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr15470451f8f.18.1798274803073;
        Sat, 26 Dec 2026 00:46:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 26 Dec 2026 09:46:37 +0100
Message-ID: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch prepares the clock driver. It has no notifiers for the
Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the CPUs run
from it. The patch moves cpux to PLL_PERI(1X) during the change and
locks the PLL again, as the T113 user manual asks. The OPP table must
not be applied without it.

Changes in v3:
- clk: the D1 and D1s already change PLL_CPUX today. Fix the commit
  message and add the Fixes tag [Sashiko]
- dts: the T113-S3 boards in mainline all use 0.88 V, fix the commit
  message
- No code changes.

The Sashiko review of v2 had two more remarks on the first patch. I
left both as they are, because all the sunxi-ng drivers with these
notifiers work the same way:
- the return value of the notifier registration is not checked.
- the clocks are available before the notifiers are registered.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors. Not tested on a D1.

Link to v2: https://lore.kernel.org/all/20261219171015.1332043-1-angelo.compagnucci@gmail.com/
Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0


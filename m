Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700221;
	b=KB8VjPOwwpiFWb913d9ALg/t/H86jXstg5Tc/Yas63K5p1X12PagFvg7EuuLhWDdxHgG
	 ykCdU9tTvr3wHUGI8mCLEdVOyKPbUa2dYHGFRaS6om4baii13amDsy8vRGl1uAJWjNXZ6
	 Gc0cJm1dKgb08aAXsKqNoSHG/y5XxepIDyaaIGC/k9m0cHlW9H71s1oLYS1Qx0h0zgETZ
	 C4YM5MeTVxJ6RuTqkmVAvKyMB0K0iKSEf+RbYwiqe/oFK82FiqXFfDE7yFGGHamfeN3Q8
	 iF9qlNvsL2mU/LA/wTLvHNta0/K5vqOpWmDGNhp1uLSI+QfsBz64FhEec49yrRDETpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
	b=HwYIWYT83mddEdNLjehujqyzidPHn48fXrK43aMzKG8DDemL7/Zr+Ql19fI0C39GPuOF
	 0WTonzFDrvc5tdHzucBhg4ACpTVhuRJpsjY01lnE5+SQzdxxnC1Bgubv8iWjG/3kor7KH
	 gajJs6TdvsevJB/cnNxbBtcIVQ0JDSvaen9kTJEwy5Sk/uvYNPVC086HrBL7fqymSxRjA
	 ScmzsDfvQgcHGgjCr0eg5D7/0EIG+5cHWHPnDe8YV5215iL00tyf89+6B3+D4WraBHk+z
	 nKhb/ssjQ+Y7lcmZEwzw58UvZIqPzTrg0cmZpqwVz+QGdaY4hFO0G0Lj6NBloQhIdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcKEZ4+E;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E89606A334
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E89606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcKEZ4+E
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso506324f8f.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 09:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700219; x=1798305019; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=XcKEZ4+EFp8M2RHWlgpGmy8j9cSwE6HaGHfcMZDdZ1fiTwfiLQcndDq2WZK1r2g1Ey
         MVnOS0yaTvuohwh17WAOuMSSSWKgGzuQasQ9R2AdHsrZ+oQNwuT6CcSx0frCTIZSFlOi
         9CIKKEUmjaddwPY4LIx06IW6i/GITrOoVg01kvNExubYWFCmbhYxn/og/5NMUPiXydre
         it56bokZsWrlMOf2pCwWUmljlBLBTfTdyYG7vatE0/ZbbTNwa+3RP8Ne381uf/j51h50
         tURtzEx0hqRnXq2CcNVVNJw/1sCjDAL8tZf3dsch7TlktPbXfLL2uzKpuojGlvLJEx7v
         +qiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700219; x=1798305019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=bexz24rwIqJ368UDzFC8eYvDeXoPhLpeUb2zP0DrRFHMEq4bAMenFCJiYpvvIxzxNS
         We7yvo+lVovHyfZCa6lfYdKAc9+gLefbGd48uECwt/urd8YDx8RmDAqIoMFMiFS66v1B
         F01Gi1IQgEVB6xzhm063CJjmpRjx0TYPby4Z52AqGjFHNfaRnPS1n6EZUf4TG4oKNQO9
         lOukovPbt8MhkmGu+GIcWRHbONuhU+Hax5VL2S9EaOV9GGn9dvyHTVcJKvt7blJbB+Qj
         ZGhZipGXqJFHSVQyfrfaJyDzr94jEuu2FgFqEkosZmW32JuGI9QBB5O1x5uhSeUUftd2
         VDYw==
X-Forwarded-Encrypted: i=1; AL+hErHQk4OxTg9PWh5bdSJfLmAshSRm/3cdcO1+unHeAi0IbT8ZJBO68LsfFcIPk/Km9/U/JiulhhJW6Ow5BA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECkI/nQ3uX7qONQmAPjrUOMiBXHa9zL9kMnWNpGllwFh1aes3a
	OZirDx+1xzNAVxiVweJ3wi+WcFwdGvunalcxRu/zk5LVPRQC+vvdM1jg
X-Gm-Gg: AZFdTZd9gGnR/TKx5rP7BwRsIFCAXppjPQ7yaZMsPHF6HsJ1LQqZx1Hx/alpkQgi1pO
	163nFFP9MGQln+TBkmXNzPP1x2YRXzpeK3zOEjVzrBbnSoGyC3Gk+NsA6dwJDLbUmL/K+rzyrWG
	4+Z6nF8oDepUoYjNCj+AlcDrFNFIxvdxOIti2aL/n7nnJKD2AEmyQdr/WrlKOMrtB5s7OxIxAki
	hyWDnwlZ+UzbKHO+APq8cI0uYw+xQ8NS6Tm0XurObB5kYs5MdGVZ0pJNxPVESwbAJgUX4r4zanm
	yJjfkTdvHV7q9l6fRIYhGN9stfaWw03hZ11a3M7FZoIsx9uwxXBisPLkduX09ExUuEHxY3R0YgN
	ASMSpSCsIgIZyCvlB2D+sQqGv5ragYaD55atSSWnkra9qNbuPNNhA4Mn60VqWyhYC6TINqnSYZA
	nAIXUzLTgXLpbu9KrZCpo0Mj7jC3lGmiQsb+1g+6Cb+fTOviXdv5F3Bdm0rGUdT/45kNq8ULEZz
	TxecRcArjew3WRoax1kpS/CYeOJ5ySiOelUwYzYuZgHCFN9dJ2ytXzgo2kdO5WPCCMaRU0lQ9oP
	lEETKxOiiZlALXUNsoO2HN3sIuNR8auaEi6gkLX/IoeAjN0f6uYMgI7tUQ6v5fnLs0j/OIe7XPx
	Rp6Kz73zsVuJm+9W7ww==
X-Received: by 2002:a05:6000:604:b0:4ec:a2b6:1211 with SMTP id ffacd0b85a97d-4eee32f1c1bmr3782166f8f.18.1797700218817;
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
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
Subject: [PATCH v2 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 19 Dec 2026 18:10:13 +0100
Message-ID: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

The first patch is new in v2. The D1 CCU driver has no notifiers for
the Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the
CPUs run from it. The patch moves cpux to PLL_PERI(1X) during the
change and waits for the PLL to lock again, as the T113 user manual
asks. The OPP table must not be applied without it.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors.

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


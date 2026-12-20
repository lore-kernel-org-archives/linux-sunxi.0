Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805794;
	b=gnffs26WibssjVIuW8DfZT4hV1e7zETHORybtysYGabFsUh/j4EhovZjFIReLuXnvsYw
	 trEuoE9Jxg2LgPjE0lPiwkqHPZtu9NNvsHAybxsNEoa0DaCSLKNK+qHILVBzO+bjOc2Aq
	 AaCy0cG4mP2BwRlrzTzzL3dfNsIcMHX1lwuRTK/vuIaw+uh8HvoJRt52VeuoLVZAsFlD2
	 xYRdUWExZ6I3E/+nfmwTj5AttWPMh6ZASBfLUwqYjwd2wRB9KopvUQuDPhbFtgpLzlSAs
	 D8UHCLkl3UWqqgE0DYqGRk0dc6iSmcUUOcet+ZQv13Mo5vrhNI7U2IDwpJZ3XxV6a1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805794;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dNgyYj2fx7uQzQuDiX8SMs0zEZCUgr6lZFHhCooeI8c=;
	b=5now1xYWVNxg1AhGTo4UMhmFcm+KidDR/MTNg0E1z73Vx0vhk1bSDQsyZirX+wZBLl4m
	 pDlvvxBRG+s79xS5O8LPeVxmHF8HSjpd+QW4fqf1KnuFcUSnnexuBygkSsIIooMtfntnJ
	 yd7y29Dg0ZLJHcrvcyUk8NBWi3km4+TWYbot3CG9BAy2j6bShIhymz0zckPRokAkkZ/nO
	 y00eqoSJ4eGyOAxk7Ay07wbVlZwshxASyA69ucvChT+n5GcxVX4TOhm9tM3QotAzxvlNI
	 Su+5W172ZyNdCfc0JDrzf98aj4iRPP38d73zwPVRxbfJOZeuL2G9wApgAHv/HZ41w7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=eaOtxqow;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B2F606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 22:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=eaOtxqow
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E8B8A40105;
	Mon, 21 Dec 2026 09:29:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dNgyYj2fx7uQzQuDiX8SMs0zEZCUgr6lZFHhCooeI8c=;
	b=eaOtxqow2pqhzhlh0mtryfA5dfHNgZuIU3R7UqhqflxvIVsem3lqfWJOsB1G6xLYxzZcs/
	yPbeBdqxRK4xfaCl65kIQLEw48LlCjp1T+LYSDqPJL+8GLr+GK+QMEfCJSw9O/DdUnI50k
	XYt5HKlr64ktcQJPtICVbC/NBwKRgTsUci7TXSIVSl4IptS8mSP07pAUp8YHMq/BmOJR0o
	1PNtgUMllNZ3kG5sBMJ9Bv628ZU3UyC+PDVtfeVPh3Xf1wUBR3P8Wy6IVz9aDLeWavA5AJ
	+t0djAJo/PsrhHexEoiefcwfvni00dNLUen0lmiXypN1mj1Q1e9KymbOwCHaPw==
X-GPT-Reason: Legitimate Linux kernel patch cover letter (technical
	mailing-list email), not spam: the subject "[PATCH 0/4] Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains" matches
	a normal kernel development workflow, and the mailbox is the personal
	address alastair@d-silva.org which is also the sender (Alastair
	D'Silva), so there is no brand/role mismatch to evaluate. The only
	URL is a lore.kernel.org / kernel.org link (citing a lore.kernel.org
	mail archive reference), which is fully consistent with the kernel
	patch content rather than a marketing or phishing destination.
	The body contains substantive technical detail (git diffstat of
	6 files, 280 insertions, base-commit SHA, `-- 2.53.0` git signature)
	with no urgency or fear tactics, no credential/card/bank requests,
	no link shorteners or display-vs-target mismatches, and no marketing
	copy, CTAs or unsubscribe blocks. Authentication results (SPF/DKIM/DMARC)
	are not shown in the provided headers, but nothing in the content
	suggests spoofed marketing; classification: legitimate personal/technical
	correspondence.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 0/4] Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains
Date: Mon, 21 Dec 2026 09:29:33 +1100
Message-ID: <20261220222937.3460442-1-alastair@d-silva.org>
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

This series implements the Allwinner A733 AHB bus-clock hierarchy and
MSI-Lite MBUS bridge power domains discussed in:
https://lore.kernel.org/r/CAGb2v64F8yGc5umw8_o5_qexrWDnt_MaEJMxcqZjqMfZPG7xVg@mail.gmail.com

Goal:
1. Reparent A733 peripheral bus gates under their actual AHB subsystem
   gates in AHB_MAT_CLK_GATING_REG (0x05c0).
2. Model MSI-Lite0, MSI-Lite1, and MSI-Lite2 as power domain providers
   that manage their AHB and MBUS bridge clocks and resets.

Expected result:
Downstream peripheral series (USB 2.0 and GMAC0) enable their subsystem
AHB gate through the clock tree and their shared MBUS bridge through
power-domains, without listing shared bridge clocks directly or marking
them CLK_IS_CRITICAL.

Prerequisites: none (applies cleanly on linux-next next-20261218).

Alastair D'Silva (4):
  clk: sunxi-ng: a733: Reparent peripheral bus gates under AHB subsystem
    gates
  dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge
  pmdomain: sunxi: Add Allwinner A733 MSI-Lite power domain driver
  arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes

 .../power/allwinner,sun60i-a733-msi-lite.yaml |  75 +++++++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  36 ++++++
 drivers/clk/sunxi-ng/ccu-sun60i-a733.c        |  89 ++++++++-------
 drivers/pmdomain/sunxi/Kconfig                |  12 ++
 drivers/pmdomain/sunxi/Makefile               |   1 +
 drivers/pmdomain/sunxi/sun60i-msi-lite.c      | 105 ++++++++++++++++++
 6 files changed, 280 insertions(+), 38 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml
 create mode 100644 drivers/pmdomain/sunxi/sun60i-msi-lite.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0


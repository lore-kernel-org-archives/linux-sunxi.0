Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016608;
	b=2zyqF/Agl3fk6ONDfSWlMaRkwZNZd428wVZmwoDdYIfakoIoM7ISCBukig+vz7VO2XDt
	 6PVggj21/P0MIhn5kTqKymzklkrCrQM7M0lU/73gzVeiuKHgv+X+r9cbU5HMxMQtPAAvu
	 BdfS7KgpkZBMtG9JdVlvmyrhPcf6HZr75eQGXJXHQC5XXMq8AtdsSNgHDt9LG6ppRplzg
	 hb6lMHMD/5X+a0i1CRZMQAholSgCyNISlaZkeTZA35E5ZhRu8jEKqVntkwGfKN5YW+U5Q
	 1+ldACNgQR9C5sgZKHy108TA3Ljt8jQxJz1gDbdu2vuIpUoku1JDmCKLhHh1gAaTu7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016608;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h/BepKK/kysnqbl8TWQGR93FrLfKK8/rfyHrcQD4lSM=;
	b=DVoVB9zOctSmO26XFPaiRRtXYyPHGUBFtbbqAcJptqZ2iYk5h6p05xaC9ixcWtnU5ynX
	 CAK7kXpJOCUtpoQFpMwrk15EGvry6474iyN7Wk+VX/lR0Sz3wAh6h+RcWsIN0QMuI5IgO
	 sdgcN8BI3odlssokz2IC6h4o+Qu/s9pkf9tzg+sz5AvASBNdcf51QPBQYpwXxHPhhA9RE
	 5sPkA57coSK0H9TXy7D4DKgDS9zVrKtNXCMuqB1aVJnDb0g+enWHiM5o8WTkrdCZVwGAo
	 j2AWmNLAASiFlPQ0BUQfN8EDYJ+LUXNb4XfTfBdpe7BjJO4yb2lJJEa1D7sxgygxM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k2jGOay7;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766CE606A32A
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 05:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766CE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k2jGOay7
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 32507411A9;
	Mon, 30 Nov 2026 16:29:56 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=h/BepKK/kysnqbl8TWQGR93FrLfKK8/rfyHrcQD4lSM=;
	b=k2jGOay7AG0xyzcl6Vp2hAM3wroCVodj5a1BAfyCVT6Jib+E7C2fYEQyWckn8uldut3Gsy
	W25rqmVj8bG4lV4lUpgyhDhLP+CvB6zN5NskMldSkH5OU4qtXRdgVNJyqJ5YQFqWblIa1P
	HdZ2vezzombcI6jEgzRhBHqTEbkktvauK43xM47SIyYnVHJN45Og5O0CTxjcfg2KPh5D5B
	yluceli7MfxINtaz3sLiLQK6rDmlgnRFH81qBQERICgsgy2hcRZds3nIPu2h4J64CvR9hV
	+dHrCoTtVBSDTHQKmkoQIfxjV8s4N2f3/IAhrxovPlcwsT+9wnL5tYU0cxuNbw==
X-GPT-Reason: legitimate_transactional_technical_patch_submission_The
	email is a technical kernel patch submission that perfectly aligns
	with the personal mailbox of alastair@d-silva.org, containing highly
	specific devicetree configuration details for hardware support.
	The From domain (d-silva.org) matches the intended recipient, and
	the content utilizes professional Linux kernel mailing list conventions
	(e.g., [PATCH v3] subject line, prerequisite-patch-id, and lore.kernel.org
	links). There are no signs of phishing, urgency, or marketing; it
	is a standard technical contribution to an open-source project.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
Date: Mon, 30 Nov 2026 16:29:54 +1100
Message-ID: <20261130052956.216825-1-alastair@d-silva.org>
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

Add initial devicetree support for the Xunlong OrangePi 4 Pro board
(Allwinner A733 / sun60i-a733).

This series enables the UART0 serial console, SD card (MMC0), and the
AXP318W PMIC on R-I2C0. Audio, WiFi, USB, and Ethernet are omitted for
follow-on series.

This series is rebased on linux-next (next-20261127) and builds on the
following unmerged prerequisite series:
- [PATCH v2] clk: sunxi-ng: a733: Keep SCP firmware bus clocks enabled
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
- [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
  https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
- [PATCH v4] pinctrl: sunxi: use automatic voltage detection on A733
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
- [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC support
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
- [PATCH v2 0/4] serial: 8250_dw: Allwinner A733 UART support
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
- [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com

Tested on OrangePi 4 Pro V1.3.2:
- make dt_binding_check and make CHECK_DTBS=y pass with zero warnings.
- Boots cleanly to /bin/sh over UART0 (ttyS0 base_baud = 1500000) with
  RTC, pinctrl, AXP318W PMIC, MMC0, and PMUs initialized; SDHC card
  verified on MMC0.

Changes in v3:
- Rebase onto linux-next (next-20261127) and AXP318W v9.
- Drop no-1-8-v on &mmc0 per Andre Przywara's review.
- Switch &mmc0 vmmc-supply from reg_dldo1 (1.8 V eFuse supply) to
  reg_swout2 (3.3 V VCC-CARD) per the V1.3.2 schematic.
- Change &mmc0 cd-gpios from GPIO_ACTIVE_LOW to GPIO_ACTIVE_HIGH
  (with GPIO_PULL_UP), verified on live hardware.
- Link to v2: https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org

Alastair D'Silva (2):
  dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
  arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board

 .../devicetree/bindings/arm/sunxi.yaml        |  5 ++
 arch/arm64/boot/dts/allwinner/Makefile        |  1 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 72 +++++++++++++++++++
 3 files changed, 78 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: cdfb39a40db2a16f92458a1b49ad6192e8aa69d6
prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: b5871e4b44b9b1eb7304601cf984a646bbdbbb86
prerequisite-patch-id: c598480f753e36b7f6230129b864c559b9f185d5
prerequisite-patch-id: f86b468a896a40f132adfcba885700327dff1bc5
prerequisite-patch-id: a733e6bbf6de77dd9f260e65912894fd4d97aa78
prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
prerequisite-patch-id: 4555860586ef50f27bf787a23f6ba693e9c3b0d6
prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
-- 
2.53.0


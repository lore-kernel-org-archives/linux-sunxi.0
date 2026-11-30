Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001393;
	b=DrIo1ELqVFdqsi4UX60o31vlcxfWKgKxGVd7b9Dy4wuKSBonvBlNgY1vIoPx8lsqbhan
	 +iUsIDkkI1KDabIIeiSMV7w7jKO3bOzoVQflbfx0h/emSNVerdweya111uLXd9HULoUW+
	 HmSUmmehXGgZLDRA0aFgqc4pJ0fp6BetJtwgFkoh95qc60jyCiNI13vsk1IhxqvwcxUjl
	 cz9UWT76TLlNavMU6jVECqJmMeSKGcsoYkxT+gi2AvgE79V9IU3M8FHbJovqzDQrVpVlc
	 LN7FSNjoiNThSReeNH3bCMKB3TTzuHrZ+OMRalnhNxJfs0OYcrX18i43lmoH1svxmmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001393;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o5LZNE4fiBkeMkoxCFa8jccOvAEXYST9+DgdSWAde2s=;
	b=zyK+acDoBHW1YWyF+OV5tIxJjK/+Zf1udlaQTX8tJKYV7Et5qh8c+SkDI2/wOVUQWdV+
	 xhOEz+2hf6OvA/CZ8QyN+fijeVnqjdT1z9Uy657bcJbctCd6HzQQs7EuRXST3zpAtw712
	 Km4yLmwfoD9PIEEHd92oLpodKCaskTMIXwOhlK/F45xJzFejaLiNyDxyktuhu3e2iE4uM
	 999LjXUMFMDzCMInIlb3Y1ag1uDBjI8rYS7zO3KoHHRFA33U8zHj0NYFQD6zxjggnREKy
	 Qfa6ihIkBPtFgacn9CyWGjofxEJEcAst8M9a72mExXHkSAky17ZO7ohg65zVeKRMr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=tFDnJNWD;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC1C606A31C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 01:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC1C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=tFDnJNWD
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5DB5C411A9;
	Mon, 30 Nov 2026 12:16:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=o5LZNE4fiBkeMkoxCFa8jccOvAEXYST9+DgdSWAde2s=;
	b=tFDnJNWDfdCH8xyEWHJ55HLWBWaAtYhQmZXYv0N9X3GM/7HIeebZ0K4oAK6PhanFOC7K1f
	D2RQjkAbuQJDhumHWe/WJi612lN8B8KlZTr9RXY46Z9w0gF+xrm2awjJiNF/ilQigBsoDf
	A+CoH1OIzqzINvLmOAwvw74mH0PVH+qscogaCytgqXTas2HP4VHNP5tNPbSLsuP9Mz9TS7
	6YTZd0G/o7ZciAxyjh+lh+IpABX3VoofXI+jPWJG5emg78SeJB2muzXeckR+/vJqNX08gY
	eNZJLxYJOO2ckG+qyu6hFm1o5RUfXkTPlC5I5NAeyagiaqOoDnv/YNilhgoTlQ==
X-GPT-Reason: legitimate; the message is a technical software patch
	submission for the Linux kernel; the mailbox (alastair@d-silva.org)
	aligns with the sender identity (Alastair D'Silva) and the content
	describes specific hardware driver updates for Allwinner A733
	SoC; the inclusion of lore.kernel.org links and technical diff
	summaries confirms a standard open-source development workflow;
	there are no signs of marketing, phishing, or urgency.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 0/9] Add Allwinner A733 USB 2.0 host support
Date: Mon, 30 Nov 2026 12:16:14 +1100
Message-ID: <20261130011623.3475209-1-alastair@d-silva.org>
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

This series adds USB 2.0 host support (USB PHY, EHCI, and OHCI) for the
Allwinner A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi
4 Pro and Radxa Cubie A7A, A7S, and A7Z. USB 3.0 (DWC3, u2phy, ComboPHY)
is left for a separate series.

Expected result: the A733 USB 2.0 PHY, EHCI, and OHCI host controllers
probe without clk_ignore_unused, enable the USB1 VBUS regulator where
present, and enumerate USB 2.0 devices with full DMA transfers.

Tested v1 on the Xunlong OrangePi 4 Pro with a USB 2.0 hub and a SanDisk
Ultra Fit flash drive (up to 32.0 MiB/s sequential reads via dd). The Radxa
Cubie A7A, A7S, and A7Z board patches are compile- and dtbs_check-tested
from their published schematics.

Changes since v1 (https://lore.kernel.org/r/20261127100808.2292229-1-alastair@d-silva.org):
- Drop the CCU patch marking mbus-msi-lite2 as CLK_IS_CRITICAL (Daniel Golle).
- Pass CLK_MBUS_MSI_LITE2 directly in ehci0/ohci0/ehci1/ohci1, allow 5
  EHCI clocks and 4 OHCI clocks in the bindings for A733, and increase
  EHCI_MAX_CLKS to 5 in ehci-platform (Daniel Golle).
- Enable USB 2.0 host on Radxa Cubie A7A, A7S, and A7Z.

Prerequisites (on top of linux-next next-20261125):
- arm64: dts: allwinner: add Radxa Cubie A7A board (and A733 SoC)
  https://lore.kernel.org/r/20261126172253.1097838-1-andre.przywara@arm.com
- arm64: dts: allwinner: add Radxa Cubie A7S board
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
- arm64: dts: allwinner: add Radxa Cubie A7Z board
  https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.pedrosa@gmail.com
- arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
  https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org

Alastair D'Silva (9):
  dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
  dt-bindings: usb: generic-{ehci,ohci}: Add Allwinner A733
  usb: ehci-platform: Increase EHCI_MAX_CLKS to 5
  phy: allwinner: sun4i-usb: Add Allwinner A733 support
  arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
  arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host

 .../phy/allwinner,sun50i-a64-usb-phy.yaml     |  24 ++++
 .../devicetree/bindings/usb/generic-ehci.yaml |  17 ++-
 .../devicetree/bindings/usb/generic-ohci.yaml |   5 +-
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |  24 ++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   |  24 ++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |  12 ++
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  |  31 +++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  86 +++++++++++++
 drivers/phy/allwinner/phy-sun4i-usb.c         | 119 +++++++++++++-----
 drivers/usb/host/ehci-platform.c              |   2 +-
 10 files changed, 310 insertions(+), 34 deletions(-)


base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
-- 
2.53.0


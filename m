Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805984;
	b=CYev64KMRZKwbPjZRuZJj7RBweIbomY7j/LC7PETTn8fkZ0ff+8/vW3wIVA1eMHZ8f2L
	 kdYymBTz7mpW121pdoeJSuE+tg2PFTnLduFD94TY2JveVZqNmhpiM71KzDMyNIpJCc4OJ
	 UgE3AuOhUABBLLmvDdzd2qOPO2zfjxkVK1XSIfuh8WWvuSXHhIW/AkFdnV6DoZ7Osq7WB
	 /SHzwypRzoCk5UAtop/7gJQxJzMZN5nN6SUdmPvIfc7BGAOTVtDBHMl5ACdAmjo4vag6G
	 P+WlN4qCxmyaUAP4T8pbo2IVM3UsZEp9oVQXHSZdLmivNNs9Md9LL0j6kmvBADQlPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805984;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o4I1uBn6m93WKvHHfY4kpHedMo/B35C3AZj/8GIXOfg=;
	b=gyvtP0PjjtVNMi3ThOHe+jVAAyafzINeMJ/sGFbeUlfQxyGnXAx5lprnaYHyRPJU452M
	 +sx+8eqQW2vHyimV6PXpsNFoxxrMPshtMt3oJwiolLXXdTeQZFwDxUk/FgOc3rKPM3XhI
	 PzyZQQOlEK7yBLy0R6DANvTbCYAUC97nrqvmzpZUl9PBz2loqn3M3McgiYYR+ZggUbQD0
	 jIzTSTKzjTcl+tvclxTbE8Nni8HH5lEGCefVs8HkwMXkT+MwCQ0SWzRG/IAnQaPk8R9dR
	 Mk8dw9gsyZUNh7+XtkdaD/2/xG3dglRcpbBixD0DGuuNmKQU8M0IemydDCtzhVOT1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="TeXn/jn0";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87396606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 22:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87396606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=TeXn/jn0
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 9724540105;
	Mon, 21 Dec 2026 09:32:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=o4I1uBn6m93WKvHHfY4kpHedMo/B35C3AZj/8GIXOfg=;
	b=TeXn/jn0pCVEIyq60QxTyGbWQZcVIn6uZqRJOy9eK7lAepqqhLIPEulFWcNNqALZAZoh60
	ymE8yTfk1z1ZpfLg1YPjQSkEuxEZHPTL3UmizVkio/O6S65aIUswqA8kur4XiOPLodtzkJ
	OKGgPM81yXJq1pKCVEImFTL3DlanRxVoz1kmDpmL2nMDzQJ1VmIMX/lvOSokqplXp+u7tJ
	eWJ6ArJlxcdDkFiuq61ih07oKMex4CewnyfNjd91HOQuD3YhaRWdR4njbI4Z6CUXJsTZ5r
	P9tbFlgxCYJUuaHCmqum2NvNTceEU6mu0QuKtIDxAouRA1gnZwJXg2DAJogrhg==
X-GPT-Reason: Legitimate technical mail: this is a Linux kernel
	patch series cover letter ("[PATCH v4 0/8] Add Allwinner A733 USB 2.0 host support")
	sent from Alastair D'Silva <alastair@d-silva.org>, an address explicitly
	listed as personal, so no brand/role mismatch applies; the body
	contains real diffstat, base-commit SHA, prerequisite patch-ids
	and lore.kernel.org thread links, with the only cited URL domain
	being kernel.org/lore.kernel.org matching the claimed kernel workflow;
	there is no marketing copy, no urgency or fear tactics, no credential/payment
	request, and no shortener or mismatched link targets (Return-Path/Reply-To
	anomalies not shown).
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 0/8] Add Allwinner A733 USB 2.0 host support
Date: Mon, 21 Dec 2026 09:32:46 +1100
Message-ID: <20261220223254.3478569-1-alastair@d-silva.org>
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

This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
and Radxa Cubie A7A, A7S, and A7Z. USB 3.0 (DWC3, u2phy, ComboPHY) is
left for a separate series.

Expected result: the A733 USB 2.0 PHY, EHCI, and OHCI host controllers
probe without clk_ignore_unused, enable the MSI-Lite2 power domain and
USB1 VBUS regulator where present, and enumerate USB 2.0 devices with
full DMA transfers.

Tested on the Xunlong OrangePi 4 Pro with a USB 2.0 hub and a SanDisk
Ultra Fit flash drive (32.0 MiB/s sequential reads via dd, 32 MiB
bit-exact cmp check, 5/5 ehci1/ohci1 unbind/rebind cycles gating
4400000.power-controller, ahb-usb-sys, bus-msi-lite2, and
mbus-msi-lite2 off and back on cleanly). The Radxa Cubie A7A, A7S, and
A7Z board patches are compile- and dtbs_check-tested from their
published schematics.

Changes since v3 (https://lore.kernel.org/r/20261213013127.3204917-1-alastair@d-silva.org):
- Rebase onto next-20261218 and the A733 AHB clock hierarchy and
  MSI-Lite MBUS power domain series (Chen-Yu Tsai, Rob Herring).
- Drop CLK_AHB_USB_SYS and CLK_MBUS_MSI_LITE2 from the EHCI and OHCI
  bindings and dtsi nodes, and reference power-domains = <&msi_lite2>
  instead.
- Drop the EHCI_MAX_CLKS increase from ehci-platform.c now that A733
  EHCI uses 3 clocks.
- Order clocks before interrupts in the EHCI and OHCI schemas.
- Drop v3 Reviewed-by/Tested-by tags due to the binding and dtsi
  changes.

Changes since v2 (https://lore.kernel.org/r/20261130011623.3475209-1-alastair@d-silva.org):
- Rebase onto Vinicius Pedrosa's A733 USB PHY v4 series (Rob Herring,
  Vinicius Pedrosa).
- Add dedicated allwinner,sun60i-a733-ehci.yaml and
  allwinner,sun60i-a733-ohci.yaml schemas and match them in
  ehci-platform and ohci-platform (Rob Herring).

Changes since v1 (https://lore.kernel.org/r/20261127100808.2292229-1-alastair@d-silva.org):
- Drop CLK_IS_CRITICAL on mbus-msi-lite2 (Daniel Golle).
- Enable USB 2.0 host on Radxa Cubie A7A, A7S, and A7Z.

Prerequisites (on top of linux-next next-20261218):
- Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains
  https://lore.kernel.org/r/20261220222937.3460442-1-alastair@d-silva.org
- arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
  https://lore.kernel.org/r/20261211085430.3084217-1-alastair@d-silva.org
- phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
  https://lore.kernel.org/r/20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com

Alastair D'Silva (8):
  dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
  usb: ehci-platform: Add Allwinner A733 support
  usb: ohci-platform: Add Allwinner A733 support
  arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
  arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host

 .../usb/allwinner,sun60i-a733-ehci.yaml       | 78 +++++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 73 +++++++++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 24 ++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 24 ++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 12 +++
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 23 ++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 78 +++++++++++++++++++
 drivers/usb/host/ehci-platform.c              |  1 +
 drivers/usb/host/ohci-platform.c              |  1 +
 9 files changed, 314 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
prerequisite-patch-id: 99904e61d4debe5d6a485667e0021722e74265d8
prerequisite-patch-id: 9d9e2185035f17c0d300415ace1ee1d757baf484
prerequisite-patch-id: ac57602dd864f2bdc972e2cd6e805b1a750fee9c
prerequisite-patch-id: c4193b9a810324403c9ada701baaef2697ad427d
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 895103383353f1be4278971eeb943220a8b10000
prerequisite-patch-id: 645cfb5a37bea2c6794e52e9219ee146a0d4254c
prerequisite-patch-id: 9bfd06e3bbf0cc03659e71165473ff68e7a940d1
prerequisite-patch-id: d9fd75116ce4f0311c1f34d3423305a579460144
prerequisite-patch-id: d140b14b3e7a281653443aaa07efef2c819bb08f
-- 
2.53.0


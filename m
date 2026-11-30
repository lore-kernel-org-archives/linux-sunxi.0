Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016307;
	b=tbV99rMKzGsjkrcVHy9QvL98dBYi04WWvfFH6G/RD0VlSkwhEr7k+sajxSRjRvJFYCRA
	 BPEpzUikmx67mzqK90jJwuT/Lq1A6DrTQqx3B540kEA80WjDy26dSAVy0EpYW07ou+PpR
	 VgHO8mvOCNoz2fMTKorKFPytSOmUs6Cc6GUL+Unt80x4kQOVmpMxDB+TNQf5wD1K8f62A
	 h1y5kysHUxFa7A32JfNRGVmVw/oUbI+7I/tFKPN1ySBZRteyL65ARJVHPp/qXqRx/gPkx
	 PyLkdewLqmDpTjS5fTcoVbtTkrBf5F6VCzICFp3z54uYQZ5EphkxACLeNmg2djKeUGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016307;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K/fv60v753qiDrhIkuRY3q0RO/Ba3kPx7jpyxLc+uWY=;
	b=xpSeyuZEIv2f5c1pPoQuLAQsvgz5TK8ppHkcFFUQ4yPXRTa2g0N2jVJtdGrwJWqF70nq
	 wbFpgcae9SayD1xQkQ50pjX38Os9jRqPeJwDU8U42Z4jbnTl7xO+EGOynb+g6Hl7OLze1
	 czlh+sfH5gh8Ggx7E/VC4bXXAu4DJHeQqBbXULlNW3rXfO963MIrgBpUVISyI6iuGnKiD
	 izV83x0Lj2lkCtazvuSQFYcXKxjLDBH/J+4u4ZBxSNENqgKu4kGUuqqvs/Q+a0Ns7wtms
	 tJJkQDzPA6pXbIQAPI+2LnsBACm/4ZLK4XbWJD2sZD/lHIVmybRaK1TCLGr4QGY84hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=iXSpAdkL;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F04606A31C;
	Mon, 30 Nov 2026 05:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F04606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=iXSpAdkL
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 741D845857;
	Mon, 30 Nov 2026 16:24:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016298;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K/fv60v753qiDrhIkuRY3q0RO/Ba3kPx7jpyxLc+uWY=;
	b=iXSpAdkLxrP0jeTVldxkWmWfCvcAWUbMnXqiMoRFbH+k6wY98Sax5bhz6RzCmyzR8Qpk5x
	f0hynaDrVsSOLt5crw2SwMn/hPVO/MyD5dYQPExE0yG7Thsbzh8uG2asyiFAkMDdF+RUZP
	5jOxkYIPUW3WPj5MgLxTkgxF2k1p0/NcUCDG4h30MYe9a9gEHAqszmyeBp581SrE1/A1Gb
	/14uabcjESE2hGC86fJWhQoJNuklZ4Q8NiH58H2fpgyibfhcL0R/hJk7i21Lhh8iY94DSr
	bu03kUSBafmTJi0JL+N+BjIpKaVMkF+PwDdfDFDm3oF21j7X5xyWQCkz6mgcEw==
X-GPT-Reason: legitimate; this is a technical patch submission
	related to Linux kernel/device tree development; the sender domain
	(d-silva.org) matches the intended mailbox (alastair@d-silva.org);
	the content describes a specific hardware binding for an Allwinner
	A733 chip which is consistent with professional engineering work;
	the URL domain devicetree.org is a legitimate industry-standard
	domain for this type of technical content.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun60i-a733-combophy: Add binding
Date: Mon, 30 Nov 2026 16:24:42 +1100
Message-ID: <20261130052450.177136-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052450.177136-1-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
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

Add Devicetree binding for the Allwinner A733 (sun60i) Cadence Combo PHY
and register the SerDes subsystem syscon compatible in syscon.yaml.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/mfd/syscon.yaml       |  1 +
 .../phy/allwinner,sun60i-a733-combophy.yaml   | 84 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index 23141dd450bc..172bbba857a2 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -31,6 +31,7 @@ properties:
               - allwinner,sun8i-h3-system-controller
               - allwinner,sun8i-v3s-system-controller
               - allwinner,sun50i-a64-system-controller
+              - allwinner,sun60i-a733-serdes-syscon
               - altr,l3regs
               - altr,sdr-ctl
               - ambarella,cv75-sec-scratchpad
diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
new file mode 100644
index 000000000000..5e6727acb832
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
@@ -0,0 +1,84 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/allwinner,sun60i-a733-combophy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 (sun60i) Cadence Combo PHY
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+
+description: |
+  The Allwinner A733 (sun60i) SoC integrates a Cadence Combo PHY within its
+  SerDes subsystem, supporting PCIe Gen3 (up to 8.0 GT/s).
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-combophy1
+
+  reg:
+    maxItems: 1
+    description: Cadence Combo PHY PMA/PCS analog registers
+
+  allwinner,serdes-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the Allwinner A733 SerDes subsystem syscon
+
+  clocks:
+    items:
+      - description: SerDes PHY clock (100 MHz)
+      - description: SerDes AHB bus clock
+      - description: SerDes MBUS clock
+      - description: Reference oscillator / DCXO clock
+
+  clock-names:
+    items:
+      - const: serdes
+      - const: ahb
+      - const: mbus
+      - const: ref
+
+  resets:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  phy-supply:
+    description: 1.8V SerDes PHY power supply
+
+  "#phy-cells":
+    const: 1
+    description: PHY type (e.g. PHY_TYPE_PCIE from dt-bindings/phy/phy.h)
+
+required:
+  - compatible
+  - reg
+  - allwinner,serdes-syscon
+  - clocks
+  - clock-names
+  - resets
+  - power-domains
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun6i-rtc.h>
+    #include <dt-bindings/power/allwinner,sun60i-a733-pck-600.h>
+
+    phy@6ca0000 {
+        compatible = "allwinner,sun60i-a733-combophy1";
+        reg = <0x06ca0000 0x20000>;
+        clocks = <&ccu 226>, <&ccu 68>, <&ccu 81>, <&rtc CLK_HOSC_SERDES1>;
+        clock-names = "serdes", "ahb", "mbus", "ref";
+        resets = <&ccu 92>;
+        power-domains = <&pck600 PD_PCIE>;
+        phy-supply = <&reg_serdes1v8>;
+        allwinner,serdes-syscon = <&serdes>;
+        #phy-cells = <1>;
+    };
-- 
2.53.0


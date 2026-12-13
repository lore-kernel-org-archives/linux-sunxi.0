Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125506;
	b=GVPyP9Qk1exNWnsaKBpG/TJXJmP1b/xzP5sjAbbKUX6EyVcje0lb+ZuxiNqNHcb4gQ4r
	 92/dNL0befhgj7iMndrvbcVY5m3/PnXiBIbfkljlJGeVIDGFK8pv8K7yFPCOd/2Zy5z/C
	 gHrzq3OXLRvLFWw5oQEkXVGncNpSXEK6W1hZ+yyEhJr46l88DWK9fHQEERI56SJa6F4vN
	 +epSm5cs1r6gx4fcv+qYzcwtqvU0p/PhmQtQ2YxDMlbh3CO16aejz4RbkyQUgecekCDA1
	 1x48bDofxKyhAw5U30G6nmMYubtpNe2zjlucI/JdZ8WHcQ2QJoF+R7zPKgs1G/KCWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125506;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kACoiev3I5xDQcw9L0FSVASObVouHfg7AIY29z9Ne28=;
	b=wis8Bnt0hCgFr+3HYlEoFYODpWIbwtlMHVf5CxK4vMn5DNiBp17miecOSKaVY6itu9II
	 ouNKGGlfhIkQEl9QzaYUsW/HWrfusVFQaxizBpU+wXE249vWfn2AUEmS2RNbPe1NsmMDu
	 7tJmEjWFWBe6nIps5oy7S8nNeD6pQaJQ6DX14+58UBvi3vt7XqD+6QYO5frMF5DqyIN47
	 H7EpBMSHhUSIwJ7CPSkyfesZxEq1PIqF+IJr+0xSAB1lneBGJfkOdK8+dPAvnnbWnnAUs
	 VajxyQOKxQIXLRVWX9j9NIO3Th4ygJWh+63+n7IHBQ63+86xToythrX8+pHL1m84yag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2s799CGw;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B86606A33E
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 01:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B86606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2s799CGw
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 2894A40374;
	Sun, 13 Dec 2026 12:31:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kACoiev3I5xDQcw9L0FSVASObVouHfg7AIY29z9Ne28=;
	b=2s799CGwmIEVyq9mJ2aiFTk0LFZ/w9KC621XeAoKH6CoVDqUPdyszQ5Dfzv0pwokOGK7iT
	9OZYPRa03HApibUDeplUlzxi/w1qArhgwP0n6P9WdClng5gWXN/ndc6W2VCI9AqNB9RNN2
	eE4522IuHhf0+lNtK/V8hspoAtu+/KlFzF4RIzDuv1Dp0E6AXbkVyd7US9UiudfaIdus06
	xu2YP2FpbcAThY10MW9s7JMZeNUsApMCiqlTIUvNPEHAm548ewMssO3ygBJnYVZv5C/D1h
	RDoG8Ah96IRaFgYqLgG6GaL19eL5Igu/zaiMQz9Q690q2KQ73Oee2sisjozkeg==
X-GPT-Reason: legitimate; this is a technical software patch notification
	regarding Linux kernel device tree bindings; the mailbox
	(alastair@d-silva.org) directly matches the From domain
	(alastair@d-silva.org), indicating a personal or business-aligned
	communication; the content is specific, technical, and lacks any
	marketing, urgency, or phishing indicators; the URL domain (devicetree.org)
	is relevant to the technical subject matter.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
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
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Date: Sun, 13 Dec 2026 12:31:20 +1100
Message-ID: <20261213013127.3204917-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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

Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
controllers.

The A733 EHCI controller requires five clocks (USB subsystem AHB,
companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
DMA) and two resets. The OHCI controller requires four clocks and one
reset.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
 2 files changed, 149 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml

diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
new file mode 100644
index 000000000000..44bae0bf1ccd
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
@@ -0,0 +1,77 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 USB EHCI Controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+  - Samuel Holland <samuel@sholland.org>
+
+allOf:
+  - $ref: usb-hcd.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-ehci
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: USB subsystem AHB bus clock
+      - description: Companion OHCI AHB bus clock
+      - description: EHCI AHB bus clock
+      - description: Companion OHCI 12 MHz module clock
+      - description: MSI-Lite2 MBUS DMA clock
+
+  resets:
+    items:
+      - description: Companion OHCI AHB bus reset
+      - description: EHCI AHB bus reset
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    usb@4200000 {
+        compatible = "allwinner,sun60i-a733-ehci";
+        reg = <0x04200000 0x100>;
+        interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
+        clocks = <&ccu CLK_AHB_USB_SYS>,
+                 <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_BUS_EHCI1>,
+                 <&ccu CLK_USB_OHCI1>,
+                 <&ccu CLK_MBUS_MSI_LITE2>;
+        resets = <&ccu RST_BUS_OHCI1>,
+                 <&ccu RST_BUS_EHCI1>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+    };
diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
new file mode 100644
index 000000000000..72c82c89a3f9
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ohci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 USB OHCI Controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+  - Samuel Holland <samuel@sholland.org>
+
+allOf:
+  - $ref: usb-hcd.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-ohci
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: USB subsystem AHB bus clock
+      - description: OHCI AHB bus clock
+      - description: OHCI 12 MHz module clock
+      - description: MSI-Lite2 MBUS DMA clock
+
+  resets:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: usb
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    usb@4200400 {
+        compatible = "allwinner,sun60i-a733-ohci";
+        reg = <0x04200400 0x100>;
+        interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
+        clocks = <&ccu CLK_AHB_USB_SYS>,
+                 <&ccu CLK_BUS_OHCI1>,
+                 <&ccu CLK_USB_OHCI1>,
+                 <&ccu CLK_MBUS_MSI_LITE2>;
+        resets = <&ccu RST_BUS_OHCI1>;
+        phys = <&usbphy 1>;
+        phy-names = "usb";
+    };
-- 
2.53.0


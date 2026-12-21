Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872262;
	b=ewofO7ssRb8pG+L8B7cXbcJBt/FDqbmJrJB0koJdSvQuzUjEq+laF+TRVNgUSUoDrhKt
	 bQjCypaPN94N3cfrz+1SZbh6b1tvQP3iFfwdBlR5EH/CM03jdqK6l+KnPIOzCcPUgn2W5
	 S9RT4xIDucmc19858gppiRhzRSVHVfwNm4xcWEyB/3A4ogII32B3DimgpGtinVwdP+7IZ
	 AGupQpBYgyU3wzR6rzZL0X3pZvJjyf5J2LA3raF9iHrHg89n6mLJqNk0PIJme+iRTnY70
	 rmzqvHSnMUHR+kKfp4AQtEUAg683x5oQY75MjpfQmbIMGgix/Y6L5c7vwWy94ylzprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
	b=eybci8rKaeipmAundGDGq8fxX7DLOt99NuYQJqFWEIFqAIZ5YXzmZ6+yipI3rJ8406IZ
	 473SxT8e5T0NSPY7ssPQShRGIfY8giofnhuw+TzCcxxmIJpP4k3K7IpgG8ZH8DRpiC3Sd
	 t8O7Zam2Fuj2IQiDj+mkTsnX02eqel1+WjMQgMtgIpCrV0YUVX+uv0JcWjvhT92JqMGNo
	 dJb2nvXK+gRUB+gel+e1RyX0EUgEWxrF0dRINa4Zvsb3dVb3fUHlaK99ul0wsLpNsmL2Y
	 51Jhm7C/ckkTleqFtd8/PU/f6Tcu9YU8tx1cIcqxwmoqh4w4K6+3zTyuW9cxFaOuA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPmQNyCb;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAC6606A683
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 16:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPmQNyCb
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6b1afdf5196so1740355eaf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 08:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872261; x=1798477061; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=UPmQNyCbTMhA663nBcoz3QJ5ZenF1RuwUgm08NBFecTDDcX2okFtk6oopGxWMznQ4S
         JzUqsW3ztcoegcA/GQ1DAXP039uHNCefl2u/Z+Oy29f7A5bfuG4sM3GUoUYyGTqAMNUS
         PTS3zaolnfwOkA41g/kAI0stBYt/gUcI3WpWotl7oqzuMl4c5SrTlBulUfb3UW9THqeu
         Ol/dxS7MH6v8sBj40b7b06Gl0l/jO0sqnMSyJTkQ4k2OgH7IfqNdNaWLPXeXNBIndExI
         GudftwNOwrRXsbFxiJ8FqAzN2nXMPU7SdQoxx+AC725EckfcwaqipnO9fAfOIbvirMMz
         ljfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872261; x=1798477061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=riMHR3yIiuWHtx+vnWUv81DXC29KXhpMT6rX8Xe502dTs1+SGXrYvR2z2QUnNWJ4P0
         OShH2uGwNJ9IQ/0q+uNnsqs97cl89F2Ib9WmvtjRbOhi7HXyv795sgTFS9Ex8zwFtYdd
         UcNQXETzfqI/luy1D8/IrTz7VJu5t68r9XlgsxuQ5AO0Xj4AASg+EIx3DryxefKZiiBd
         71nmiaG2d/6yTX/oOM7Arb1NzSLEmqhHvZznH84qvLCRuZP4znbxGleQIDSHs2DfMIuS
         CV/HcVSacYC47nK54b7iEcNO6xwYYPB6UMM73csaZjhc5yT15WTglhVlgqiafn8pojah
         tbLQ==
X-Forwarded-Encrypted: i=1; AL+hErHevbNwcsjpKn5rfsiL6WCB+zrRM5JkHnrZeEVFqk2uC4xEdv0Ma1tuJO2WgQA5dN17qafkpafsFIyuUw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1u+drYrYBZgghM8TmUxS0mSPpRnmGcdKfyAxy0ItazsxDBXi7
	SV4tk/9nouq3jyIXHim4foqMqdOt1Y6mwKhfUWJCkNQBJaMT3bHy+H0T
X-Gm-Gg: AZFdTZdM2Y6yIx1o1x946/SMptAkdi0uLGAFjKKga7SiljHKKDikY0jviL1ZakZALHy
	OlbUfoPQjE1jiNyTP78+xDlXkrOzwhE+AK9AfCAiT94YBbwaxvezyr4CBLcai2mTjjKync3Tfvh
	fk2DNVt3lpW+S4IdXCuYLGXrZqsSUBT4J15RVsO+7mGsOnQln9SSOY35CA+E6sTxC0yMRrLPaFu
	D0gbb/4G8IhrSexe6lhcfwG55+P41YWXHvZjD3Gob501oJM26/wwPmaQbxlEzT42aQ86axfHVJh
	IG4we6Qex7zjD0iLS+gJ6sVRgXtlrHOXxRJMUvLkQjgClA+xaDZfmWWQBT1zJ7HhrOnnvzQusJZ
	DRo2SaKS8RWblM0nRPNsqWhIoP5fimu6yBqo0Udi0wDkPjoRSzUra/MLEmU/CIIN67ANgJfJEJ8
	CS394lygY0jHN9Enfiz03u2R/zyjnNhQM5lt1WEkGp4sWNSqhlP0zWRRVXrH0whuLrCtOpUEyR/
	AglbHV6sNgB4dQ7HQPDbiRGzowH3g8W0yQqdunDm4h+2x0elCUGjsLNm1gI05fNHsVZkC0NcB+v
	Qi22Z0rh4bNbBjOBhf3g9HQ0wzQ0KuLQ2DtDbjKtoc2mq1WzuPj/Zhgt+inlr0ezht3sVvg1JNo
	YtV/2h+GL+pbE
X-Received: by 2002:a05:6820:1356:b0:721:7aa6:b09b with SMTP id 006d021491bc7-72ee187ed33mr5557397eaf.61.1797872261448;
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 1/7] dt-bindings: mailbox: Add Allwinner A523 message box
Date: Mon, 21 Dec 2026 10:56:55 -0600
Message-ID: <20261221165702.2096171-2-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) message box connects the
Cortex-A55 host with the HiFi4 DSP, the CPUS power management core and
the XuanTie E906 RISC-V core. Each processor has its own register bank.
A sender writes a message into the receiving processor's bank, and a
channel has an 8-entry FIFO in each direction.

The host bank has 12 channels, four for each remote processor. The
binding lists all four banks, since the host writes to and reads the
FIFO status of the remote banks, and lists the bank interrupts in the
same order: the host bank read interrupt and the write interrupts of
the three remote banks, which every A523 has. Each bank has its own bus
clock and reset, and an unclocked bank drops writes, so all four are
described.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop allwinner,tx-done-irq: it only chose how the driver detects TX
  done, on hardware every A523 has (Krzysztof, Sashiko)
- The description covers only the hardware: the text on how the host
  side uses the banks and the channels it exposes is removed

Changes in v3:
- One compatible, allwinner,sun55i-a523-msgbox: the A523, A527 and T527
  are the same die; the A733 entry is dropped
- reg, clocks and resets list all four banks in a fixed order, with
  clock-names and reset-names: every bank has its own bus clock and
  reset
- interrupts and interrupt-names are a fixed list (arm, dsp, cpus, rv),
  all four required: every A523 has the four lines, and
  allwinner,tx-done-irq only selects how TX done is detected. This
  answers the v1 question of how an interrupt can be optional; no
  free-form text (Krzysztof)
- Remote bank interrupts in the example corrected to SPI 181/174/205
  (T527 manual, Table 2-15; checked on the board)
- reg: the DSP and CPUS bank addresses were swapped in v2
  (0x07120000 is the DSP bank, 0x07094000 the CPUS bank)
- Add allwinner,tx-done-irq
- Description rewritten to describe the hardware; "schema" dropped from
  the subject (Krzysztof)
- Samuel Holland dropped from the maintainers
---
 .../mailbox/allwinner,sun55i-a523-msgbox.yaml | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
new file mode 100644
index 000000000000..f661f701394f
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
@@ -0,0 +1,136 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/allwinner,sun55i-a523-msgbox.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 Message Box
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The message box on the Allwinner A523, A527 and T527 (sun55i) SoCs links
+  four processors - the Cortex-A55 cluster, the HiFi4 DSP, the CPUS power
+  management core and the XuanTie E906 RISC-V core. Each processor has its
+  own register bank holding 8-entry receive FIFOs, four for each of the
+  other three processors, and a sender writes into the receiver's bank.
+  Each bank has its own bus clock and reset, and writes to a bank whose
+  clock is off are lost. A bank's read interrupt goes to the processor that
+  owns it; its write interrupt, raised while the FIFO has room, goes to the
+  sender on a separate line.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-msgbox
+
+  reg:
+    items:
+      - description: Cortex-A55 host bank
+      - description: HiFi4 DSP bank
+      - description: CPUS bank
+      - description: XuanTie RISC-V bank
+
+  reg-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  clocks:
+    items:
+      - description: Cortex-A55 host bank bus clock
+      - description: HiFi4 DSP bank bus clock
+      - description: CPUS bank bus clock
+      - description: XuanTie RISC-V bank bus clock
+
+  clock-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  resets:
+    items:
+      - description: Cortex-A55 host bank reset
+      - description: HiFi4 DSP bank reset
+      - description: CPUS bank reset
+      - description: XuanTie RISC-V bank reset
+
+  reset-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  interrupts:
+    items:
+      - description: Cortex-A55 bank read interrupt, messages for the host
+      - description: HiFi4 DSP bank write interrupt for the host
+      - description: CPUS bank write interrupt for the host
+      - description: XuanTie RISC-V bank write interrupt for the host
+
+  interrupt-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  '#mbox-cells':
+    const: 1
+    description:
+      Host channel number. Channels 0-3 reach the CPUS, 4-7 the DSP and
+      8-11 the RISC-V core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - '#mbox-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-r-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun55i-a523-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-r-ccu.h>
+
+    mailbox@3003000 {
+        compatible = "allwinner,sun55i-a523-msgbox";
+        reg = <0x03003000 0x1000>,
+              <0x07120000 0x1000>,
+              <0x07094000 0x1000>,
+              <0x07136000 0x1000>;
+        reg-names = "arm", "dsp", "cpus", "rv";
+        clocks = <&ccu CLK_BUS_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu CLK_BUS_R_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+        clock-names = "arm", "dsp", "cpus", "rv";
+        resets = <&ccu RST_BUS_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu RST_BUS_R_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+        reset-names = "arm", "dsp", "cpus", "rv";
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "arm", "dsp", "cpus", "rv";
+        #mbox-cells = <1>;
+    };
-- 
2.53.0


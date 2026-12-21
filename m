Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872266;
	b=2DFSEeXXP9g2CPbi3cq9Q3kGhx0me2cpOsYD5z5/aOluPjkPspEeJLLSIHqMgzZ6reuZ
	 49cmEJgA+IT/nsF3nIC9hMoce3TjGboc2yje3Q8O3JHADQeaTlST2npY0o75791c1Uqni
	 J057wwlrHU7atCyfWTE9owPFItZG5J+FgW1xaQuK6bwWZA/WRt/lpGNKsbKEk/SgPzfwI
	 KIHbCepG6vFuZ8nru+u2OcTfqsg1HdXvliXYamiJkBV3NdUHhVuhO8V2mxzohFbYgMmOe
	 0YgQdKqeMVrBt/c5bFdoDn4HtBTaN4agipqUeY+MquXajLop25ddQYPAJBstr92iXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
	b=hsKcrzVncP9LcBeb7BSXNHvVNyDPzb0ZCjLhTdCxxt258XuudpQOveWXF/WOpi3SKk44
	 3bE1miCsXXCJYnI7iVsj1FfIu8Kg0AHcfuONN2ytG3zR+F8ckuDQb4W91uC9zaVNUFmQe
	 dwkEKRbARVQ86IzL6YhwiiwwjJ3X0kLVZVug1AppfPoBGYQZT5SJv4MGdAf2SpDt18TB9
	 dHnesz0rFlVMp02Uu5ZiWaIEcdTuGzC3OuJvQkQIbjW1X+cl5dyXNk3TrlweU94tJfVdz
	 wb4Xg7S91wDL+D2vDwHbN4qmhUdZzY/4v+smvumm89CEvz9G1NoG9UwmHBxOmy6uImw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFRXwrA;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23E4606A682
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23E4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFRXwrA
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-734e9f2ab98so607139eaf.3
        for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872265; x=1798477065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=nFFRXwrAA2SI72DZMorovwrwpriBdTYvemhkwvFPpFZYjOXmSuwVVdvtD5jJUSXeox
         tH59CjlgXP3k+syNBnJJCQcNmvHox1NeurVRbLAbKHLWq6tYP0zW3NSK8EF1Rpkw9+GS
         eENO4mKf+9y41KwBeOxeX/G5KDF6TlzQn9GEQfmWdhFGubrCGr0AHL3KauN6sYsQAruN
         mI8fEC3AHqOhNhQR3PMJyg13dUbP3Fnzh//ztwp33gY9y0k+uYQl/m5/DMVqD0E6QWGA
         Rb+2UfhuaFxn5/GYuAVRMBG9GmPiIt1ekbNUNiAhXQ0m1VIhu8IdQhqA65qY/jKRy/Zq
         VHlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872265; x=1798477065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=1aV0/8Y1DNkLIZtZ3UJYR+IBVtAtp07NihnDgVCBj1u3AciHyF3rn7uUDI0ZD3Tafe
         VpNIIon2A5VqIVBQ9jvtQMWYWZkDtdEGUxS1ePo311uVK7kFZRCB6y36ox1+NEoq3l3C
         LFEsDMS95x/J6M66upmaL+gvZ6SNfZ/sMx/fP0aNqXDurpOTDhP130MAroKEMA7BA1b2
         6C3uPNTDmvmOZ8w7ckhI5CGYHQjWehttszF10g3+JnnpUv7jXY6E1nqOaVlMskF/Lxm6
         iEJy8zFoyBhL/TMjIEAzBfyVU6yOlJL0OoHR9BnN5j/i9XrvhNV4TGViHKRfhwp5IdSJ
         /KNQ==
X-Forwarded-Encrypted: i=1; AL+hErFl4zCXENVBCS8ovyfEOUlq30Wy50ILqEn8Yr0ZqyHWAt7yNQ5hGahti2AG+zPBLVjnST8PTTg+y29jgw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqhJdzhmiHk4szGhbV8C+qN1sCVBdi9RGO2VMjTd6Oah0yvWly
	kNwxYKa+hahuiXJOGi151umB9sVp+StYU18E4Mao1MZtMcKpTQ45W3an
X-Gm-Gg: AZFdTZdYXZt4hT58fCnG6JxHw6n8rUIS+BZCVfrhFxoH9yT7tQddMIP0wiDyDDbbdeo
	bJ8GAaI5LRRD1/KyFuej/jv6w4eu3Zw5DfqgHNGM2itYNqtf7+9UxwRAmJT8LLxgyXHXzm+KEdi
	5h7KjrY6iBgK9zhW5LJZAryEmus+5tqC8H8Bt9cHV8fxS3mzJE5S9niqd9E2Qid9yRY5YF0tUBk
	6WIS/hJhacOv77JKb3qGhb+YHAJa7fBNP5nsGfW1qVncVOz1aRTp450QhUol6PRF4MCL61AP95h
	0+Fuu3XD097Dk6U8sFccaxP2AiAJ+C7rjI9HDsQxeIcpDYOV+v2VC5WA05Jn8Fv8mOm231FC6lX
	ox7Da6w75q8iZtduktDyGzRHMJHxj2ZZAdvaNlgFBfnS3lpzKTVhi2Q1lEHxTamMPls7MUewnY/
	WpoOG8db9XISU6+KAROFs3bmkEft9ZPUjdJK3Zr5ynkK6xWdTmBxCRtJNTt/n08YmFrkPDv7tw5
	JA2CBQO2SB7Xi4N8vQfpCyBj6yf/KMbuuvkIfWCvFpP+o3gJAOmCzM63tN/dll5+r8CVDbbJDse
	tiERtlayd+jLHl1O9bmeFWWuU4JHL5ZXc9IkWnW1CjfSRIv8V8nJFhJcKZvY8y1jsGQctXj1uZy
	6tqvsynt4vFsv
X-Received: by 2002:a4a:ec41:0:b0:717:da:ba40 with SMTP id 006d021491bc7-72ec6a37acbmr5172847eaf.26.1797872264825;
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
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
Subject: [PATCH v4 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 10:56:57 -0600
Message-ID: <20261221165702.2096171-4-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) contain a T-Head XuanTie E906
RISC-V core. It runs from a dedicated 256 KiB SRAM and can use a second
256 KiB SRAM and DRAM; a bit in a PRCM remap register shares a further
512 KiB SRAM (SRAM A3_2) with its subsystem. Its reset vector is set in
its configuration block.

Describe the configuration block, both SRAMs and the remap register,
the bus, core and SRAM clocks, the configuration, core, SRAM and debug
resets, the RISC-V and SRAM power domains, one message box channel and
the reserved memory regions (a pool for virtio, DRAM for firmware, a
trace buffer).

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop the crash interrupt: the A523 has no line for it. Reported on v2
  too; v3 did not remove it (Krzysztof)
- memory-region: the description says why the regions depend on the
  firmware, not on the SoC, and so why the property is optional and
  only the virtio pool is required when it is present. Firmware that
  runs only from the two SRAMs and does not use virtio needs none, and
  firmware without a trace buffer needs no trace region. v2 and v3 did
  not say it (Krzysztof). It also says which layouts are not supported
- memory-region-names requires memory-region
- mboxes: the description says when it is needed

Changes in v3:
- File renamed to allwinner,sun55i-a523-rproc.yaml to match the
  compatible
- reg and reg-names are a fixed list of four (cfg, sram-a3-0,
  sram-a3-1, remap), all required (Krzysztof); the SRAMs are named as
  in the T527 manual (SRAMA3_0, SRAMA3_1); the description says the
  remap bit shares SRAM A3_2, not SRAM space 1
- clocks and resets are fixed lists, no minItems (Krzysztof); add the
  debug reset. The msgbox and parent clocks and the msgbox reset are
  dropped: they belong to the message box node
- Add the RISC-V and SRAM power domains
- One message box channel; mbox-names dropped. mboxes is optional: a
  user can drive the message box from userspace (UIO) instead
- The crash interrupt description says the A523 has no dedicated line
  for it; it is the only interrupt, so no interrupt-names
- memory-region[0] is a shared-dma-pool; the example has the memory
  regions
- "schema" dropped from the subject (Krzysztof)
- Jernej Skrabec and Samuel Holland dropped from the maintainers; the
  MAINTAINERS entry moves to the driver patch
---
 .../allwinner,sun55i-a523-rproc.yaml          | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
new file mode 100644
index 000000000000..372665b3aab7
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
@@ -0,0 +1,152 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/allwinner,sun55i-a523-rproc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 XuanTie E906 RISC-V Remote Processor
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The Allwinner A523, A527 and T527 (sun55i) SoCs contain a T-Head XuanTie
+  E906 RISC-V core next to the Cortex-A55 cluster. The core runs from a
+  dedicated 256 KiB SRAM, can also use a second 256 KiB SRAM and DRAM,
+  and a remap register shared with the HiFi4 DSP shares a further 512 KiB
+  SRAM (SRAM A3_2) with the core's subsystem. Its reset vector is set in a
+  register of its configuration block, and it exchanges notifications with
+  the Cortex-A55 host through the message box.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-rproc
+
+  reg:
+    items:
+      - description: Configuration block, including the boot address register
+      - description: SRAM A3_0, the core's dedicated SRAM space 0
+      - description: SRAM A3_1, the core's SRAM space 1
+      - description: SRAM remap control register
+
+  reg-names:
+    items:
+      - const: cfg
+      - const: sram-a3-0
+      - const: sram-a3-1
+      - const: remap
+
+  clocks:
+    items:
+      - description: Configuration block bus clock
+      - description: RISC-V core clock
+      - description: MCU public SRAM bus clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: core
+      - const: sram
+
+  resets:
+    items:
+      - description: Configuration block reset
+      - description: RISC-V core reset
+      - description: MCU public SRAM reset
+      - description: RISC-V debug module reset
+
+  reset-names:
+    items:
+      - const: cfg
+      - const: core
+      - const: sram
+      - const: debug
+
+  mboxes:
+    description:
+      Message box channel to the RISC-V core. Each channel has a FIFO in
+      each direction, so it carries notifications both ways. Required only
+      when exchanging notifications with the host.
+    maxItems: 1
+
+  firmware-name:
+    maxItems: 1
+
+  memory-region:
+    description:
+      Reserved memory shared with the E906. Which regions are needed
+      depends on the firmware, not on the SoC; firmware that runs only from
+      the two SRAMs and does not use virtio needs none. When the property is
+      present, the first region is always the virtio vring and buffer pool,
+      a shared-dma-pool, in DRAM or in one of the E906 SRAMs. A region for
+      firmware code and data in DRAM, and then a trace buffer, may follow
+      in that order. Firmware with a DRAM region or a trace buffer but no
+      virtio pool is not supported.
+    minItems: 1
+    items:
+      - description: Virtio vring and buffer pool, a shared-dma-pool
+      - description: Firmware code and data in DRAM
+      - description: Trace buffer
+
+  memory-region-names:
+    minItems: 1
+    items:
+      - const: vram
+      - const: dram
+      - const: trace
+
+  power-domains:
+    items:
+      - description: RISC-V core power domain
+      - description: SRAM power domain
+
+  power-domain-names:
+    items:
+      - const: riscv
+      - const: sram
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - power-domains
+  - power-domain-names
+
+dependencies:
+  memory-region-names: [ memory-region ]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/power/allwinner,sun55i-a523-ppu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+
+    remoteproc@7130000 {
+        compatible = "allwinner,sun55i-a523-rproc";
+        reg = <0x07130000 0x1000>,
+              <0x07280000 0x40000>,
+              <0x072c0000 0x40000>,
+              <0x07010364 0x4>;
+        reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+        clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu CLK_MCU_RISCV>,
+                 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+        clock-names = "bus", "core", "sram";
+        resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+                 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+        reset-names = "cfg", "core", "sram", "debug";
+        power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+        power-domain-names = "riscv", "sram";
+        mboxes = <&msgbox 9>;
+        memory-region = <&riscv_vram>, <&riscv_dram>;
+        memory-region-names = "vram", "dram";
+        firmware-name = "riscv-firmware.elf";
+    };
-- 
2.53.0


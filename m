Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712357;
	b=af+005pPwH/Z5mnw/wqUzPCRA4CqXmuufOydouE2bwCouOzuJ6Cg/59G0Sp1UTEXzua0
	 55GsVt2ermFNojdHJLtt7gdK+0zKvWxLF/5yN6NqXXNzugpi/ny9heXOInT02rOvmLqzC
	 sMxUTu72/19hBo/hoMOOqCJLsMtvM6QWIQGoZWYbqMMC+SM9oFDPO2o6wN/ffa7WfxAtK
	 sUvBIhT7a0i8eEdJBcQwcVWZKfHaAId90VfQ5zSwlEWim3zW9XUkySqfcGOS8pu8o+Mzm
	 MIie1FEoCPKb/JGMjwg7WQdgIMSEpkOFrC/q1UmmLD0+65HC3J1d/VzHV6CXt/1RxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
	b=UvuP63TN2bEtiqayJC+HyWTzOFvI2ldvcIi3Ou3O1zeYLNeVEfBFhnWc4xKFwQjXy98M
	 UJu1R6FDkVDOMvcEwIDUfY3dWn7kZ1gkTenAFXh2F8mojhuM8jH3SYZ8SL078IiCKgaXl
	 XbKyYkn/DP/2bFQPxs9VCg8XRnNKlep+vcjLB362zu0/S0cgx4BNXNEm5PhzQ4l1PLFXG
	 fws0QHYKIUuvt48P6/UmMCb5RYHTHlYitc8x+KRtRlsaucVwL0c69E+qSA79OKIy1rBsN
	 iHpadLKVhKyUaOTFrI2NcIyiQQ5OEuGMfxXIm+1yUwf7Ky7o3dlsinTJZiynFkPKwqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/3MXq1F";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF10606A682
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF10606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/3MXq1F
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25534955e9.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712355; x=1798317155; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=C/3MXq1Fe/F/M2uhgbYB4Zyoy96Q7knQr9kMIGK9FplSIXzFDupAZr54i9TnkLs0zK
         BV7tNuasR/RDKvWTRfcmdtWeftO2KJnM9nprRpHngR9MPukO21tiS9IHqcIN0VPdxoND
         KweE9RgvptJzNY+AsgqrDVb9lui0hyJ5inwlpml0TXaPDJFz/yFEcTjvqakh/nNzWkF9
         t3Sf45Hcgh8Lv6pE29RAW/QeC64QKFXiAteIWCVrzoRs4ltpZMtShudxvTdxS5+npj1r
         shVo0sKUXttsUsAO1bqbi9qy2W/skCXmd4vpn5fdT+6f8P92Oe4yOV1Uz054Mbc68Oca
         XuCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712355; x=1798317155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=fMM/CRqV40Jhgqb1VweGEGaFuIHxC/W9lN59OtgKs2ycnCVpDCbvo+v9twOy4tIG21
         lcQc1qP7wVqTvVx+e/MJMLk0dCoS8lWrG0DKfIIxfd5oeR4CMgVi95wAeNGQ7MQx674a
         gYYxnD7KDaXmCV5cpyYiVXjZFV8rqv0qywpZrhtzAGXpdL3jPdYB7fcjQ6yHQFrH1Xvg
         WPlUT/9Dhp0h7C5QbpdW+SpG91ciiyDtiz5iLsWau2jw1XhISHpW1iy5lpLq7SSVDOSL
         /94kLAQZRuXA3SCLo8KxPHiUqs86OdXvJJVtaH0PHTaODLpynxtlZX+HSV+aSFDtBC5o
         0fxw==
X-Forwarded-Encrypted: i=1; AL+hErEPcuIPat6GeJKHTA6kal08QTOCZwGiDf8hQnYL308n8W90E8z2ve9fmVZfwt5XJRvCBzio2NUuOfXJig==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZjWn1fZdsvoKMiHmR75U7RVnguoPNdg+wyiJtzyjC0eUtz84f
	twxCqLI0WIGTMrz7HEDpRmAHYbcr7x6g/WSTyUD4xua6q9r9U9Sxtgws
X-Gm-Gg: AZFdTZdsgg0GiGj/te/X5wVoO694fbLRXaKswRzFS1OgyZD1zglDxGaACaRcKGcxsRb
	M4sX8/uKDkGcCTom4ynzhVixUQMLhcvCObBENA6MzeHA/vG3k2b7BiDuy9rikOfcCVrrO+RIoxx
	soSgAGY1uSVaM1K+NvyCbYkswGnJ/3r95xmypklK7+RyYmvi2mj/Lt/90juzUks8OajzPh1A/05
	3zjk8F5OIEKXxmP1LQ6bzR+1HmJCM0dqpNJGPBER07F0RG3/sXXs+fJJ5hYb0+jCPWQIW3P1tqD
	sn8paWsr8/UJ0tTS41RnsHL+miqGZHLyDP6XcFjYN1kiA3775IslWrHEtsvSuKdSt4sv/rPho06
	w0oLo08jUJXJ3rsmTbfL1DDB02oAj2KBLmGpcaugBtHlrpQkEjPGtWl60ylU8Y5EsROh5xwVP97
	KS5bTrSBe5QQ1puLGi7SVlDD1aAij93M+QggfgrAbuJ0OUHNO4vz4wUsRxCFEmlC7QYNesRriuM
	hTZP+jJa6onPir8ks1wYfgTLWc2xvW0CPpCivvxcuosmSydWb3O4mZXSTTKxAdyJsUYDqXx3CcO
	QBCOrjoTk07tKwA1vJxHKvQnNLUgtjyzzTZkKsnZo3b7s2LENhSk7ggawf9iQz629cAfC903oIs
	8hK9caheqvbSY1Xwu9/W2v+FCI6e2OAq2D3/hTRhbGPc=
X-Received: by 2002:a05:600c:474e:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdb254e359mr48938425e9.17.1797712354882;
        Sat, 19 Dec 2026 12:32:34 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Date: Sat, 19 Dec 2026 21:32:04 +0100
Message-ID: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
own playback and capture FIFOs, serviced by the DMA controller, two DACs
feeding a stereo headphone amplifier and a mono line output, and two ADCs
with differential microphone inputs.

Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The line
output can be wired single-ended or as a differential pair, which is
described by a property.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
new file mode 100644
index 0000000000000..a4e0aa56a3eb5
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A100 Audio Codec
+
+maintainers:
+  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
+
+description:
+  The audio codec embedded in the Allwinner A100 and A133 SoCs. It contains
+  the playback and capture FIFOs as well as two DACs, two ADCs, a headphone
+  amplifier, a line output and two microphone inputs.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun50i-a100-codec
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: DAC module clock
+      - description: ADC module clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: dac
+      - const: adc
+
+  resets:
+    maxItems: 1
+
+  dmas:
+    items:
+      - description: RX DMA channel
+      - description: TX DMA channel
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+  "#sound-dai-cells":
+    const: 1
+    description:
+      The cell selects the DAI, 0 for the FIFO interface and 1 for the
+      analog codec.
+
+  avcc-supply:
+    description: Analog supply
+
+  cpvin-supply:
+    description: Headphone amplifier charge pump supply
+
+  allwinner,lineout-differential:
+    type: boolean
+    description:
+      The line output is wired as a differential pair (LINEOUTLP and
+      LINEOUTLN) instead of single-ended.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - dmas
+  - dma-names
+  - "#sound-dai-cells"
+  - avcc-supply
+  - cpvin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun50i-a100-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun50i-a100-ccu.h>
+
+    codec: codec@5096000 {
+        compatible = "allwinner,sun50i-a100-codec";
+        reg = <0x05096000 0x330>;
+        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+                 <&ccu CLK_AUDIO_DAC>,
+                 <&ccu CLK_AUDIO_ADC>;
+        clock-names = "bus", "dac", "adc";
+        resets = <&ccu RST_BUS_AUDIO_CODEC>;
+        dmas = <&dma 7>, <&dma 7>;
+        dma-names = "rx", "tx";
+        #sound-dai-cells = <1>;
+        avcc-supply = <&reg_aldo1>;
+        cpvin-supply = <&reg_eldo1>;
+    };
+
+    sound {
+        compatible = "simple-audio-card";
+        simple-audio-card,name = "sun50i-a100-audio";
+        simple-audio-card,widgets = "Headphone", "Headphone Jack";
+        simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+                                    "Headphone Jack", "HPOUTR";
+
+        simple-audio-card,cpu {
+            sound-dai = <&codec 0>;
+        };
+
+        simple-audio-card,codec {
+            sound-dai = <&codec 1>;
+        };
+    };
+...
-- 
2.56.1


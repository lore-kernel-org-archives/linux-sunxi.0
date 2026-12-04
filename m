Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381017;
	b=WGRTHHHK99DtKK6STQVqKIhjYFMW98e16Jx8/EZ78zQ0k20ETxX1FgYAK51WE8VgMt6Y
	 zNHOMdEWVNXsMt1x3foiX3ECFv5ecVFaWIzB2eb4kG+SC7R6qLqRTdnKpSFNKgB1DFmAf
	 Cwke+IBEZtBilLJWOS4MFg7RWrVsScVEKhQcDkRlIva61l0MwZM8/4OI9GoYGd1seuPd0
	 nBPcEpj5dmTVnRCbQEIpMkDssL4o/Fx/QEEMYUuPueRHqqgV0d9ku6ZJd8mduUYgO/1wB
	 +QS4iyNxYeFXhYf0BBs7DxDFNIlAd/mt6QCAwCdyTxyhY4Hc5kOSdjKkniApaQNOFyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
	b=O/yBYI6etTSvxy1ih+VB20K9mM3sVYXZob0OUiGFWIwgA+Y3eY0KJjLkDzxsqVOdWAUw
	 DulQhC2jpCDdFiL44vEMslfVco6o3fUxIcPD/IFWGeTey5lC1CnKoOhL3fW8tmR3mqk9F
	 /mvFcwW/QVjCAV3m8lqgvbCVThP4Q/9wu7rMqnhoDBfd3jcHNreNWmHWTUoCVzpFhAe2l
	 bozh9m4AX+t50QFCdi3HGAKVeWpgSunYKBv+1YbufeYHOC51r/5mBYH2BKZ4pgFyz7I+H
	 BLA9nFn1Y1PXkfZxGEvSvbELZSDD9GZoIPRBwmIh5J9GDEtNAcIq2p5JOEgwjzWUB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rt+PSboM;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E48606A685
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E48606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rt+PSboM
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso590900a12.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381016; x=1796985816; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
        b=Rt+PSboMUkN2aJBoxikuS75QMklws9Czswv5byL3Vx11eAiNCl9nYzbWRIR7nPHNv9
         UYmpw3Oy2i7lbbqrq2XIcE51FRsuYwIjJ/vVVK79q48wPFls226sPM3OaQuIMY4EFUlk
         k+2oUFnBiBl/SJvmIxn/jp2woqdYftj3+AGojcodOwzd5cqVpMeDhlRb9wnKiKln7/lt
         gGmO7p6eLeR9MdsRwLlbKYXpI5aQRQAL35nHpsj1tGDkSW6o0rYFLE5sIU70uDfpMV6r
         nPYnROLDrpxD++6SUAJio+GUakKBVfSlXqUZixUxeXnG/v/0TCwXPyuguBMZZQXlr9xP
         SoeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381016; x=1796985816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
        b=ll07gQfcpGEE6WIPoobLHx88GesstgMFqPONHLpUBB8FGomEWfIp+HTtvuFk5XvHQw
         yvL2KMRmKaFVLZnEIgSKAAK1CrNa/FFDq/04ftS++DVxktucnW7gkbiti7G/bnRuXGiT
         3isi/hJtQoWKV9FtqS/E73SgVrK3OVOY5cgCzLFGxrCv1d4hiCO+F9ZubWqexn/j7d2E
         dZ8AHSg6J/9XVf2mA4J5F8MbtxkNISq7+yQL7k8HcEGqtMZM+EH8E8mjVHaeMIirRSy5
         K0HDKIVt2pWUIA+51I5OS+U+stgW7ESPoiQ+nG8fuMSh+H4CCUyp4Jo6Sw8lIbqhxJhy
         vXeQ==
X-Forwarded-Encrypted: i=1; AL+hErEqV380CJOTJbcRzZZSMV53eABqWL78uKXFTAw30IpQcxiIoOqsLJkqtcNd77Sca/XBCG5WNw+suxZVlA==@lists.linux.dev
X-Gm-Message-State: APuU4Z92JJfB+Z/WMoXfQV6H018FKY73ve8Cr3Ln3jCgvco3wp3hMyy1
	+3+HjMsJdtZUxYmlQbP8Faf7yVTI8iG+2SXbMesprZkETWIDCkeUIJew
X-Gm-Gg: AZFdTZcFUL1D76hSns/6sgahDyWgU/zthngpMo2IeUUqyCa96/xFmFBycsvxeFBl45a
	ZoLAql/pa1n6GMVdGMsu3HE8bAqsDIxvSh2PMUFQpa5MmgTWNWir9qggPguPXKqHjYGlYKcIvwk
	J2WKEi+6/C4aZqL6AYNKco3ASNrXROhU2TinTmPMnxM9zVXYG3MqMpCdUWjPhKuTw4EeQzdhqzj
	/B01TKcP2rd2bVE1r/mFAbzKw2+gqiE2e1uVO59ibpXsGjp5kAD1uxAYavvkL8JSQ+nRwXiyEd4
	lwxgrhCEYQaCMjl8g6zxCN2J1jFZ9tGK9ka0LEbXTJbbLFUrewaKHs7ZrC1kS2xMpDRNZv0gZIc
	HxXWkBfk838xMKWCUDpvU1QV60P+FsfPbHvfrOBdEqxp5nJQvaoe/X7ZaakJBOr1jB4CtK4syZY
	C+wcYwTrJqGZo0ZDkPMlk4Poyq69z0xi0CkTQjmkPc6EL518uejD6uwBBdt9RwGmYAwI9vzZtAx
	VtsTs7uBSTkJNmGQuAwSPEsLK6aFLG29KQy6UpeFGYytOvtVIP8zQfZuM5GSECemghyZ+Re
X-Received: by 2002:a05:6a21:888e:b0:3dd:a197:ede6 with SMTP id adf61e73a8af0-41562918c07mr1538128637.53.1796381016407;
        Fri, 04 Dec 2026 02:43:36 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:35 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1 controllers
Date: Fri,  4 Dec 2026 18:43:02 +0800
Message-ID: <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 has two thermal controllers built from the same register block,
but they are wired differently and are not interchangeable in the device
tree, so they need separate compatibles:

  * THS0 has a single sensor (DRAM) and is addressed without a sensor
    index, i.e. #thermal-sensor-cells = <0>. It uses CLK_GPADC0 and its
    own interrupt.
  * THS1 has four sensors (big CPU cluster, little CPU cluster, GPU and
    NPU) that are addressed by index, i.e. #thermal-sensor-cells = <1>.
    It uses CLK_GPADC1 and its own interrupt.

A single compatible cannot describe both: #thermal-sensor-cells differs
between them, and the driver also needs the sensor count to tell which
calibration fields in the eFuse belong to which controller.

Both controllers share the bus clock and the reset line, and both take
their calibration data from the same two nvmem cells.

The calibration data for both thermal controllers (THS0, THS1) is split
across two nvmem cells at different offsets, requiring the two cells
to be read and merged. To maintain backward compatibility, the name of
the old cell remains "calibration" and the new cell is named
"calibration-second-part".

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
index 3e61689f6..792081af5 100644
--- a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
+++ b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
@@ -24,6 +24,8 @@ properties:
       - allwinner,sun50i-h5-ths
       - allwinner,sun50i-h6-ths
       - allwinner,sun50i-h616-ths
+      - allwinner,sun55i-a523-ths0
+      - allwinner,sun55i-a523-ths1
 
   clocks:
     minItems: 1
@@ -47,11 +49,16 @@ properties:
     maxItems: 1
 
   nvmem-cells:
-    maxItems: 1
-    description: Calibration data for thermal sensors
+    minItems: 1
+    items:
+      - description: Calibration data for thermal sensors
+      - description: Additional cell in case of separate calibration data
 
   nvmem-cell-names:
-    const: calibration
+    minItems: 1
+    items:
+      - const: calibration
+      - const: calibration-second-part
 
   allwinner,sram:
     maxItems: 1
@@ -107,6 +114,7 @@ allOf:
             enum:
               - allwinner,sun8i-h3-ths
               - allwinner,sun20i-d1-ths
+              - allwinner,sun55i-a523-ths0
 
     then:
       properties:
@@ -132,6 +140,26 @@ allOf:
         - clock-names
         - resets
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - allwinner,sun55i-a523-ths0
+              - allwinner,sun55i-a523-ths1
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 2
+        nvmem-cell-names:
+          minItems: 2
+    else:
+      properties:
+        nvmem-cells:
+          maxItems: 1
+        nvmem-cell-names:
+          maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1


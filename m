Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901984;
	b=tef9fzLuov95zUloVHrO2sYrFFvYd/wQp+IB/v9S0gXC362axsWR44ZTKKP6dTqTX8gk
	 SYhj/v1sogG0kNKQUr6sv8TcXSu40lPOPhbWG5wiP76mvPznO8U128mmCwJPtyKYeIs+o
	 miSBrSRJmn6LJvxjwTUBP8YZe9Q0lyNhEPWBp7PAIGsJ6wieyX7RCOa3SZZV/6ctr9Ogd
	 NXvsQ/VG6AfQpr1KohhRruplaf74NA6CF+lqZ62KSxymnQ4RHjMocxVrd7/TjI6Bzqr5Q
	 vDm9XN3tS7TukxWKNxUvb+Ozsiz4cnfyS86XC7y5ClMYGPPIpUJKUjQvHR0EFETBWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
	b=3lptfT4kFt8D0X9HCE71MKx5g0cHqDaS0YgeWJ/oLQP05geJW0nYjqG8fvXJoCs91kPR
	 VcXmnmMZoEBaGQVjgXMgQ3iZ0B2p5sdUzRES98lo2Ti9IxXVSRPtQD2tMSNKB74IeKZC/
	 43fGNeK5eH4n+YwUOFvF2TET1+c7FlJqivFvgGeGIe9BFHQnKsXvLHbZakFCTefXEtuTa
	 4LHRgCcaVtmG01eGNT3VhNH3IcIdVGSalUFxTO7vHfxn6d3rVPqeLsAkAjaHsCHeOn0Qa
	 WNUvyNfASvYMZ96Sq8uvpJichceFAB9bhNu4I4GdMUzn8VTcXArob9TtrQOQSFtv6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIu5psum;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EF060A260E
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EF060A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIu5psum
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf7625cso607324eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901983; x=1797506783; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=RIu5psumhU+hxX8OaH3K+pLFLoHpJbqCIQQ33wLCnsxZT2y/PUL1eq49weNPZB5oPk
         0xbnds3p4gawnCaeg6sBzh+CLrgEg1n62z+iaY3nFH0Ptln2/11EwZuP6rK+F6g6NF/h
         vhMtAmuLDX3kOtWWRayLr5KK0A7Puq1EGJerdcaztouDTd6zmgn0foUR/7B6HHS80s3q
         k4BF7kZH+SKnLmTFKGgPPMXGoT9+Ed65/jaQTLNQdR8HHDC1H31Pm/bXxpgyZcxJKm8/
         y/0wVIAcYObS/HMYNQOmpHM61JMr3AUZ9gkxKT+1mM20J83Wlz79cxpbIcvcr9utB9Vn
         xjAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901983; x=1797506783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=OlGuE+YFxtv6q41+FvzokEfsB9AIp6eN+o1siFOJBT6CPdcbx1KlUT6nUyz1AAf5RX
         7LtnLIve7li7y/VAq3EKw/M+X4p6+YSuBKzSMpAShyC4/lvHs18XgOnkjjrsCE+1qn0Q
         v7LzZd4Io/OQ6FNbaT9AlVaso340v8YI7ix3f/zUIPMwr/FUsB6ISZVskuomR8bNbj0W
         mJB80v3dnkKTJ3GbgN7E5NRceZYSSGsjZA2RIgzb2z4n57UVfu3saZfLtlBgWTpUFBHA
         Isbd0x/U6pEkVQAqkRdupjKWRoORwlHNKfNvCXp4qyF/ORiTxZgMyhfLGLZV/lappnE2
         GcIQ==
X-Forwarded-Encrypted: i=1; AL+hErGP4wqQoJfy07u8hKNNxNxddwM9sFpeI+iTzQEXnCqPargEGpJIjXa6OF1SQ9Z5vkRoFAPiveS+0rxm4Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHINAsDtzjdIZQu59bBXA+Jo3PFDfe5nPS/YXblcvcMFC19r8+0
	Wrn96CJO08JNmL+6BhYORS3U+iUIMJ8bLc7SnGnuXun1FIdGBGDsJRoH
X-Gm-Gg: AZFdTZfQN/8oEG2H9xjSrOkPm+83gW6jx5tFIHafF5I36p8MdXb6pJdZZSlt4+j+b96
	DmU+TGY8RYeiBl88AJSOhFrSB/pkeLPmy+TQmr/ppny6hokJbApkn/tHyb4DY/UeyKsnDp/nKF9
	BMljAk2R1cNQYSZQcyJhM3q2lG7ZeKbAVJuwmRTFS3g2rFBFvMn/5N32u4d0+qjGSpR7l8y3bSE
	G8R+rPK4NhKyGWJYH3dGPN3eV+uXO7l60F3eDNh5ZV1Hy5cE4GoniLfKECEVYwBFJYsf08/eoC5
	gIY43U/MRPKUbaKVjbFXEF/LokUQkmtdPDFG2tDuTNv/S8kxo/xt2uL0ArTxXxB78i1Nyi2A8+x
	ND1UFHz894OhUzgh8Ei2CbFgbsbKqztUyGb/hQWMbtJ+9rFYnCW3qKbLyGtOGMLbo6cmwkVsdle
	4jcAWuamuiRsJ/FnrZI2cLJjNJdI79nTsX4EP5NM3+mbVG2VPGprhOYN/5TLZpXvGQbu6VCMHOQ
	AFslQkpReT+bbl1CpQvSEXn98Vo26jOES5NXIA7sES5OYLbgYUCoY6bEvch0H9dadvKbL0rc2vj
	RcHAhTLnJab+dphrmT+BTRY6hL3UWiR/ygKCs6pCeGBcgK+Vp0wEPUkAyJ3TVlk87AEfokh4OjJ
	5CIMpaW3fOfqD1wpCpV76F8TbWlOEnlemOIm46iWCKzxuz87U
X-Received: by 2002:a05:7301:1623:b0:387:422c:fe14 with SMTP id 5a478bee46e88-389bc5ec474mr6093456eec.40.1796901983516;
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:25:55 -0300
Message-ID: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
PHY, but intermittent USB1 enumeration failures were observed on a
Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
the OTG bus gate to be enabled for PHY0 register accesses.

Use an A733-specific compatible without a D1 fallback.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..fcc0c15451ac 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - allwinner,sun20i-d1-usb-phy
           - allwinner,sun50i-a64-usb-phy
+          - allwinner,sun60i-a733-usb-phy
       - items:
           - enum:
               - allwinner,sun50i-a100-usb-phy
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.43.0


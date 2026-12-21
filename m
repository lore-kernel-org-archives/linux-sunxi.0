Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872269;
	b=GYxX7ZEnlsztSHzF6RWiu9CT3y8Tc7pRe622XVjJ2Uh7sjYKGVLQ4Hc8Bvz2DNgqfedt
	 fBx0Z5oXr9wgT0KE+WyQhxrZHfn8ZORxVZRlpEly0BMHiSFE2j8TCoX1iFw0ez3T00W7u
	 /tAE2UemmIUq5bW+Vv60Uk3QE+UEYkCDr9oDR+oDNmuy+lWLuiPoqs8qaHk3Ock3zn6Fv
	 fLMFbWDRgQWuDnYuyo9/+bE9rlfTFPs8RczmZxdMgsdB8sGPrgRMKyqGMIyH+77gLyteR
	 7x9oX/OiiLk2nPEjAYYUTkFoFKmkHxwE3u8x5640KHk+MqIcKGgWwIOyHNVAPKA6isg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
	b=GZASN4+6JB1kYF+RMmUuLUqGQveYpagOCBwXey6x841dgL7X38fVHzjz6xbNK4yyp9/f
	 wuzZ5JdhUprmg95FGI/4tQeP2ghjegCiPf0pv3Bwoz89GB3GxaRw2WqzXOi8uoxZalfH1
	 20X8r+w28mKArSbjoAZ4nCbMZMiOkQTclw/vwcE3WK5Ja1n8IPy/qv5LGIpax5PM9Aknk
	 rSzG4PwTiM9AlGeo6LqI12D9Vgv/Fd43UGoWnR3q66iFKRnUPmvZKgbw7g2HX4rZ20YdO
	 iavy3EkRlRoZsJbocukgR2w5vQuAsWECzyBKdisSIWbDJ1BbO9+DxNRP+XjUSrxcFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZR/9vcWQ";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF52606A6B0
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 16:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF52606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR/9vcWQ
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7309ee564feso248387eaf.0
        for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 08:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872268; x=1798477068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=ZR/9vcWQlS5J67zPkVRMCBEShdR7/XELSIvXklcZgOgvCgQtdy4u9N805BJPupvfnN
         ty58Yp6jJ5GwqbjWmNOxUtdVNaNxEnmvHHBiE4CdfISALoAv+8KlQCMNnGJhqJVrpMiX
         J3HGcm5pAknml6hmUMo4UaUKVXb2hL8nQa7Ql8nssEm+ucoyoBSzHw5zEOVlvfVPhl+8
         RHzUowLcLF7rebZ4ch56AjlmIVYYIJfl/SnAS9pN/3pPBt1wYUNyr9V6tjtjig1iaNG2
         2HsT/D/GSoIfErX0Iu1ytUx299Xn4m1UEOapWZDLS4PG3m+aVqMbGHB2AwLrYYoFRkf6
         WRVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872268; x=1798477068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=BvlTdzscN5ddtaVnpbxaCUvklMc7nD35k/5tvhaTYkzFy7e6PvZRNiASRD3pM+aDg/
         EFCE+waCPlR/jF237OzqX3Mk/zPpiPoW69lZO2uDWxIQ3wWPyEzDESYvMThk4w/afsld
         t//shS1BuiTJ7w4D4VI2lK4zrxMjATRxMxfXlX1hexS7vtPdxTUMMfZfesjRoq1G+BFs
         chTBCFrg/bRg7yH8WYvbEHX73R7hp4xSWR3qut9Bz6lELUjPHSrY3gBidZQcx9ZAJhp0
         +g4YtFn50MHHQJs7lzf6YH2WPCM8s2wXG0vEr8RDjOD4Uo4GzaytVquHfH9M9fMm/EeO
         YT1g==
X-Forwarded-Encrypted: i=1; AL+hErFhutcTcrBhnWt3WU65iZJA2hLvPl7274DiGB0lM5Onn2+MKTyI6vk3K+Egmgx7KReihHQFEQ1CgcwNOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFwsn9qV55gz0OieEg8z3nzZSsceBTjYZ3bqwKiELD2HTfJkoo
	DDm0ZyewIcy/3BAAIHK6pDmuePUUxJVelnR9hvFNVO8YHuM9ab2PU1RW
X-Gm-Gg: AZFdTZcB1hUY4KadHRsGND34X0t9O9qrpeyak86WleQnDbTN//3WO3/krFHsISgoLZn
	0jMphGj2qdG5ZED18XPDVQxaCK8AgnrFfOvuwcID4BYuxfhE3KfaKxmOo39oNAFmaJ5XkdkA6+7
	BTuwvPgZDtta3dqmZ4jHYdgSiVN98kV6Qqcoz6aAPRjJwdewM7CQsKuRo3mMv1FtDXYKtHL4D1Z
	MXvho/hPhKpSg2fGWMI9JStRvb2i4lsyKbDAkh4y7ywIpy4brlFun9iPKRYU1ly9nprkPMd16mA
	YndVg0xC5X7Va5XS94rGAir2uPKk+6ayofjjIJPkbmPq1YtgQ8ldkr0iPws52AAOhsKAUKaYfCz
	pgM+ZCwGA8D5cGWjC9o2TJZVXPzrFy16dvrNLzVnh1tssFIa7UybSCFDGH/zJu/yx86QT3W95ZD
	+FZXqmxFNSYS/g/ugfS1T+CMFqlmUXQVY/VSw0FmAiQbN6aNJPgus4DWH2f+gZ2xkQfcMA1Bw5U
	4cCKFVOE/tl8AI7w3z/v64P4EE4RrOVCZ2orVL01CtEsV1AtjnJ2Y0sBhaWkl6NRbzYM4uXkgSj
	XUt0bdnSUFAFa6ZMgmJgA1VYIch+HNGl+JbbJI1LmjGYFnYvi6s2fb6Z4lCtpdgtB63ph7o9nBZ
	JKhsUFMCQbvkwSzeVhyIo8kih6jU2jDVT4Q==
X-Received: by 2002:a05:6820:3094:b0:71a:d047:6555 with SMTP id 006d021491bc7-73966109952mr370977eaf.23.1797872267804;
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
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
Subject: [PATCH v4 5/7] arm64: dts: allwinner: a523: Add message box and remoteproc nodes
Date: Mon, 21 Dec 2026 10:56:59 -0600
Message-ID: <20261221165702.2096171-6-tcmichals@gmail.com>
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

Add the message box node, with its four register banks, bank clocks
and resets, bank interrupts, and the XuanTie E906 remoteproc node,
with the MCU CCU clocks and resets, the RISC-V and SRAM power domains
and message box channel 9.

The remoteproc node is disabled; a board enables it together with its
firmware name and reserved memory regions.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- None

Changes in v3:
- Message box: all four banks with their clocks and resets; the DSP and
  CPUS bank addresses were swapped in v2; remote bank interrupts
  corrected to SPI 181/174/205
- Message box: interrupt-names
- Remoteproc: debug reset, RISC-V and SRAM power domains, one message
  box channel; the message box clock and reset moved to the message box
  node; reg-names sram-a3-0 and sram-a3-1
---
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 78e16af38dff..d15349d739b9 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -603,6 +603,31 @@ dma: dma-controller@3002000 {
 			#dma-cells = <1>;
 		};
 
+		msgbox: mailbox@3003000 {
+			compatible = "allwinner,sun55i-a523-msgbox";
+			reg = <0x03003000 0x1000>,
+			      <0x07120000 0x1000>,
+			      <0x07094000 0x1000>,
+			      <0x07136000 0x1000>;
+			reg-names = "arm", "dsp", "cpus", "rv";
+			clocks = <&ccu CLK_BUS_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu CLK_BUS_R_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+			clock-names = "arm", "dsp", "cpus", "rv";
+			resets = <&ccu RST_BUS_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu RST_BUS_R_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+			reset-names = "arm", "dsp", "cpus", "rv";
+			interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "arm", "dsp", "cpus", "rv";
+			#mbox-cells = <1>;
+		};
+
 		sid: efuse@3006000 {
 			compatible = "allwinner,sun55i-a523-sid",
 				     "allwinner,sun50i-a64-sid";
@@ -1142,5 +1167,27 @@ npu: npu@7122000 {
 			resets = <&mcu_ccu RST_BUS_MCU_NPU>;
 			power-domains = <&ppu PD_NPU>;
 		};
+
+		rproc: remoteproc@7130000 {
+			compatible = "allwinner,sun55i-a523-rproc";
+			reg = <0x07130000 0x1000>,
+			      <0x07280000 0x40000>,
+			      <0x072c0000 0x40000>,
+			      <0x07010364 0x4>;
+			reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+			clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu CLK_MCU_RISCV>,
+				 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+			clock-names = "bus", "core", "sram";
+			resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+				 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+			reset-names = "cfg", "core", "sram", "debug";
+			power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+			power-domain-names = "riscv", "sram";
+			mboxes = <&msgbox 9>;
+			status = "disabled";
+		};
 	};
 };
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916585;
	b=S2JM1lb8M/zteDpfR5NMo+HHhlUHo0lngEBxg6zHIDrnGBIb3feXQGT9wURMQC5qD0gg
	 0U71Q+h8wRZeXqe9Pjr/4USqsXm5Ho9kxMBsfyogKw8KTC68r/UCaWFKW12mtOxlGy3f3
	 SQJf36CRYazJpBfP/WMqJfL336HZ2yvyUKbsy8YT7PJkEqNhRNpEsrotRDXRqM6Plf7FP
	 1F5u04SMBcfLOq8oT6HSPV/NipnEdSFw1WAYMeRWz9J7DCk4VG2y45hBCi9Cgtm9PEcPJ
	 G3Rr6RD66haSHuM6fQbMxbt/aqzrTz4xx8swuFZCDQDAdhXFmLVN15ATJ7EB8wRPMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
	b=KsBohS7VgpHYmheDQxu9asNGlLIIj3rR4pKueLQLL897f0K5i1e1QighWIfN0FkSCZR4
	 u40P+pv4VspCDIh52RnIAWQKkTbDLULoraR+qIs+xFx+1QyzD1iq08fvfbid+Bx4cgrNM
	 GcpGk8+GFrh2Z9x0MIF1GaOa5WaRAuNr0HgJgIAjizYLFD1PXHF2nFh6NroRNwMposS/Y
	 heVuhKuLDiOVmGaMT76MjghY8Y514nGtD/yk+Yk6W9x7zs4Ci7nEW990PnC4OVpUP0PIL
	 yni9cJ2BX3k7DTDoQ9RLgRE4fKJvnFiYi2FTVE0U98gCjGh+yN89zA67Wl4Dgtk9Eqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFnyUuCu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3D0606A327
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 15:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFnyUuCu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7547675e9.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 07:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916583; x=1797521383; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
        b=lFnyUuCuS9ANCym+lixYFxREq431nu8MJlYX2FyQDedbYl2USjZa/FvpVp7oG0Al5u
         sIVY5JXuMwe0Wx2D8IZe6XIYsLuoIDbFi+M0ScirSJWX4Z9k5O1/QjZtg9a0vGvqNqlM
         moV1AZo73xU1O2labtFzRj0i14AInE5aAdwIQdS95LNijez9I97sNxBlJcaN90QpgHic
         spjoG+s2FCyqrGOgXa7O0yT9g2MbX3Sr5/IlOrmmUSKRidNZCZ1/E0IX0uNoESVs+FPH
         RHVzquraY5SZbL6E9gshGcJrdxoRTegmmRkPiFewU1YH9q5S0DgGsoXwrFhBAdjyBIAj
         fxKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916583; x=1797521383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wt+Hw5tMvHQwv0O8pLLMozDYJr3LWgfCcfuEckmGr4E=;
        b=vsuZF+Roxg257fSzWvXWfw2R+ALM1P/q0XOUShgB4ws5TfF6gJibZXjvqnjMo2XpuS
         o43h8ueLsFZqB6duGTx3KH87cbWvynFHGcWN3s3+rtm39GIqGTWYEWmLtPiknft8vZ1Q
         cPwEq9KaYe+IuPeaP+NNwvFV1Dzz0ociMQSrITllTQeQtFHdRnX9VoNhLuAYiQ0Awge/
         SjIqZFmNwQlELKwHni5eNdI2AwzSLOESgN5z8SFW0QLd2WKkD16NV54QvOON/fUUgMJc
         yTN9YeyCZeeYrpdvVMC59fMboq0e8k7RCEgVV2j/ORHCemWp03lU2yQ6qlksMSpucRaA
         dPCw==
X-Forwarded-Encrypted: i=1; AL+hErEQQXQALPNUWMjXnkVmfUj1TpNMKW9qGe2ClvS55l1I24iUUMEuRyt7aj1wo8HRZyTo9cJF1NUd1HjrBg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9TVX2+JolsHJVjLl1CgahV/0zdfNm8EmKi1rNgfl0U7ux6yxE2
	be8jxhPraxluvow281cI8scpmv1MD2XuuPbQjo9eCoYeXtq9/NV+CaBd
X-Gm-Gg: AZFdTZepB8Q9uup6hllWqtr4ebS808/VY1xPUDV0MZ77pydmeEzxVqg8IUHl7I8LF+Z
	k8Ii3lvptK49iahbQaPrXf2nXScKc3I/rDZuslDhsYld0S4doBmnEakMm4H13ofUWroS30xzWHi
	Alcgdo1ngFq/2yPpnR7SEkZqfCc5gtKAy3aevET4RihU+ZdxYkJxFEthQygV4/kMT/iPm0ZAH6H
	5wO3RXE7imS+ZNrX7VS9nTAr2SzWVjBXbteqFU9d+0NN/9si2fQ/0+Tx9YQah4iiCq6lePoGC1b
	dKauOXeLGzrFuOica5u3ltYqNv5YvQbzirDB/WPOQyiMb4AUXzWVTXmDrJ4tugtQ7AMs1nNvbEI
	6FUzDY0vXhIi1jYPjDkPS7XeC6MlSxeoEnIy8nSaPviX/BVUKoq1FDPLB4RsK7v9YIvcTthZMFY
	NT2DLJrdBD2PbIOKNg+zpAGF2CSRUSCrMKcnoh/nmwnt3j+2c6tHcCyBj4Kc2tOUIHSbfIe6kEI
	W621WXph7bWrgd5LLWI2cClRNReMzdvh4mW7rIcnnrrCBwIyhTrhNhy5XIuJSrNcQ82yjvfv43y
	/0ZgMzjjWNXjmmjB3ZWFQc86vSzsFm0Xl75D/LK+tJssesUTrjigYAGDKq78ohrG4FBTeaL+XN4
	=
X-Received: by 2002:a05:600c:a085:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc2675379amr2435685e9.15.1796916583228;
        Thu, 10 Dec 2026 07:29:43 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:24 +0000
Message-ID: <20261210152926.355111-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

prepare_function_table() starts counting the IRQ banks at bank 0, so
on SoCs without PortA the first IRQ bank gets number 1. On the A523
and A733 this numbers PB to PK as 1 to 10, and PK is written past the
end of irq_array. Start counting at -1 instead, so that the IRQ banks
match the interrupts in the DT.

irq_bank_map then maps them to the hardware, and both SoCs need one
for different reasons. The A523 does not implement PortA, but has IRQ
registers for it, which its map skips. The A733 uses the NCAT3 layout,
where the IRQ registers are part of the GPIO bank registers, so its
map gives the GPIO bank. Apply the map to that layout too, which so
far ignored it.

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Tested-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 6 ++++--
 4 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
index 001bd42afa3e..9ebe0136d736 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
@@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
 
-static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
+/*
+ * The A523 does not implement PortA, but has IRQ registers for it, so
+ * the map has to skip them.
+ */
+static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
 
 static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
index c66f57385075..50faeb14f526 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
@@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
 
+/* Maps from the interrupts in the DT to the GPIO banks. */
+static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
+
 static struct sunxi_pinctrl_desc a733_pinctrl_data = {
-	.irq_banks = 10,
+	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
+	.irq_bank_map = a733_irq_bank_map,
 	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_AUTO,
 };
 
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
index aeaf5534cf80..ea90eb28d9e7 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
@@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
 	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
 	 * The extra functions will be filled in later.
 	 */
-	irq_bank = 0;
-	last_bank = 0;
+	irq_bank = -1;
+	last_bank = -1;
 	for (i = 0; i < npins; i++) {
 		struct sunxi_desc_pin *pin = &pins[i];
 		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 1ccdc2545314..0ae82bc3a4d6 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -261,12 +261,14 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
 	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	       hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.53.1


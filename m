Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927202;
	b=F+OheYeWdOQXWCNXi01pgZtsax39od69HbDxHq7T5P4EzWNPEb4TVxiMHSojCzWMt3e3
	 R8neHEc2Dycje19/OHKR88FdmJqTPDlBLkmBWe6dSvJCDZwr/2y6lcU1gH9YJdEYXolMa
	 kkFQ3kgFZX3Z3D1yIz4k8vu4A0BH+iKrR6f3qGhwvWv0hVZpjku0mv5jl10U3qnAPxdRf
	 /IkkHN2nOW/31ZNYi3z5yD18NVI1mhoyzD2/rWXstfVv43Znw1VjLnJIJCFVjEURuBbk7
	 2IkWjD2XUJPleu80BVd/8YcUc3dWn2iAO65ICpriPCaMxZVn5uj4x/tlHDYy3xj/AUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
	b=mG0wowdEUuc/lD4sw84RQujcgRKtQBzcZTtUqtlHbeQoidYSKeZckY3PPAAkgGnjcOmh
	 r272n9m7iga1dOKa9v5mpBinu6FgjFzc/v/uFCOgrlQMfF2HlZDgkNCobOyYLAktIX0eJ
	 frGPqaTh3bpDUL0P9/9gnTG9jB+OD67SvAHeCyWR06DV5KhA3K7U9YL4Wd6sWEGsiIzUz
	 SLJNGRpVYiJKKFs0o52Cb/seY3Pqy4LxIUXNATyuC77gH4UBjN+hYaGrWvOpkbKD3/mDb
	 eyh6Df1CpbDMsnS4p/4SD6pCYe2e0FvmBdzpyLCEK2bLtsP+9945TpkLq5AQHRc7gXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7fFUVVR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC37606A338
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC37606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7fFUVVR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so23977f8f.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927200; x=1797532000; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
        b=r7fFUVVR7KoId2eoU8vpi+uiFYb7FgLbboJ0Rk4mcAj6Z82yApBLBndAI5IRJxBs/H
         fh3Zj+UwJ0qaJn+UC47vsE/7ZuNsIPb4S5rRxcBZzEaC9k/IQPRFMwfMtHwKhN/Wg1F6
         /xBt/zP9w2+pQiRDWunVjFenbprj4UYWd7zpPjksJoxhJlTdb5HUHjIyTrwrxPDJIocC
         J5ZtAkG0xBmQ7BqTrbE1eg01wJkrpM75IWxrrRH7NGfHJpOoHeWx9lvF8q85XLM8QebV
         dq9PvgXVnVsu2wb12pKDk6Wyzhoety9R1XZqDi8Gk8KDQKXAEbHVwxVnO0HplDn3OEqX
         qvlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927200; x=1797532000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
        b=LYGZr2i35s+hTj9MCeAt/3kkzZjlf2oHjrM7cSCdbM8hi1CWEjvKM3PtHXcbVa43A3
         /yl3lyVdG1tZe21mMUAU0QlWBepDEhf5ueuKJ/8WracXHO291FCtyi1s8Q8vjZCOxuPT
         y9j276moqBJxj5r8EVPB1oqwOYzpBt5dAkPaw9JfjTcoJBxMpBfSpkc/+kwX7hQA1VOE
         xMsCgKhsFQmY95wFmlGMhcFq/9NZ5f8vafny51/+pmqCbzdWTS8RaF11AYXaw6ZtlKKD
         Hc86ypMq3iRdR54n2z0AmprBsJKSGQ/s1MDNozmxi+lO1cG7yZ74PnDf87v1yUvko9Lg
         1qyQ==
X-Forwarded-Encrypted: i=1; AL+hErE9DUhN4/LGmZDrsx21skOCeKOIHvgR9gTUTLf31dWFY3Hc62C51txZnP9vSOLZ6wVCCR1zMFPsSgu8tA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhmhMo9y4DkNSy0RO88Jk6PEmV54RVT8Um+6SrfOYW629f7B0S
	NXH1xy+agW0wi//PhI3k5sykAAwLXPNWpxfv6h7MFjUtmEMJxs2TH3JR
X-Gm-Gg: AZFdTZf1ZiSoOkZWzCpZy9rbR+Td7M+RnVzJzvWDyA6C1UkzeNu1LEVKWTMh3UC8PYo
	mKVx/hIQxOsf8izb5gC+vAGc0FYnzZ7tpzu8MhKFJHSSP6YBWSx7zo85euW2jjyDGgG42RCbtxV
	hBw+K9fXh56VD9vBgz2lqVdHwHEaP0i7puPfLmAmkqQjCZ6TjEidN1nmQX3b0FO/EL4YOXkCitM
	vp6HJGlf+ZFbs+zcuNVdTnd7CB5k+2zuFuV4bXgc/rHgVnOqpBRPzpXVim4WCIgnlA7dmuYe/rA
	crO7FcjN6bwH/S8qEKY+K4DEAL29oKQWGFo4RVt6cTNQ7tgZfujTZsPGNs+ECXf+hdunK+I4s9e
	o/shZhnPb8w0ob8LwcCBkumKyoVFDW+xzc2/wSTBe590WnxyVlMLiBLa4LqzInF2ukrrwJVE55k
	08zwrbgo4cTLwwjNtsSws/cVhIMCNL/FYeTLXMEnL+A8aYB/gdj7gWUnuDlfmwqCDcyaDuCbY64
	j9zsLV8n7aHg5qeWzCOtHu0EODX9U+IWhEiapa6CZtCcJBydO9Z5VLHc/fj7tUKIj90OExZh4ET
	PzD2iIYHVTnveYH0DUeX+UX+RO3xDPv7HZ+55bchMXWc4I3/LwbnFg==
X-Received: by 2002:a05:6000:41d2:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e3404729d1mr125352f8f.41.1796927200268;
        Thu, 10 Dec 2026 10:26:40 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:39 -0800 (PST)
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
Subject: [PATCH RESEND v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:17 +0000
Message-ID: <20261210182619.377618-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
 4 files changed, 16 insertions(+), 7 deletions(-)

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
index 7b36c5c2263e..50b4b70e8714 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -259,12 +259,13 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
-	return IRQ_REGS_OFFSET +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.53.1


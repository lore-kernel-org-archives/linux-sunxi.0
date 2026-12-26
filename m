Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274806;
	b=vjv3cR7ftJK8mO6ZgOAhRvBwcQ+ioNODJWV1NvuPIuuKHOjwWioWEZmYr8XoltlIqGzJ
	 AyRttHRTMXqj/p9ob2uAeeVnKKf7E4oCBUuPaHR69ncQAnLWcqCcZ7LDcr5fmBrDvpCPz
	 qFdx31CEhB9hU/c34eJ7VKTIka2fO0eEmgVQRfiVrpEv3S/zP14pU4WjsFu0ED0FkqpW6
	 1S9/YoPmb+TTxoB1ToEzXgqTm5pdmAC3F8BaW72YdubFHq53Y3QRkGdW42cKuLTqRvh/u
	 Xjk2LNFs7jg9aQzdVsIg9ZLKH3j9hTlNdd62Vu+1Vvx1fU8YlxE3Jt9fV0yEQHCy0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
	b=yiu3Vq9GLtY7GexnT3fgluE5EO7fO21AjN94idheGTUtwqUq+vQu7YPEr9F9WMdlp29n
	 fzySroEw/KA/lp8lik2pp7NdZavikwf81ARf0S6EbMmi8nfiOfLboMsBBsI8p0Cm5IXSz
	 JTl4vqIsnSWviUOB/k7HUfbbYpBxlaJI/coPQoeH9aTAbUamX5EZ/Ye1+hp77d/KBQB/p
	 p8XLSTQVXQt2Ni27OuiGuUJStpFhUkCwR5e2F/nB7ASYpwE+I0t0KYpLWpdmJK8r+a5rx
	 CRtdAAqamuGae1+9hTElDsOl/SoRXWUTJoIrhTZLjtQnp2HMZf+oqC4feWPrCI1PgzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H817b7PZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8B3606A32E
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B8B3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H817b7PZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2619098f8f.1
        for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274805; x=1798879605; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=H817b7PZJ0Tl9QwbFHapAEmf45yxEBCYZ36TOXGVgc1xi+JksNWf/fnu1Jsl0muWd/
         420BbhjrC7XmtdSWCuhsLf0GphG0PnU8Sl/alw3rPkYJa/CIZqPjxWbgPXgz9m5iCXIg
         8t5SJY//gH2NvFGMu2o1LphobabwVKnzMKRsSK8VXOjMTFQggLfLM/96VAEiJMVWceGn
         eUZ8tGBwugEZhtQMegExdmO6RUMO2wqbnXMxZpQ/DScF4XQ3TY1RI7UkWsZpR1hNLCyK
         6domfePVvmpGx/eg09prTHbV1oTJpYUGQHkAX9sfkWP3EmMeL1jYXfjfcMfbMgcYxRJJ
         3Epw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274805; x=1798879605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=bAfPQQx01181yUun2x6HmV+jULtGmKxi75xtlZ/Hb0PDKo5oZ34XQ4Faf2k5c92CYS
         TOPSv9dtu2z3netVafsW/XaWUvZS2wd6xB7o8bnxMYpucdxh5jH1wdBk86suV0pWD/e+
         V6ZjLfcnM4ik/mA+VujbjbvOUTHiCOj1oWWXmmZbddoNDeDid3M3sE2OnRaUpXQdcuBU
         1xkr085HeRQC4vZlSNbm9RYm4g3b2Q9Yf/zuOqUkXc1LbiwEBlkS//UaiDNpBN/nuyg9
         z4sRq1PdoAOxRlUizqr0CB4m3ViSpA5YYqzinIWIKchRK1W8ni2vTLC/4rRKMWrqwo4h
         ZxGg==
X-Forwarded-Encrypted: i=1; AL+hErGD8pvIRrOb1aTO4uIqs+x8+I3xKFfwGp1LpGRhFP8b6fMVBqOK7EkuEmxKR5iMBSgpLH5YhQhC3QomBQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHd2CdQEeEIERh7CliAiEoVWfjf60GljeNZO/qF7rP2FuqR1GDt
	OcHQugx6bzkD3dQ4hayz4mJNX4szLd+LCSXgJ8gR4wfa7ntpHFDfCI2G
X-Gm-Gg: AZFdTZdF2hgJNlcChb3ujAGhklKjDPAlsH/IXASkL3HWej4bVvk32IhxP7qY7zmrurm
	LWklibkcfXgQz4LfH2T42Yi1jqtNt+e8NFaAQV79AURD0MBzKpvmsxwcnJMYM6aiyapBcYORkgz
	efr0sYDq00jaIpsacnEfIQG+Q48MFQbexCFCTBywU9mNzKnJVvD0y6p8R+G/NPtdWcDUeMp2qS+
	5s75EYWOIkSIcgLV9eDEkVleQ01JdeeOPkDxgqediaMYQnAeIOi2NLVZGSghKu3u6a1LOtCYgAP
	oeVGS6hmnM62oc+XaLltA8lRKxSPoHlgjxi1gPsoaF734h6MN3W84EPFNHrg/DkgV/Lx38qRPft
	bS5KIy4zY8uG2rWhuzwjHBbFgOOwf8oyP/XQsGN7tlld0gpeXb+n0/Zjdx4vm9ZN7hMDPwP+bf0
	q215/kFamoURTdLE/fPLk8A/yxcaziGtwjrgj1E5hV3MGgNGS2jpVPz5G0VHAfxPggU/pwZSl9r
	+k8odpuJq1K6SivgwDSLskDhAzlxvEE7b7m62/mbYwZdDsixUBxDTk1Q024aARPy9Po3s9CKdDJ
	C6e7s0ayYZWC79Bv3xxCv0jUSdwVwDc2w+aeGB02EmjE9mTh1ksZd7ESBgBT+5Kc2TWdbgCHOv9
	s96UEqTRBCkLslZzzaQ==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr19333189f8f.21.1798274804679;
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 26 Dec 2026 09:46:38 +0100
Message-ID: <20261226084639.784618-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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

The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
nothing moves it off the PLL while the PLL changes rate. Only the
RISC-V clock of the D1 has a mux notifier.

The T113 user manual (3.3.4.1, "Configuring the Frequency of
PLL_CPUX") gives these steps to change PLL_CPUX:
1. Switch the CPU clock to PLL_PERI(1X).
2. Change N and P.
3. Write the Lock Enable bit (29) to 0, then to 1.
4. Wait for the Lock bit (28).
5. Switch the CPU clock back to PLL_CPUX.

Add the same notifiers as most other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

The D1 and D1s already change PLL_CPUX today: their CPU OPP table
drives the RISC-V clock, a child of this PLL. The driver waits for the
Lock bit there, but skips step 3. The PLL notifier adds it.

The T113 has no CPU OPP table yet. It needs both notifiers before one
is added.

Fixes: 35b97bb94111 ("clk: sunxi-ng: Add support for the D1 SoC clocks")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
index e83d4fd40240f..a69eaaba6c3b2 100644
--- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
+++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
@@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb = {
 	.bypass_index   = 4, /* index of pll-periph0 */
 };
 
+static struct ccu_mux_nb sun20i_d1_cpux_nb = {
+	.common		= &cpux_clk.common,
+	.cm		= &cpux_clk.mux,
+	.delay_us	= 1, /* manual doesn't really say */
+	.bypass_index	= 4, /* PLL_PERI(1X), as recommended by manual */
+};
+
+static struct ccu_pll_nb sun20i_d1_pll_cpux_nb = {
+	.common		= &pll_cpux_clk.common,
+	.enable		= BIT(29), /* LOCK_ENABLE */
+	.lock		= BIT(28),
+};
+
 static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 {
 	void __iomem *reg;
@@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Reparent CPU during PLL CPUX rate changes */
+	/*
+	 * Re-lock PLL CPUX after any rate changes. Must be registered before
+	 * the mux notifiers, so the CPUs go back to a locked PLL.
+	 */
+	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
+
+	/* Reparent the CPUs during PLL CPUX rate changes */
+	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+				  &sun20i_d1_cpux_nb);
 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
 				  &sun20i_d1_riscv_nb);
 
-- 
2.53.0


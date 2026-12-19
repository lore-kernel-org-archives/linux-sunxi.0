Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700223;
	b=C+PqZyN73AgrVD+/qQURN6ZvJb/XUke5soqnFsgjHZEWODy17PpLwPFl3J5Xs8hPtIFc
	 unglsSvfZ2uyIVtpxv0fusIp/z/zMJYX5ApXY8QSPqvzxwhw+HXY5rZhZHBOUBStJ0Vd7
	 8gMW/0ptBpCGdWVOendionKnxB7OsHyn9ckP87mJY8Ycg0xUliAx0ZsTp5uz0vYvlqq4x
	 zTpULoJ3veEk8bOfpo0V0/lLfrlDRMOK03CfHo3Y2KKISXXrJX9GBut+MZOOo0jwO8nVZ
	 PXHeS9zBF3eNxz+BvzMpjHu9nfGt0ynJkjc7dwWxKRnCZ07JnBTw8kJTaEwqzn4P7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
	b=J0a3bnHhb94Fxy5X5T+/rWhoWz2nkTHBs3P+ZZkxsKpOzdzM3qUvIPcPV6x45QZ5z5bs
	 QkwYhr3DJ2aNRHnpc2oYoT4VfjpUw8mRg2dJxw3zTNtvia1XYevhvmIbAcxtItNlrVxUG
	 o11uxE03Po/OUxf4cYyYRGmEVpyL6wBq1TJ7+mM6tbt2UIwfOUq8Yt3GDzmNt/W2vf69T
	 3IbmyRrWE+1rxlfQlcpPFARw2J7Xc0jipfxUkJRql8TeaHEi3jtRmBi4mJzwnEXI3yxNj
	 92fsi+ZFy7V2r1vb1TG+BV43P40lS0W6fPkd/ldLfuileM+WPwMTcoRqzOOtz7GHvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkWd+onn;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CF2606A32F
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkWd+onn
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso877560f8f.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 09:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700221; x=1798305021; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=gkWd+onnNvAuMyVjuXbgDa4LOROTEQJTzUtDYMYOdPYFU9Dz7J0E3svXjtQCpokgpm
         LweFUHZWdvW07oBwKwVYdhPUj60aJKSu0qknO/1n18iFr0syqbXkW1+lGDujD687MQlC
         h8rhZFr7njs07xr3X1Xjt3t4HNdZ1jy09g82DzEn1Q6ffHchO1C16I/iu3+i0UVEclmG
         m5yPQVUC1VNnScPgNp6/hCLOmYBl1Zbx/8Sg02ByShapsLvp0wKpMwLLYR5EbpPy1ket
         4HoFuCY7VAUv+iU4hhw7eeQ/CFQOSQfBEYS5iX2aYoCRglvSw8ccP2Ao2DVx0YclnuyX
         ZrhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700221; x=1798305021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=rhxgsnR3/syMKLLy9mLuhHLd4T2r5o51clorGk//bOQhQlwaHUWMHD53wu4Bkd9amr
         vssRMaTK9mYh8RfNgdkcI9ZE0jdCT0WF9Uf5ZhS1dmS8FROJxJ7SteHoTaK0QP1KZQ72
         7bRwNSkLYxvMTyuSXcIX1ldvhClJO1uTaxZgZpcZKV41mn/Pz4byb/LX2EKmCSqNktLk
         d1RCSi6ej+1g2PQQpu7s7o5EAmButbBqrmQhEauY1bWqNiyw39S+wPDE8ZX+Qcg1M83b
         85uYJYKAGA3LExmO+L9WEmXqMyVfgmRrp9Q5M4q5++m1lZSm4VtdPkW84wtTlk/UA12U
         J81Q==
X-Forwarded-Encrypted: i=1; AL+hErF8JnAuaBwNQohEovHvCIIjDheCFuCaHWPuMnuxX/XKwl+oiFmkFKBEO7+feb/8hh+GAXb7DMyQB7euNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPTVRxIPOIaoE7zC0YMNWwr0grRIvjIlSpsE0FuQIKob2N0Sj+
	J92tRntEBWTC4T/CAZufhcxBZVA715jKuaxyg+LB/yu059RpkthhfvJJ
X-Gm-Gg: AZFdTZdFHBVrsw09gZGCI6SUAIcxHktfxcJ9/DqSoO4PrDaD8SRHkjuxmbp47tw9VXd
	A0n0J6AEkaZLRGXgRReBLH1pvG3b80dckQR11Dpk6UMYlEtEfbsBBOY69Bx5OOU6VA9/OilNQ/w
	6Iac+qMaSxODDxCTY6f3KeaZkowxyHZb8PVs+CJZTCpVjGq+ca5r4IQzkpZXU4bpujfhbmE4c6C
	O1ifWrsFQQstSfeUhxCAiQ9DJ2iI9NWkzvt3nFLGlGg2fwQ1Z5hoscpZV/6Qw9EguFAhtcLBnc/
	DNclGYF1OToyXqahb4F/mSXVCchlvPEUhf3wQtXgVY3MejyeVkW4kR+V29LD/Mz4bL+geZQRXv1
	Cdexkf1vla5sbitZ1z203581pVr5h0sXNSFHoD+ZvYah+sLouB09oXv+oN+cfvbFtJIhz3lcZJq
	obF1M7aaZsZdQuLFuvAWzw2zKzexfc5DK60p+Ysp+uwTYLdLZr4QFgwX3vmqjECUKMTUbnXoKbD
	AQh62qkwu4PgOURQxId+NfNE028uVFvGV3c80xs0h5fmZcImL97FdIDkD4UDBfLBPYKh5/GAPQh
	D8C4CxGW6Dg9f4UQnigIgCEt5tB/Nho72H7ieqiBqheBNXGPKyhcv4lq5k4s6djtNZy6gNNI
X-Received: by 2002:a5d:59c2:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4eee4158328mr3762326f8f.31.1797700221322;
        Sat, 19 Dec 2026 09:10:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:20 -0800 (PST)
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
Subject: [PATCH v2 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 19 Dec 2026 18:10:14 +0100
Message-ID: <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

Add the same notifiers as the other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

No device tree has a CPU OPP table for the T113 yet, so cpufreq never
changes PLL_CPUX today. This is needed before one is added.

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


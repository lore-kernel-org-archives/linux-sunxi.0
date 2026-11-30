Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002248;
	b=zl0uFVdtrWjundEAVyRfuCHa4n6L2foqqw+2w1LB6vAFzX4TRE4I4O2j1BMMqIOyLHGA
	 DtWAiNiD6hUK3Ne23E9u4+zX7vY1fXdOJDyRme7haB1zEimyPpU9m2cNkDWL/QINyNO6p
	 8PiBNDZIMHgYTXJDIOjfetMz8Ad0ULfKX90qa4DG4+WhZNzR9JH4BDBXsREwO+dDSHzyv
	 h0HFQwcfitLTay/535JMBpUvoN10v2JpgkD+Nltp4eVP/5PLRjFasgdwHHyQWE1/gcWdK
	 NH9WPwKt2dCmXpiuaYUDVh5Ihr+9ZtHx+aBc12YuLBv6o6wVUTN+vcXrfwMaOqrD38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002248;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c1QwxVnD9nYG6SG2MNZBpdijv6Qv7eqPivai9JWigSU=;
	b=URKiiEaq0g09zqF9jYMTOrjUh0w+ewCZ1SEgPljVEuRAaXVWxFrfM++XzCLiueNOOb79
	 M6AtBv8qGTKUvSJDgrm22ZXDmeR2tutWXsMXqgVCfVO3vZKyvPmNdwAJDekxUEy44hSiJ
	 H6SHrYvGz4fLPQyUxjOmslBMQeo+9uxxuXJ0H4etcG7jM5uMSLiU+F8ZhXoRx4movm7yc
	 g66ZqylJnyp9ZShc+LM+kVn4D+i/R2xIG2cph1D61/Fxbe+20WZWeozYcbmRx1DGudihq
	 rvFiTyrBA0UyuEl+V29S9eECVhH8HTj3O4EAvm8kETjNAb2RqmqvzOH6cKDF1zEpwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=EYeCWH+x;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9EE606A329
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 01:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9EE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=EYeCWH+x
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 389B042A36;
	Mon, 30 Nov 2026 12:30:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c1QwxVnD9nYG6SG2MNZBpdijv6Qv7eqPivai9JWigSU=;
	b=EYeCWH+xEAvsE8JprnjtJQ1gbpsfYbMc8AUp/zBHsyv/cTZ87JIucFVRpBT6q2ecw0jmh9
	cwb0puMxLSWBsM4Y2p49Mu7pbcgyGsgf2HRDGSjZF70scQVjhLapL/FzE2roB4ys+/sov8
	Vbyl8MbJxZdNb7Sl9eXi9SisgrDGOwXhmDGRISdw96qUV0HvV0SgBVcGEHniBTpAXf8lAI
	n1TZ7u1jwYeYa8NZTlQ8dLpZ8sj/HwUVhWZIaJ19AuiGw4bPD+vdsvxJS+MYT3xf5sg4j5
	g/7DSOGJbYkxVPIsW6d7QcyouY4Jo7Wyz35XTpCUHtXqc8xuDu6T9FxJNqoOGw==
X-GPT-Reason: legitimate; This is a technical software patch notification
	involving Linux kernel networking drivers (net: stmmac). The content
	is highly specific and technical, matching the personal/professional
	context of the recipient's mailbox (alastair@d-silva.org). The
	sender identity (alastair@d-silva.org) perfectly matches the recipient's
	domain and the "Signed-off-by" signature, and there are no phishing
	indicators, urgency, or suspicious URLs.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 5/7] net: stmmac: dwmac-sun55i: Enable optional MSI-Lite0 clocks on A733
Date: Mon, 30 Nov 2026 12:30:00 +1100
Message-ID: <20261130013002.3513695-6-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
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

Enable the optional ahb-msi-lite0 and mbus-msi-lite0 bus fabric clocks
when provided in the A733 GMAC210 device tree node so the shared
MSI-Lite0 fabric remains clocked during clk_disable_unused() without
marking the gates CLK_IS_CRITICAL in the CCU driver.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
index e311d5fccfbb..648e2f9a1b0d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/clk.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -77,10 +78,23 @@ static const struct regmap_config sun60i_a733_regmap_cfg = {
 static int sun60i_gmac210_init_resources(struct platform_device *pdev,
 					 struct sun55i_gmac *gmac)
 {
+	static const char * const msi_clks[] = {
+		"ahb-msi-lite0",
+		"mbus-msi-lite0",
+	};
 	struct device *dev = &pdev->dev;
 	struct reset_control *ahb_reset;
 	void __iomem *base;
 
+	for (unsigned int i = 0; i < ARRAY_SIZE(msi_clks); i++) {
+		struct clk *clk = devm_clk_get_optional_enabled(dev, msi_clks[i]);
+
+		if (IS_ERR(clk))
+			return dev_err_probe(dev, PTR_ERR(clk),
+					     "Failed to enable %s clock\n",
+					     msi_clks[i]);
+	}
+
 	/*
 	 * Get the configuration region out of reset before changing it.
 	 * stmmac core holds the same shared reset but only deasserts it later.
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269431;
	b=LWl0NhnbOMEc8jamVMLGilTZKlr7rWZhMASRoHCXgLK/m27Ca0JKS4UjlvW7z3v1SQLH
	 bvchNzwk7JlXo5DwcDIgyrWKYJbDWYu0YvKETlx04bTCGZWH8Dnz+CJbwgvwFjMZOX07I
	 evctKqpjbmxJDNWqYUp0LgF8EkTcpUtrSmnA3KucM22cwm8h+eM5wEQOiKtqpDzskRTta
	 l0qG2ro4LPTfRT3PVOXxMLmuekzIPMI4XP/jx9J0lRJldxCvWxilzG9z7DSxTc0D9X8oG
	 dYO4SEZuIi0EqwVJvpPIlLQHMMjS+sZhW3Itge2PEbQu+cpfqG/Sck3RCwin80burCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269431;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2/izZKA4QzRfE0SpaN4rTbYAeBa/mAfxGOpWHutdQik=;
	b=4AGUecYbqgNsU7Qbb5dzPPfwDL3wYnHuRCoueNwkylD8lNvh8Fk+daCDMAcD0xQsV3tk
	 reTiRAKM6w/AY3yKBU0NzTsVZHxLhUOqHKwcLfGe/H3MD3iUw/AukKuD/Li62Wd6DQ8vi
	 NR5tVXL/1hrScskbBELQLCpR36whX+HIVlTgzS313Xs8A447B/O6J/xlvB6kosOebeofx
	 u1lgun+OGlpdPN9Nh3mOKtjEZX+gHo5l2A1AM5YXznCKZ6WGZAR1xryBphRZwuq1QWkg4
	 3YMg/OHsc95wM4wzfwWvJGJGgCQsCrq/r/OblhyBhoACMTgAvnxujGphOTaGzj8elUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c5y9ipap;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05B3606A32C
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 03:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c5y9ipap
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=2/izZKA4QzRfE0SpaN4rTbYAeBa/mAfxGOpWHutdQik=;
	b=c5y9ipapOK0rd5nOmagXan3rZl0Xg6kSRdmufTNT0rTZBIPV8pPEOYBbzPCiqK
	8uGhRycv3jae79/d/CHcq0ugnolHgJ8P2Wif7uNBnR0SrefwHNlhFussWFUwi/18
	GghmsvYsGJJJ8bRE3Ia6ZxGgaoIBuw8ib4kVQ7HaZeL4g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354ZX5RBr4vjKMA--.23645S2;
	Thu, 03 Dec 2026 11:43:20 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Stephen Boyd <sboyd@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: [PATCH v2] clk: sunxi-ng: a523: export the MCU CCU OF module alias
Date: Thu,  3 Dec 2026 11:43:17 +0800
Message-ID: <20261203034317.62287-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wD354ZX5RBr4vjKMA--.23645S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF15trWfXr4fXFyUXw15twb_yoW8GF4xpF
	W7CFy5Krs3GF4fKF47XFn7WFWFgasxWFyjg3y5Jay5Z3s3XF13JF4fK34Utr15ZF9akr1a
	vrsFyr1fCFyDZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCtCOUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RhuN2sQ5VgjIQAA3o

The A523 MCU CCU driver uses sun55i_a523_mcu_ccu_ids for OF matching.
Export that table so an OF modalias can load the module for the MCU
clock controller.

Fixes: 598e4b6713b5 ("clk: sunxi-ng: add support for the A523/T527 MCU CCU")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use the author's full name.
Previous version: https://lore.kernel.org/r/20260905133527.64811-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c b/drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c
index 197844f0fe4eea3ed7e25333655a0c99072b35b3..f5f0f87cc3fe25d535063d2e9464867c9426c4d1 100644
--- a/drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c
+++ b/drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c
@@ -453,6 +453,7 @@ static const struct of_device_id sun55i_a523_mcu_ccu_ids[] = {
 	{ .compatible = "allwinner,sun55i-a523-mcu-ccu" },
 	{ }
 };
+MODULE_DEVICE_TABLE(of, sun55i_a523_mcu_ccu_ids);
 
 static struct platform_driver sun55i_a523_mcu_ccu_driver = {
 	.probe	= sun55i_a523_mcu_ccu_probe,

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790


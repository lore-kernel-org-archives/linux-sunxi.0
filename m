Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269351;
	b=2woXE99ej9cEXOlPUfoWNEgqDIgA74ChgPTgwegsbxhDlqUCncwtMNJIT2qFu5cMyUT1
	 LtMrIU1NBQfUN8Uvev9TNPe1okSX/IF6c015WNsNauW9nVvkAQuXf/oNIW09xbHYn0Acf
	 dYD86Loi4pJnlTDOL6W4H5zpaaKJutYB1P+bqFNGsVWQYnHo7yYPmegmGiuh3Om44vskv
	 aY86FJ9IVyNXv6Y0yjRrX+RPmqiCOIc3iPR8aGsZUby7aPS6PdpnVMZSM7wmJEIIXixNV
	 VrzldZ9sH+cgN4WdRvYzs09ava5w4aeI9e///54WbAvbbQXDbxaQdWZFWVl9WK5ta8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269351;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OTkNosmphpQdzp+hIQh1vfpLVUonZZ7j7ROWmWCFEkQ=;
	b=PL6RjPRPbTa/zu9TrW071HOAilvTrQTlrm+icPQFUIrd3ZHEVsh2oK0dj59jz7qCynOF
	 GEfJOpwzBTEt5M1/nqYLCmx5fA7Rfd2GtME7CV/32xgVadSiLKtFRJe1u29VQ5mzWi/aR
	 2W6fcDUay28mbKqo4fd5gw3FcLuAwdc8OH2YurM9vo7CA8LzABoqnW1TEyjgDas1mh5WP
	 fmSsKwuRf4IR5LxCytVXEtzOejHlvzb+C5S5G2RhkSXquxI9ikPGolqhSHKdZnK2mbj9z
	 dNvTI6JuDxIxy3PgsPgqqhIlDBh7u1C3xswo8BXDRSD4LlL6+naFYec5KzMEODIISfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="EoUa/Lbj";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A519606A322
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 03:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A519606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EoUa/Lbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=OTkNosmphpQdzp+hIQh1vfpLVUonZZ7j7ROWmWCFEkQ=;
	b=EoUa/LbjqJ11ERkuoaiKC6suxjmk8+qPru1VIsoyMtHibdQVKa0GVVYjt6bSfc
	d+wFdZJAWEgjxUI/g857alfrd9jdaMTNdIv6gCpLRszyXcKvs906Rr2OrUiS5b9n
	eLkr7DKEr2uObK8O8GRdS7oXEmKDGwMjVXrBolNMnCQUQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgC33ywG5RBrgo8kJA--.36499S2;
	Thu, 03 Dec 2026 11:41:59 +0800 (CST)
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
Subject: [PATCH v2] clk: sunxi-ng: a523: export the main CCU OF module alias
Date: Thu,  3 Dec 2026 11:41:56 +0800
Message-ID: <20261203034156.61689-1-hppiscas@163.com>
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
X-CM-TRANSID:PSgvCgC33ywG5RBrgo8kJA--.36499S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8CF4fur1kKFW8Wr15Arb_yoW8GF15pF
	sFk348Kr43GF48ta1xJFn7WFWFgas8XFyjgry7Ja15Zr9rXF13ZF1rKayjgrn8Xr93CF1Y
	vrnrt34fJFWDJwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCtCOUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gdZImsQ5QcggwAA3o

The main A523 CCU driver can be built as a module. Its OF match table
works once the module is loaded but is not exported for module
autoloading. Export it to provide the matching OF alias.

Fixes: 7cae1e2b5544 ("clk: sunxi-ng: Add support for the A523/T527 CCU PLLs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use the author's full name.
Previous version: https://lore.kernel.org/r/20260905133452.64544-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/clk/sunxi-ng/ccu-sun55i-a523.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/sunxi-ng/ccu-sun55i-a523.c b/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
index 0714090cc3b08af800fed56f45c5f009a638a7ba..a812add654118f78c9c393cfdee247e9210cb7b1 100644
--- a/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
+++ b/drivers/clk/sunxi-ng/ccu-sun55i-a523.c
@@ -1671,6 +1671,7 @@ static const struct of_device_id sun55i_a523_ccu_ids[] = {
 	{ .compatible = "allwinner,sun55i-a523-ccu" },
 	{ }
 };
+MODULE_DEVICE_TABLE(of, sun55i_a523_ccu_ids);
 
 static struct platform_driver sun55i_a523_ccu_driver = {
 	.probe	= sun55i_a523_ccu_probe,

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790


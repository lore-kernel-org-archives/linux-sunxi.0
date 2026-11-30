Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045229;
	b=QIoPJaA4Ef5YDOyju10EC7zDgqLXmXKIUjfYzk/j8gY9THuWqAawGVWE7p7CzfMuWf19
	 AqjJMorXYMUvu2BgrH1DykXlMXMz/6FwEMlYJ0zfeDTJfLiPMfSHDL9jxoRVS4oovvGvX
	 L95Klu4fCdHbQw93zp5nivhhHlU/je27F2Duz7SkFw1wq79u0F9JjLTRvFgwtQEmY0oep
	 UVldDzUm3R0pnV3Cjw1sEComHbH7mY/9fSaYzQ6/7QEMLuhTuYV1wVFTn1rqmOhv0XTpD
	 7ElkYiNx14W8iT1Q8noRw+5X9sd1odUC49vhBPQ9fuYuNXBpmD3W29aCalRFbkuiJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045229;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VZBJ22aRkzNrzQN6Z0LogRA/f88wP6LwLIR5KXtVJ4I=;
	b=mmSUMcVMIgqDhE8Oa9DdqUSWHnr/nV2yOwPt2QWhJ/HNepNOVxQw/SaKzTP8Qj8fy7SV
	 aLP+6dsDGP7whi+MN9FK0BBeEB+bTG00B9J9sptQcsMjna3/5h4H9lCEkkn1jy+HwNX00
	 abxCpxqBNXLblQsIsoYpSHOEvvYQVE8aNbbXPmV5bvP2JeMJDlSquQMNydrw71+XSPjiE
	 exDE3ogOq6UJ6V+TeMpsNpaATIWiU4d9EIdaLwBYeE0xNX0Od9aiNXY8IvWPSUGLgJBrq
	 z5EAXPY8rfy3nhJaL4xoYJkZpC2jlFMLb6APpSHQIX94X/fMylZB1m6+/b4DbbArgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NKbQzaGn;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C49606A333
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 13:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C49606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NKbQzaGn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VZ
	BJ22aRkzNrzQN6Z0LogRA/f88wP6LwLIR5KXtVJ4I=; b=NKbQzaGn1bwiFvVBA0
	G8vZ7T+8ChWP6i1nPwNYQwJNfaGmMx+1LRtslawFx9Jb1GB0t1GOwBEObKobhyV9
	tf/KDLqLEF+6p1jjf05cLzgxUBKlTcaQJGhHFYyu+RFkhh1wNmCH7Vx0Y3XnavOB
	w4EKx8acLB6xNAnLfHMtQlIcU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3X9SQeQ1rm5RpLA--.61143S2;
	Mon, 30 Nov 2026 21:26:41 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:26:38 +0800
Message-ID: <20261130132638.83998-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3X9SQeQ1rm5RpLA--.61143S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKryxWr15GF4UJFyfKFyxAFb_yoW8Jr4kpr
	ZrG3W8AFn7WFWYy3W2yFyfCFWrW3ZIqFWUCr9Iqws093Z8ZFyS9wsYga9Fg3s8Ars7Jr45
	t34q9ayfJF4DAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5HUhUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RGgaWsNeZFG6QAA3U

ccu-sun8i-r40.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 17de4c857b1f ("clk: sunxi-ng: r40: export a regmap to access the GMAC register")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/clk/sunxi-ng/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
index 6af2d02..82e7322 100644
--- a/drivers/clk/sunxi-ng/Kconfig
+++ b/drivers/clk/sunxi-ng/Kconfig
@@ -122,6 +122,7 @@ config SUN8I_R40_CCU
 	tristate "Support for the Allwinner R40 CCU"
 	default ARCH_SUNXI
 	depends on MACH_SUN8I || COMPILE_TEST
+	select REGMAP_MMIO
 
 config SUN9I_A80_CCU
 	tristate "Support for the Allwinner A80 CCU"

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


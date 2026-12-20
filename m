Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762362;
	b=4j9q4CglCB1ovkI63QhtxPfEVP/ZdAfPm6Rhnra29GwpEUObPZltMZgOAsPf1RhYypIg
	 Pa+hmxFUi/u1F4C9c2CadqSJnSXzvKh3vuCiKPYmhlUHhWv3X484hmyy9eML/1qaEvh7j
	 zUrgb9TPv9iZaa6LN0ZAKKfu/CzWX6Th9dHeijsg5Odq5wvChCadAHNEC4073QNoe8n7T
	 KIfX2oSLlYIxCOx5bdhJMBIU2Gk6Rb9OBxXS9bcnm4gI9frh2rZEUBEK73qIppuYDpoZ6
	 kULpzXo/80C/NGEJs4u1d3+2XJCM1q5k7olO07zF92E0R5dAYJgChwWBBamP8qvuGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762362;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=iYBlLWfseWt8CiZ8nt9Txn/rX5iXymbtUqMm/yNoOMg=;
	b=EkibHkCzC3gDitoh6aA8V9oXLLRttxWVna9a0dM4HbkRgrJNVk27MF7/8hEhRD0cNfEK
	 l39/bOc9azCddjvgbkVFtHw7nkeS/MLcIwtjBvldm9Kp7dMAdiqTz35BddQlJl6kB98ks
	 h1t8WM/cmf9JDEMboiy8idCm/IsmEWAtKgOaS/jqTDg68xeRPSIfWYexVsz1SosYZgs73
	 dQCygisOBaYyGzgko5Ic5ylPJsACNWxL9xY5D4+uJRmnZLt0JyQ4nzI9i/W6Q4oiw1ems
	 9Nc+SuIMceAq59otilmTkioxelVPAftAn/KZAmsCEcPznq/PAg6TzHlxNks3GWsj3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=MxcsYKVP;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D366606A325
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D366606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=MxcsYKVP
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190e988c;
	Sun, 20 Dec 2026 18:25:57 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Russell King <linux@armlinux.org.uk>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: sunxi: mc_smp: Use readl_poll_timeout_atomic() under boot_lock
Date: Sun, 20 Dec 2026 19:25:56 +0900
Message-Id: <20261220102556.4082589-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa292fc97fb03a1kunm9c35f055abaeb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkJNVkgZSksZSEMeGRoeSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=MxcsYKVPmsA0z0d6xySbc4jRlh9DPG33CmOCWJr3Dz61FBZ2WCBH9RuOcaANTJ+Wl/14q71ouqoBmmcO9umpZzm+Wb8FO8CQGoXbCidKlsyjl/0A8LoUlwm31lscX+O9PJX4v+ENOrHLI6Ua2lPYbcYTm6RpQgqT28Phqln09J0=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=iYBlLWfseWt8CiZ8nt9Txn/rX5iXymbtUqMm/yNoOMg=;
	h=date:mime-version:subject:message-id:from;

sunxi_mc_smp_cpu_kill() acquires boot_lock with spin_lock_irq() and then
calls readl_poll_timeout() with a non-zero sleep interval (POLL_USEC =
100 us) while waiting for cluster L2 WFI. Because readl_poll_timeout()
sleeps via usleep_range(), calling it while holding a spinlock with
interrupts disabled triggers a sleeping-in-atomic bug.

Use readl_poll_timeout_atomic() instead, since boot_lock must remain
held to serialize cluster power-down against concurrent secondary CPU
bring-up.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm sunxi_defconfig W=1 build of
arch/arm/mach-sunxi/mc_smp.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 7cbea6327e76 ("ARM: sun9i: smp: Support CPU/cluster power down and hotplugging for cpu1~7")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 arch/arm/mach-sunxi/mc_smp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
index 277f6aa8e6c25..084551aa08ae0 100644
--- a/arch/arm/mach-sunxi/mc_smp.c
+++ b/arch/arm/mach-sunxi/mc_smp.c
@@ -581,9 +581,9 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
 		goto out;
 
 	/* wait for cluster L2 WFI */
-	ret = readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
-				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
-				 POLL_USEC, TIMEOUT_USEC);
+	ret = readl_poll_timeout_atomic(cpucfg_base + CPUCFG_CX_STATUS(cluster),
+					reg, reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
+					POLL_USEC, TIMEOUT_USEC);
 	if (ret) {
 		/*
 		 * Ignore timeout on the cluster. Leaving the cluster on
-- 
2.34.1


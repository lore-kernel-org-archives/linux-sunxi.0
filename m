Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980808;
	b=oFISITwnat5ALLzNLN9QUT/+YLRFVJH81a+mTVZ3549fuBpav6ajBm/ome6KtKImdBdc
	 Hx3NGDQFIGncMM4NaHUB3fMc49IAoDOwVAOZLNMuX+Kuvl08BJ7DRqmsvUnWKVEvDmxEd
	 xl7YWmRzubq9/Uza296WaB5OpfziM01Ytrzu7g5NTp5kxKN59mveobQXXJKA/bMdtdMS5
	 k3le/oc2+xRP6Z9YmteJwXNHjhPwQjTrYu4uxFt+wL3tKyqkbKML+dnMCWpilwD8sTnln
	 /fMlmPgr0BI81wTaCWrOrARLWdAXDgcQvzb/56Smjcoc+COD7HzTwBT+jy+4HoTSqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980808;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9L7eoIIk1J+CwRS6p3OIpDDwUPalIi0XjjbUkl9aN4A=;
	b=zKv3USKj5laOLGTgRNnVI2a+11ri6tTAxZaDwTw8quMa43IAWUMpBo7RrV+BRDUtGCRj
	 7wKWTC8JQkx8lmffxGI3qQmhp6j7g9YUlZqyXlm236YtPuHMN9Jb4rwdkwIMt/0ixxpDE
	 GNLJMKZXbOgXhx14HYCLctw29YaOSQn+uBbp30YLCnkBbYEHzdt0C2NGLYlWwheKhILU7
	 I4uuehJyU3bkFiclA5pDzqzYf5M9CTiOfFanC3tb+FG18b3LEYCzr3DsfYXFXBknoFpoC
	 iFufS4LC+wUKCjL8sqVYR4tRx7iq0A7JNUcMHYiN98eEZhwPwY2U/TdoaJn26+QiS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cmG5aHAd;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A81606A32F
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A81606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cmG5aHAd
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709659858;
	Fri, 11 Dec 2026 17:20:05 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 1/2] pmdomain: sunxi: Unregister H6 PPU domains on driver removal
Date: Fri, 11 Dec 2026 17:20:02 +0800
Message-Id: <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
References: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa264670dfc03a2kunm21f51c61b61ca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0lNVh9OGE9MH0sYHR5MHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=cmG5aHAd+C7sz1KT5E3UoOcJIEpJw/arUZTW3WYpZWcYjWxv+3KoJ6cnvLQrAJXXEJjvDg2L3ur7tRZvu6EPurcHuyiFfzPoG5AeKLYHQQOlJT3FhJC2Ul+2zhxwClw6byrLm0Y/PiEcQsTALiZdyIt0MJRiPky6hPHTulhBrGo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=9L7eoIIk1J+CwRS6p3OIpDDwUPalIi0XjjbUkl9aN4A=;
	h=date:mime-version:subject:message-id:from;

Unloading the H6 PPU driver leaves its OF provider and power domains
registered after their backing storage is freed. Delete the provider and
remove the domains before releasing the device resources.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: ca677196a91f ("pmdomain: sunxi: add H6 PRCM PPU driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
index cde5a27e0809..ed9d0fd4049c 100644
--- a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
+++ b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
@@ -182,6 +182,16 @@ static int sun50i_h6_ppu_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void sun50i_h6_ppu_remove(struct platform_device *pdev)
+{
+	struct genpd_onecell_data *ppu = platform_get_drvdata(pdev);
+	int i;
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	for (i = ppu->num_domains - 1; i >= 0; i--)
+		pm_genpd_remove(ppu->domains[i]);
+}
+
 static const struct of_device_id sun50i_h6_ppu_of_match[] = {
 	{ .compatible	= "allwinner,sun50i-h6-prcm-ppu",
 	  .data		= &sun50i_h6_ppu_data },
@@ -193,6 +203,7 @@ MODULE_DEVICE_TABLE(of, sun50i_h6_ppu_of_match);
 
 static struct platform_driver sun50i_h6_ppu_driver = {
 	.probe	= sun50i_h6_ppu_probe,
+	.remove	= sun50i_h6_ppu_remove,
 	.driver	= {
 		.name			= "sun50i-h6-prcm-ppu",
 		.of_match_table		= sun50i_h6_ppu_of_match,

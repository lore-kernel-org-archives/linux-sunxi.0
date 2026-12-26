Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284760;
	b=q9J9uq1Sns2IXSsPV+bzKlz9YPraduQ/B4iZnmMmKFX0Z87dxFi0axfA1OGGu0HGGznV
	 Y3/w21L82z0CNGx+hUJsvX3sLwQVqZLHVh8/5oJrW2zpnfuxO+l1Oi1xREIz2+vwquPEC
	 0yawTvMePQZ8JUABhO9e3seIPtI7eWdp/Uu8Q5V0S34WE3nVHM5kxgM8Ad3Hsgi26I/i4
	 Zh6TJ6gQUP6yg/cOOSMCB5+9ELLJd5HphScFtD3pNDTeXVeKXsMhV0sGp4cPDEXS1ahl1
	 RRI0MIQbMRAqTzN1tlJTsYW7OT5p6EPOdrySKduE/ulclbUvBYB9ryRC8AWPoKE+0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284760;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=IhzLNEXeDDbiAevTi9+eN7jpJb+dzhy5dKpL2zvb1GA=;
	b=48hg77ezUcGSTMFVqS03ZMLPA0isI5bTS8EwCMy6YGDA0R6ejECAllzexoyw85NuR/9y
	 eyyU2aK6jDLxWBtdOVurPkhaxetCX31TnC9nca2BPALXh/f2V+lcEOshpoolFrwAck6xp
	 7J43iuI6dygUdf7njTQDotTcWkZNHX7v+IHy9g8Z4WJ6JSDfj5y1e5X4DGRLrhKRXvpll
	 2l3ML25HUbjVnCOoDpJ1aiCyqXh36YpszM0qDaKupsPBqRjNSZhMqz3Ky4utYYSv845NX
	 +eZ8HrMpWkOFlUKBzzQrlE/9FQDrSBVIFTio3676WuQBdZ0xYTaUv0QLHgBeMDG8eHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7662606A31F
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 11:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7662606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.3)
	(envelope-from <daniel@makrotopia.org>)
	id 1xhQ0q-000000000M4-0Fhk;
	Sat, 26 Dec 2026 11:32:36 +0000
Date: Sat, 26 Dec 2026 11:32:33 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: [PATCH] dmaengine: sun6i-dma: Set the DMA mask to the address width
Message-ID: <60c21975d903a4db8bb208934bebe8627efe2afb.1798166339.git.daniel@makrotopia.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The A100 and A733 configurations, used by the A100, D1, H616, A523 and
A733, write the high bits of the source and destination addresses into
the para word of each LLI, but the driver never sets a DMA mask. The
device keeps the default 32-bit mask, so every buffer above 4 GiB is
bounced through swiotlb, which maps at most 256 KiB at once
(IO_TLB_SEGSIZE slots of 2 KiB). On the Orange Pi 4 Pro, whose RAM
extends above 4 GiB, SPI NOR reads with larger buffers fail with -EIO.

Set the streaming mask to 32 bits plus the width of the narrower high
address field: GENMASK(17, 16) and GENMASK(19, 18) give 34 bits,
GENMASK(13, 11) and GENMASK(17, 15) give 35 bits, and configurations
without the fields stay at 32 bits. The coherent mask stays at its
32-bit default, which keeps the LLIs reachable through the 32-bit link
address the driver programs.

Fixes: ec31c5c59492 ("dmaengine: sun6i: Add support for 34-bit physical addresses")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Tool use: the cause analysis and the patch were produced with an AI
coding assistant (Claude Code). One session traced the failing SPI NOR
reads on the Orange Pi 4 Pro to swiotlb bouncing; this one was asked to
let the driver declare its address width. The widths are taken from the
high address field masks in the driver. Compile-tested for arm64
(defconfig, W=1). Tested on the Orange Pi 4 Pro (A733, 4 GiB of RAM,
1 GiB of it above 4 GiB) on 6.18.68: full-chip SPI NOR reads with
512 KiB and 1 MiB buffers, which failed with -EIO before, now complete
and match.
---
 drivers/dma/sun6i-dma.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 3b849833e08f4..c274de5c7c9aa 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1386,6 +1386,14 @@ static const struct of_device_id sun6i_dma_match[] = {
 };
 MODULE_DEVICE_TABLE(of, sun6i_dma_match);
 
+static u64 sun6i_dma_addr_mask(const struct sun6i_dma_config *cfg)
+{
+	unsigned int src_bits = hweight32(cfg->src_high_addr_mask);
+	unsigned int dst_bits = hweight32(cfg->dst_high_addr_mask);
+
+	return DMA_BIT_MASK(32 + min(src_bits, dst_bits));
+}
+
 static int sun6i_dma_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -1441,6 +1449,12 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 
 	dma_set_max_seg_size(&pdev->dev, SZ_32M - 1);
 
+	ret = dma_set_mask(&pdev->dev, sun6i_dma_addr_mask(sdc->cfg));
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to set DMA mask\n");
+		return ret;
+	}
+
 	dma_cap_set(DMA_PRIVATE, sdc->slave.cap_mask);
 	dma_cap_set(DMA_MEMCPY, sdc->slave.cap_mask);
 	dma_cap_set(DMA_SLAVE, sdc->slave.cap_mask);

base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

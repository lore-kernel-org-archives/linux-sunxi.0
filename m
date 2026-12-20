Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730033;
	b=5BsKGbmCHzwjkUQJWmtDuxusEbIgj9ipczm5dqQ67Kch86vcMTVfzoJI60rJpqdXAc90
	 2BaIj9ONnpt4zm0UE9DsGK05qCOLlZ5wCaVOJebB+5uG61M2hURWwdaEt6z9uADJmLOYM
	 O0pgnBqGGUCM4lRONEyinJDfNEM2No0PvsdjEZurcsYG6VylP7t4E6ZnTilfdM6S7Fh2/
	 k5BtLpMsuc368OCwGxip3bPlPuFPLRIYPJkmyvg/48/++a7QMxaU4K/mHKzzcQ/cWxl82
	 EWq6pTNe7OpKacSY4hBvwMpxUvK63TUdesery79sACLKqCpV0cYtmEmmd/vmSGoMm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
	b=gGyQspIAEJ2GcmW/YyYnaxGvcz+E+LaeILvJbp2nMokuicpG6cac6O1YWTYvkcKtZFh4
	 r1uit89TIapIve0Cfzd2uaHhXXfeFp0TB9sq5DaqHM4j23BiJEe9e9iYYNodbc2up9Z+U
	 cdlGyA9KdnrtKvfSRdL5pJq5OKT/tatW1EoEDEylFE7kto4fHFhtmnzrCixuZRyxBDZNM
	 OgHhrCAq8/BVTMqpnaKG8lkLnaEA+Qaa1y/J80lDOs87lKQHmjmzBKm2Tp00u2DVpmFyg
	 j3pTX390kmUV1hJHPNNpHYLn+N4vcGX3B4GgDuA/BhgDLBMyRwT5ayUEe2DWYJx5UTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbkmptbA;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AE6606A68C
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4AE6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbkmptbA
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71dfc4c7511so1619605eaf.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730031; x=1798334831; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=rbkmptbAKGc7zhhcBcyhRjqhvARUUnXeeeZZo/a/OL+hFdzdxPQwRC4F5vrIr81bth
         A2/LmuwdVabjHs175oRQFzZBQo/R1M19a6u20Th1N76zL4GONktxSTPWfIMdagv9Eiys
         3IbRCLsRaGZuxwZe9mvfYd/TU/0BH0H+Ip1CEwz5PKMjzaPI46pbuchfBffi8K+2X+7a
         igqDzGGnH2m9xCnOiuH9BJuV/WHjzyzTuIKhm4Bu/eORoHIgxPVpg0S16P3QRN+K+91P
         x5CizntXPfOAec4MsaDsF+izJWiAIf9ez/t8iA4rvbaCB4BcvJ0eSgYs8gJkPo6fC9ua
         gGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730031; x=1798334831;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=N3Ncbm7lUJT9QFVRQBBqipmtlhtPNboOUw0Kaut4f4l7kppZLBZP/drj6FVYCy+3mc
         NDrDGmbVpTfAQK9YICZzMNPQ57CRvsqc+5DETvoCCyprJvoRO91NTYLZavSoM5z3jm+h
         OC5TbktXd2yS8W4XBpwXmkxYETYCeFSqPxq9KzArFB70hGav94ovWwf++Y2x9hA/hp7f
         URl8D/bBVZujViF9y2LmOD9wJpR59JRJUPb5os2EsnDl4csTNV3hi/CydrAHBBaXuPFX
         NS/O22jvx9ZMbnCriWz+IizB/3thWm85i5W4nqQfsScYHm5ihCn+mhk13tOb3TCnJZar
         jPHg==
X-Forwarded-Encrypted: i=1; AL+hErHnfnCfOkIyC1Ty6bLE24iOoN7WHD0ULrD2gGTConH9LwMh+lww67wft3t0V7/lOyggRTHBUafhDns8UA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvt5WmJlcUfTQQrJ78NgJr4Vc22ubNRFRf132QF2aSoDMlxnJk
	cHQlvutcx678RllSAQT+LeWGpp8RZNWLhnJeM4AyhHiLIPgXE8mr5a7f
X-Gm-Gg: AZFdTZdlvUB4qGF/miVKgFSswOQXoBVLE3EPKpbkSLNS5Ybge63lAuKRyqYYydKjIuH
	W93EYvTCk4swubi/oAAQtiY+Nfn1+i0LmOyTg/MP5MkFtLYr9ooVM7dsiQcYDlU+RI6+WdcbngC
	pP+0BrrdqwLkxZyZv8dmG/pCHBcysL20mBRID3IyoeyHRHZwYa1/v1PZEcSCq+mdaRZSf7Cyug9
	CfYaHeuKBL3P0A2aRIitDi8D0aeCY3NAkcvOAyV6Q7vxEi9d9UuM7ToYjwEQdAnOBiUxPsXz85p
	T2PraWHZEpSmA/+zoQNn9x8cOPDHYSp5T2nzy5YlbpNJ4uS8JEFUTjvdGLpkXp7H7M/yeoQlIbl
	nU0tRN/hB/4g/HF7PheKxfP0hvHJP+A8tPszhQp9OUO385i3vBD/JvVbOHZnT9+uLQUnmM48GVS
	RnomefQuiA1wh3K6DYh5Ta4lpeu8fNWGpiYXbpE0a7V9R3fjLMFpc1xGk5qdWq4pCIqRPT/XgHx
	Am17B0scHVELKd6I/4kXyGseu1Eaou5s3xKbDucUYvuKRka9vcSq0Eh1Q8VgECIktiMIOqaDFXx
	eWgD1DrxjbN/02vJNZS8HcuHyyPErFyBbm7IajOmRonmin40UwtPSuxMM7BkVD7DBhHx1dSJa0N
	SOCJmw5Kv3d61urh1ZPcGkPpDBBh3F2KpJxeJsRqQEe6ne3nbLBS4kygSby/mCqlJT3BoG/g3FU
	3QYNHHSdRlaYg+iemeIxJgmsHJvMGlvrZdMowT8jWNVjWliknp1wcb6kR5I3qK/XBr/KK8aw1qy
	tOzWlyE1v5prY7pqV9W/a6TDZ0=
X-Received: by 2002:a05:6820:a06:b0:731:b8e7:7d12 with SMTP id 006d021491bc7-731b8e77f4dmr538866eaf.27.1797730031596;
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:24 -0700
Subject: [PATCH v6 15/16] dmaengine: sun6i: report paused transfers and fix
 initial residue
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-15-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

When the 8250 driver flushes RX DMA, it pauses the channel and checks
the transfer status before terminating it. Reporting DMA_IN_PROGRESS
causes the completion helper to ignore the partial buffer and leave
rx_running set, preventing the next receive from being submitted.

Report DMA_PAUSED for incomplete cookies on a paused virtual channel,
even if the caller does not request residue. Keep returning DMA_COMPLETE
for completed cookies.

The same helper subtracts the residue from the buffer length to decide
how many bytes to pass to the tty layer. Reporting DMA_PAUSED with zero
residue before the first link is fetched would therefore make an empty
buffer look full.

The current byte counter belongs to the fetched link. On an H616
channel enabled while paused, the link address still pointed to the
first link and the counter read zero. Use the full transfer length
while the first fetch is outstanding. A cyclic chain also points back
to its first link during the last period, so keep using the counter
there.

A submitted cookie can also be waiting for issue_pending(). In that
case vchan_find_desc() misses it because it only scans issued work.
Only read the hardware for the active cookie and check both queues
for the others. Accumulate the length when building the chain so
neither case needs a walk over all its links under the lock.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 19b0a4f5632b..71761f549de2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -406,6 +407,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -425,9 +430,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
 			       dma_addr_t next_phy,
 			       struct sun6i_desc *txd)
 {
-	if ((!prev && !txd) || !next)
+	if (!txd || !next)
 		return NULL;
 
+	txd->len += next->len;
 	if (!prev) {
 		txd->p_lli = next_phy;
 		txd->v_lli = next;
@@ -1069,6 +1075,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static size_t sun6i_dma_queued_bytes(struct virt_dma_chan *vc, dma_cookie_t cookie)
+{
+	struct virt_dma_desc *vd;
+
+	vd = vchan_find_desc(vc, cookie);
+	if (vd)
+		return to_sun6i_desc(&vd->tx)->len;
+
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return to_sun6i_desc(&vd->tx)->len;
+
+	return 0;
+}
+
 static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
@@ -1076,30 +1097,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
-	struct sun6i_dma_lli *lli;
-	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
-	size_t bytes = 0;
+	size_t bytes;
 
 	spin_lock_irqsave(&sdev->lock, flags);
 	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
+	if (ret == DMA_IN_PROGRESS && vchan->paused)
+		ret = DMA_PAUSED;
 	if (ret == DMA_COMPLETE || !state)
 		goto out;
-	pchan = vchan->phy;
 
-	vd = vchan_find_desc(&vchan->vc, cookie);
-
-	if (vd) {
-		struct sun6i_desc *txd = to_sun6i_desc(&vd->tx);
-		for (lli = txd->v_lli; lli != NULL; lli = lli->v_lli_next)
-			bytes += lli->len;
-	} else if (!pchan || !pchan->desc) {
-		bytes = 0;
-	} else {
+	pchan = vchan->phy;
+	if (pchan && pchan->desc && pchan->desc->vd.tx.cookie == cookie)
 		bytes = sun6i_get_chan_size(pchan);
-	}
+	else
+		bytes = sun6i_dma_queued_bytes(&vchan->vc, cookie);
 
 	dma_set_residue(state, bytes);
 out:

-- 
2.53.0


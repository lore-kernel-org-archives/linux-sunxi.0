Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730023;
	b=LiRpWQOTiqdkRHTP6L2X6iEoxDHw8oi6iDg3qKlGb011lKt2EW+O5M0teaWACtxWP/+g
	 mhCRhCjMbhIitaxi2ot24umFWUKjM2JLWekXL3BtUx5y0KygOcOwF31j2qizOrm+mkG74
	 Ff2kiWAKEAD16kkdibG1KlpjoH5iwaLlVFdJpKwq/QJXz898kUBesatTJi6HcGtFgkXPM
	 dZr10sLqch15MWKysZ/281IEy7L5Zt0Jcg235A+ymgRRzYkabh8X2ZfauFLEToxKMyTi9
	 li/tpyRKZjrhON4c+We3ZAwsv2RlTGDVpDF18Jkb5wt305Fh7bkKnhbZhkJIIOMW2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
	b=W0NLAjC2+v2uSITUEOUWYMXghvblPSyoIDjY2BMyPH7bLfITeLdvWy0GIj8nyshXofi0
	 1QRrPF7Re/i6MBo5z7yyDl1yN3RM4fo4eLRo7IwxrxLock6jRh5p2YenUlA5w9OYFJRDD
	 +7Cbb5nTtxAp1JTLl0JW3tHU5kAvRhOt+gG/WdAPD8pZ6xjRfvkZiUyltbBq0Cb4gkwF+
	 7/cHUjbh61sOWNnn3dvnFFGm0NcoGVlJ2s7hCP3WWzM0Gz6s6ccqG9JKFPShrcJq8RRQU
	 +mvyAKRlQp0rKfJnzDgjj0mpfivdV6SdwgOIgidNwMc7U8jjHcZ795j8V8Cj3Kbv0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJK8pqHs;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D204606A6A0
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D204606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJK8pqHs
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-732af8e9c59so24494eaf.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730021; x=1798334821; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=nJK8pqHsRBkV/0/TXAOeL3gfLJ7Yzpk1wmHuMb7M6DqUe8MXKoZ6OXS3YPR22t1yiQ
         +/ipYWI4MdpmTr8kV9tp42lohFdQBRRZ9LIOOuiHypSKq7DwFtbZsdavVvy0E2znAmVW
         tmlXSpp7iFkphDOkUkhCEjIXWz1CfX2UvgMFD6s+prJEyFLkd7L+01RsrIt3j5ZZNpGu
         DfaKBDk/YfmTym3L0fAw9lWVpdL6IjNCRZ5w7cHJSXGMmPLsAjHWpg/rxiEzLsYbQeNL
         iSe2SraG/R/4/HVWim4doFKfbrrCD8qRniMuUMiFhmshD/WEqj2NG/OC2XrEOCDFLFvq
         LdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730021; x=1798334821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=lKK4PIY/0nM3tEHtkzFwxPoIOrygAK+RLchImwBHvntN045Rd13VBLWQNs/rDgtwYZ
         bhdchUOeF/Ct4drlvIN9oFYFKYxXOCFvZN3LIj35fWBx2IBmTk4YSwFaYWCEN9UIFrNf
         PKXRdhHT3s3XGyS4777XUe8wCm/k5xTwEIvo9QkvI8xUHOmmRzXL2fvVqGMGPrFdfp67
         poHEx1363LBxHNlIRC+TB0JAnUfGb7Dbwz0itUjb2M9K4z7/TCTGpvoAcg/zG60bt6Vx
         E8t+cBX9+/1lt6Vs7Uh/Gf434vngI2GZUwx2WFxAOXsr9hKAWNCt5mbrg6/ZGn/qIOdQ
         GPvQ==
X-Forwarded-Encrypted: i=1; AL+hErFqPpNQkMfA4hnLQPVujUsvgBsLK90TLRwKmwOuSKE78V3uitiyGWCcJ1+Thz2cNNU5LQqRtGSzcKyEbg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHAGYeVRQZ9BacNc9ssBLnW13eisZVNp0vH3lhXeHIfaAp5Bbk6
	4BZSxYp6hKMVECU4ImuipcnlCzkJLFlxNYZDtnKRkJ1pnzdp0+rQZT2l
X-Gm-Gg: AZFdTZfCf5P4krykFPO3lX6osaqEU3LIh4qJjKSEaxbtlxURsspo3+N+dYO45NFwKtf
	Cx1yrcF6130jTkADlYYAOF2gXg3Q3jWtJMRWqgK0LblpP3sbn6EabK5P68x3vS7A8MjBuDqCDcV
	EyEXqmN6/XZeQdxkL/Z5HEPWarVX3wFZu9JVH0xXrAxzQHFVD7K/XgCV70+kK1TDQGJMjsp6P9/
	NwDdz+K+8ScGlfRdcUdHg5Q77FE4rsHzNE2f9vKNIleW7mmarpIcYJ11SdS+aYt/9UiD/zvBJ88
	iWlTMcTjH4bbOs5Dy/wKaZY4BDLYmq0PR1nO6i6w42A9X+LpuvAlq+CD3KWwVv4cDpxgoDhbkYZ
	N6eX/pZMyjLkI2QyD446a8H6/fWvmU77G3wxL47dLFYl8btRihgS8fGwhPNhW756Rre0PWLz9P0
	YNoIpLxz5enFCz6sasbxENxsFbVIOtTJFycBpeAHpnnSvZe8q7hrVPEGxbCXtGo/b5r4P6BpCa0
	bdJlHgIFfAD9W4RYCOEPWCjQIvzm2z85c+Jueo4eXLllmpPZo4CkiTwuTWS1WDZB4z4fQBXMPoc
	lmfoTmSPhgKHQ4cmpEXQ4y8v3dgTRXI5dlOYGYOIs/l3Z1I3uup75nXhiZOJDB0b+fXsmBymse1
	V3AxS+Yjk+A4CBzLeUF68di72WRB6Oe90r5/FyAAVZaF5clv/jFwTlK/IFVg5nBDTAsK3gbjyED
	yqj71gUAQWcgcLEVNjYXemHz9v74c0xRD8jPj/V21b61e+H1KGZ0GES0QRVMPDitKOocBUva8G+
	cpc
X-Received: by 2002:a05:6820:98c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-72ec55da4a2mr1978485eaf.29.1797730021319;
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:15 -0700
Subject: [PATCH v6 06/16] dmaengine: sun6i: detach completed descriptors
 before invoking callbacks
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-6-46216713522a@gmail.com>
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

Finite completion publishes a descriptor to virt-dma but leaves pchan->desc
pointing to it until the allocator runs. The virtual-channel tasklet may
free that descriptor first. A residue query for another incomplete cookie
can still pass the retired descriptor to sun6i_get_chan_size().

Clear the active descriptor pointer before publishing completion. An
assigned physical channel without a descriptor is ready for the allocator
to start its next transfer or release it. Use that state in place of the
completed-descriptor pointer, so residue queries and termination only
consult descriptors still owned by the physical channel.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index e66ba68cd091..cd5ab3524891 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -498,16 +497,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	if (!pchan)
 		return -EAGAIN;
 
-	if (!desc) {
-		pchan->desc = NULL;
-		pchan->done = NULL;
+	if (!desc)
 		return -EAGAIN;
-	}
 
 	list_del(&desc->node);
 
 	pchan->desc = to_sun6i_desc(&desc->tx);
-	pchan->done = NULL;
 
 	sun6i_dma_dump_lli(vchan, pchan->desc->v_lli, pchan->desc->p_lli);
 
@@ -544,7 +539,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -591,6 +586,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -610,13 +606,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		     i * channels_per_reg + j < sdev->num_pchans; j++) {
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
-			if (vchan && (status & vchan->irq_type)) {
+			desc = pchan->desc;
+			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
-					vchan_cyclic_callback(&pchan->desc->vd);
+					vchan_cyclic_callback(&desc->vd);
 				} else {
-					vchan_cookie_complete(&pchan->desc->vd);
-					pchan->done = pchan->desc;
+					/* Completion transfers ownership to virt-dma. */
+					pchan->desc = NULL;
+					vchan_cookie_complete(&desc->vd);
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -992,7 +990,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1008,7 +1006,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0


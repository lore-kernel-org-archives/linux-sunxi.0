Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379432;
	b=FRyGzGwYKcJ/9oQUWFiCh6zBBW/xhKf+nD5yiVEUcHKSEEfE/On+lZiagrwO7xM8kKsL
	 BCaYzx4OEFEYSi7vEi30CVB8s9iN4iYaZJzkyqukEQ8B936x24FgW6KNZ8Q52XJzwgKL2
	 hk6kmKOJi/s9WjuScsd95n8m7irVSXIvm9g3K+SFPm2Kb7rbA003ZG4IqZba2nUoidQtz
	 m829wTTcP/2a8X81lYdkZMlHXFe2OvZ3+j9Tpw0NIimq6iDIL9k5QVQ5nSIEwJql149P3
	 SgYwO4tbKe+DrcgxqLmfNhougo2jCvOSKMs1HrQ5HJZHXfFzkyhNtIDehpULF/swdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
	b=hTzOzkw4W2KVtuiOGwHjV5RTXTE/bXASCUztn/WgaH6Xc2UbUjO494AtlKnjoWk/zq8v
	 u8zSSVb+8BfbYz/HMzjltZpbPK+ADZCHOfgX0V1nerILsZW1hNZS+lRdrl19eIyh3n6kH
	 uSaUm8JzJUOtsXaNTckMLMKOwkeok2IFGnBSDNJGFri1wgX1AS0eeiOkYd7LaH2A2kyjP
	 7q8uhkLVRqemzY6ztfQaWH3/bWgua9upsBEZVuUP25TPSe6+wjtcAyQt4qut5aCL5IoEW
	 pFeGqLSGpr/SnyJah7Dy1L2riBigBY1xFuxfeCRRQVjtrjAipa2XVHaQz+1R1vDSEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPAM6sA0;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A14E60A3835
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A14E60A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPAM6sA0
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86588998470so942688a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379430; x=1797984230; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
        b=bPAM6sA04Z83Wqymp2KZXyh5BEBGKOPsHcMkT5XxDxlTavF42zMS2L3AHU2XM2NcCX
         TFXnNXmDKv9IhQr0helYITeVOgfQutPTSEUTdFlIEHLiB+NgsgYQNFnwTcOkJnPVjUgr
         bQumcvqeY2Zqu8v+S72+zD6+YV6wHhswKWNMRi97cWBaUJo+yoq7CuyOe5B0eM6hZSRz
         84UXAFXhn4CLbTpcDb/MYrYJ5TKUyfUDpRLAkqsGKVRGmCJuk5gX99WmeWyMGsiiZNxj
         B7rso+po98jphLdSSo9j9o6FvMoOjAZC8C8RTLpnSy2zzRPHs3X3zXWdF/xlbwBee/+X
         Q8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379430; x=1797984230;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79/jw4Qk0KWP3WoMrfgh4OEztL4XSp3FICFP48GnQLc=;
        b=a8qIsZRiMDIjOez2wRSTGjWAMVf1ZF1sK3L2le7Bv7DdLyS/dim5kDm+7ikhqs2Fju
         ++g7GCwVr3MLa0m8BohdxGNzklZZ8R8BjXBx5YMToSdBmeY1ecKP+k35dcHtBColssTv
         dqYCk9lQSGr1363pCnulCI9txK842n54dR2QE4Bpw47DM6b/LNQloJ00yGqFUlKv4jTc
         6AANQQv4fw5EEmiNc+GYfJE2+9JemcSEqxOjVYYcm0RFzo0vWpmVlo1tmrKE12zQi+k/
         Zho0FfWy7If12g0OF3myHC1tdmklrMU1enKq6aOlRmEbJkadFszr76g1ZKIuomL3hqiG
         taqg==
X-Forwarded-Encrypted: i=1; AL+hErGR3CGvnk3apinhaYYUC191xv5DjevK+W0FVZNAFyr0SGB6TcbF5w2rIxzzK6reY5zStX8dMyRQ1Reaaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHENzZsED9GpE4cIF+XkdbBzmJja2+KlcLGXqCfMFQUaRcdaesh
	AV1iBnWq7uov0Kh0q/5PKWd/Iz6suC7v5YstdaSh7OxpDKgmC6UONHRB
X-Gm-Gg: AZFdTZcccIob+9pWwGVcD6xsQtK22ScrAfyQMj02AnlRC6gXTEFmppT6pkqbbcxBQzU
	U8X8hKAgKQISpP+7ldQXbD/5m0vwB3VVrdTAhH/Of1mDoT/N9Hbm/sCSE7snIsluG4Bz0wDYYgJ
	JlzF2I8vIzx/jy4vxIt30WsNQqTnlUoDGWwSkUDj1GZy8SIu21MxAtiWpFoi6C4YmVPyOnMBwCV
	c6Y9cYGNOCoTjhN8McMFOe8aYLULEGUGLSNvmv8m3NfLAEl2kHgCoa6+GORndhBdB4v7zkqKW1J
	V4ujFWRjvejt5P26VboZuUAugN8fxQuKb/4XfQ7NPYi31d++RUzWgRPacndVEFwAKAj3mXFYdx8
	TUNoDBxYza/CrFBiqLoOAC+LSLl9RmrcZ91hdo6c7JjWakkES4MTEOjm97mZR2rJ0BYWj4CrSOf
	NpT32d+Fu1FgU+t87IOJGXvUKG4X6QpFKjV9U5CBAt2u+hcPawEPwrK0Hph0KOF2sAHd5ufg0+l
	AgSeMvOQ3NIzXiaqaXIs2G1AxNWmQ0MltSuwXPiORz5RCQMj2d/K+tJdQ4MRG1x15MXBQeW+PuY
	xLv1dSBg17PTVLvQ7Q/yaJsrx1ctmWbMcY/fiEKdd6VGW95pTMyprDDuHq9Y+TJjkPMiHvLSy81
	yK7++akyWGWVp/yWi5X/ihRDDTPpbXO5mDcYroa7S+Cl1oPud7YHB5LdQtQqQ1cMPDWNCKJu28N
	Y3Fx3rwNE3FsxTEFSeduljntWuqkHfj5S8QxSeBYpPPzW76xM5IelkYZNsMueHPFpKirI0VlG/1
	JY=
X-Received: by 2002:a05:6830:230d:b0:823:38f9:ea5d with SMTP id 46e09a7af769-866196b9fdamr1106910a34.11.1797379430212;
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:14 -0700
Subject: [PATCH v5 15/16] dmaengine: sun6i: report paused transfers and fix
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-15-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 97697f9e613d..0f71bba0cc4a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -400,6 +401,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -419,9 +424,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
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
@@ -1053,6 +1059,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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
@@ -1060,30 +1081,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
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


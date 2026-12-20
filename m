Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730019;
	b=PNABZsjg3veYd7dojFxqM+mcz9dPWTTYcSxTJu9UB5bQKlbCUaApjnmvkiHQq7Q3Nn8c
	 UocvZPjOZJQ9VWy3VXrNR324WbGPeQO5ScWm2LELQktBm9NxR71Xb6vulYdN1ofju/+fQ
	 e7lpa5iCaIljpQcgpd+z1Hj9+V3g69Gi5jHY91YukV3ajrTUFOCBDsuiw/Udhf1sIaG+t
	 QxSJ+BGZWa1ul7cdb7nP7t0vh+kC+Kao84EK+D8b8bK18029L1ICr9ikx7d3g3t8/KWiQ
	 gRzbsqNzL4nbMuxjIc3jqWS/v+BJzL+cy6UW/jA0FJTDiBTtmsL1xpzk/VI+L1iM8hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
	b=X90CDgBcOcvFZP3K41ANUWo634EKV2iS8+pLP9MMqjEzKrv0w1NI1M/6XUPaBqcWUfV+
	 GEG46f/xWTR+puw+fopLYhXPNYUSY9AO/dN6bNHRAg2zIeZuOIGzFSPJkZHIszX1Xx8V7
	 vSAlY5h+YY7i86+EgsWMbWXXCrtEp4T5fGG175U1C2ve2u0kj0xZekzaN0S8mmZqesuag
	 rgTuwGurOiGFc0FpSzgwn0qhSVGpaoousdYnGlPQfjnjZvg/N9dSu54cDgdMYAPj5wMBD
	 X2dRtk3XdZrj1/PKOBcvlrkP7uRGpcNypXds39R9ayaBf3RjDeUQpcJO6SLphKE+pnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXQJ29w6;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20B8606A687
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D20B8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXQJ29w6
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70059e4dab6so1675136eaf.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730018; x=1798334818; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=kXQJ29w6ce9Ts0MAPOlBZC/1OhlB8E6LThGWIVId4W5vvhq3kk30b7Q6PEUn6IeLiG
         RIYNEKhvEXY4e+zmMNE7n2BbWKrWAcsDWvW8FxfutJJMddXCfIDEMPHm/D3zOi0NEJhB
         W5QwLotP+4eTOBUOgG074LeHV5fd8zBU7kcWCHAtphFRl/5SPagPyXOsoS/I/kQU5I0h
         MKB0YyYzQA7P+KgAk00aBs8Lf7iyYuV0xzq+ZFFy94dzMi/otBi2VS8xEalNx1sE2Icm
         AJgkPjQw0Xt/Titzva76yru5mM7jOwP0t5GB97ZJmV6iDWC3WWCzYuSfSmsuHpexFWCl
         ZvQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730018; x=1798334818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mL8jIi2fLCtzKqs9D0WHfRqg0rvankiwDuZ/AboC+zM=;
        b=rZOg1JKcg/VoU3PgsqCxyumSR9jEQ8BlBDO9+PyqJRFogf2UJaS5qLm4InAYh/HhJm
         eWnNNzWj6FOmPtLJ/4hUC8Hys1fVa0P9utKLKL9Q7sLyeaIF8eWGgCXz7miGfd0bQK4i
         CJs7KODItbujWCgtfTpUWhkPJrtSUNGHI/54DO1pJJUYp2S9IkNfAjgVHKMzlSu9xoge
         6iJQTF4h+tq8DoSDHOkHMsvt/TISmDisV9uS/3QSi8t3TP6kBRIP0AxrOfFlz841/dDI
         3BWu03jKZYIt9kYQMXRPWDirZMzu4WIGMXf9BXOd3Ye1EN9Z11bDYv+YUVmMA8CF0EGk
         55xg==
X-Forwarded-Encrypted: i=1; AL+hErELEcoWCY1kUUVp7+s13PhDsr/DLvGSrjKeikabEMHRM8cNKNTBfQTcXhBPSXZjDZO0vWvqDYf/BRH8tg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyLi2HNrhI24jas+pfhoTgkVUSHykM8y76vkb+Iz7OYhpCdLXS
	mvQiySYs1UUPOUW+i6gfVy92fRapGxpGSAWTQTjIplcd7D2o+F6zi9FF
X-Gm-Gg: AZFdTZevvA5WtA9pF+wlbnuy+25asw4oKTnOoYY7t4/OG5Ujk3PLlAQXI0L0iKALxPh
	Cf80PoG1TxN2e/7pzwmDIW5ksuEM36T91Apwto7gHwO92svVlI33hNmryUvutPXnXWp/24/jTNv
	IEOSiZuapnmh96GgNDeHso2MHGY9T9VGmcIkv9kVI2s4B9biXcKT+eIfDR2s8ezw8aRa6M1BFr9
	CCUosc7WPYZCocs/TLYgx18gaoBXbooAc2hVZ/K3p84rhNJJJq5rEJ5gzWxKYvcWuBgIJrw5Z3K
	EKSx0qNGLdHbhoF1ipKWHNORSZx+0BNOspuGWcranN0TRzAB0JrnRlLgt/i8o9nIEcxGZ6Q9aXb
	bJUqeal9XZmZIx7EGBXJrkbubhL+F187xNeYaZPT56cUpxuMUr2nM9jIGOJs5u/LehFW8t7Chn7
	rq3MajcKIe+oJPHtLioC686cQAn5XYh1gvkmsfvb3p50iAxOxHdfgC62XHu6XyTGN4yC7zryKQ4
	WjbJzfD3dqJk2qV2ooErjQGUtKSzAGbY+oCKYRCbyu1DPA8V0kpDBL6ma41+RSqXneVQUQOq+HW
	AidPokctuz7EbwNHXviqS5TpBdu+DKcACgR7iHQVHQE5IFGynjXSI1ZW0gHhmqY0z0JBr8AeH6V
	lO1NS0IU+5foXxzUGx0YgKi7mC59gAItTatn0Xdli3z0FutkwEdGCZSbnSDUPBNbxl35OmSxtV0
	j1bq9aj2jwFSYoRCpRDPmWGGamROlt9/+YdaE1HciDy3G3hoCX/uCOMHrchl85NBAKahg3UBHTM
	8d0
X-Received: by 2002:a05:6820:1898:b0:729:2561:d6e8 with SMTP id 006d021491bc7-72ecb2e8ae9mr1853300eaf.88.1797730017737;
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:12 -0700
Subject: [PATCH v6 03/16] dmaengine: sun6i: handle the last partial
 interrupt bank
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-3-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Share the register dump's rounded-up bank count with the interrupt
handler. Stop processing the last bank at num_pchans so unused status
bits cannot index past the physical channel array. Use the configured
bank size for both limits and the physical channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 6fc3a587d622..14daf3662aab 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -247,6 +247,11 @@ to_sun6i_desc(struct dma_async_tx_descriptor *tx)
 	return container_of(tx, struct sun6i_desc, vd.tx);
 }
 
+static u32 sun6i_dma_irq_banks(const struct sun6i_dma_dev *sdev)
+{
+	return DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg);
+}
+
 static u32 sun6i_read_irq_en(struct sun6i_dma_dev *sdev, u32 irq_reg)
 {
 	return readl(sdev->base + irq_reg * sdev->cfg->irq_stride + sdev->cfg->irq_en_offset);
@@ -269,9 +274,10 @@ static void sun6i_write_irq_stat(struct sun6i_dma_dev *sdev, u32 irq_reg, u32 st
 
 static inline void sun6i_dma_dump_com_regs(struct sun6i_dma_dev *sdev)
 {
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	int i;
 
-	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, sdev->cfg->num_channels_per_reg); i++) {
+	for (i = 0; i < banks; i++) {
 		dev_dbg(sdev->slave.dev, "Common register:\n"
 			"chan num %d\n"
 			"\tmask(%04x): 0x%08x\n"
@@ -589,12 +595,14 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
+	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +612,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
 		sun6i_write_irq_stat(sdev, i, status);
 
-		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
+		for (j = 0; status && j < channels_per_reg &&
+		     i * channels_per_reg + j < sdev->num_pchans; j++) {
+			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0


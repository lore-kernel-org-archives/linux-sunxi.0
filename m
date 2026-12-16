Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379417;
	b=WtzhkkjDV3T1zZnUnr/PTEgadpYfqY2pAUIqlBNhQPNsfV0J/sNcwzKxxFIFLCOWiKEJ
	 HCyDluULGLHEKlN6uGvFgAbEV8OqA5PqE8hx0LsaoV8jCIBGmqvCz/QsMaWmHotS6AtKz
	 5aDVAagpJNtipD1XRJYPJ2r0mpqjibDzL8dcwuKQrqdmez2VENi1G6lGyo9VN5vGStNf6
	 oepC5kt/UYoNqLmC+vkxeT4lJddAVKnPc8V/lpa/nOwfzV2JxxiTIGYuChvDtGQasIQSy
	 JAoDr2xMKOebgiHva3dhilQKuo+DGGlLyuLyXK9FXJmnLtvbkmC+EHYZc5FmWdqMb7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
	b=nckcu3jz3kLhAGkhmfWgNx4iCfhvghWEwYZaHin4QdGNL1fEGwulWJpuA50jL/cHdIOC
	 i21Qk22fkYWKLra5vTG28nIcaeMNZUNQ8/VoM4bi/mN4ZBG9mqgV2IqvdI/G2Ra/GOcpb
	 zOQqt8QTZa8IhNCnKEdfBm/1u8Se92/aZAKU+B0ymTLtFfbBE38Q9Vlq7Bm5leA3UC/W0
	 v57h8vI8i3DlTmbtwlDJlmTMsrnIw2rcVisd0ZFXoFsM5rdxJ+bX/lqkjYkdkvtHXc1hG
	 R/OEqc8QorHqGnY26cW0HP6l6loxDLKdrpKdcb5QopEh86KhuZS5DsTcVgABHkjWktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs+PUXpu;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A899606A6AD
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A899606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs+PUXpu
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-475920b9ca2so489907fac.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379415; x=1797984215; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=rs+PUXpuN8fnj2eP4tnQ1DMLRgsD616sb3kwT65UWF8mZMj9Yk2cm51D9eyaI2/ad9
         Ecw4/V8we3WcVPzH8t8h1Qhwcn5EUJUljV5bfyS/iopN3CycTTjZiibWHrgTVF3CemZs
         Ruvy6QTrW7KkdUIQSpopolqx+TDdpO4JH8QaXjjH9S9I6D+Rdl+dfmiqnwOMyvuhwNyd
         KZRbHWSrgkQ/FVKDYHp9VoKP1P/MWe/DrkZxxfbdY7jE8Pgg8vaT9klodjzIu04I2kaL
         EFsRwyUDOYLQ1dtyuZO0xxV5NwN2fxY0CpZNlS+edhppvGFkH1AaF+Mix4Mvp42vVUVy
         Cpzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379415; x=1797984215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=DWmmagaBzPffPe1+8Ki/VnK5HsTvpdXiFWXGhRDMSVAJqg4zxNq2ng2txMje0QCoJm
         0FSwZfZhVtslmHNm5lIQRGsFXBm+1NMF+QjlaJlhK4wGdqml8plWsMpYi55CTNHN6Qen
         Qe9u5TKJmhMjIaYIIAQOY+0FbFyvcAXhzetmY9UUT3zrEpxkYhIgg/BBuwAwfi71xf70
         gKc71IV97xmfZi+wqyByrBu34DCSpHOWjuxC73uSW9FFOO70ERrE/0I+fx0Zz3kfqJp0
         hrqPWCeg5OtJepg2TgCgaJy5pSuCbLhsHHjudZ/h7/BevoBb+GIahiEAqefWvQSBLT8w
         iKvw==
X-Forwarded-Encrypted: i=1; AL+hErEnh4RA4+hwdac/yrOuXQbh2rScLJ0f59G0PSK8yOltagETLRKwKZhiPKQRuHo2FfJ6JmCb8zPuj5jw1Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHM+THfngwrTvuRISal1/tskD18M0Dl8AfXuKDR8o845f/DYP4
	GTWmII4kJ6YsNwGNEO2cOmnijgCaX5oDYnA51acQtyYDCFQddHZUuPJb
X-Gm-Gg: AZFdTZdbgJMZbGFRLCqmq/lDFrrT+rk2XfdU4gkqfDQveWZm1nSydtvcg++NpwQArNI
	sK1lvCMCLt8BQmX0/N3e7VXcBrk2U4LbJPHnhVDKejnCjAkO3J1HV26Scvis34wzmEWcClt1Qa0
	EBzdaXeDF9EW9JRR0/WnXb4yTGmjWLB4eYV6ngGMPGLYzIwWntR+cBYato2nDezm4g40XwzxIDx
	/8rravePJQBYEqiaUznRxasD8WNLC+YWBwc6A98lP8q0QD+4P3vQ70mkLamCu1Q86OP0wNLfk9i
	DIc0ZRhZdoJJnzzigOee0sESVYQE5FzRbe73vTFD5B+dj1mWLQefidlehf8WFkyfP8ZI/zRdKNO
	0K1rc2bJQ9YJdBIDNa4zkmtANE/wEJ1LmOPeS6PZDijE5JLymfgZnkM5e0ClTp6UWzhk5JbArm1
	JI8c8ByrS8N/MXuP8kyLfaDfrdxC/n/fS4519zG5ogjK7wViE5Vz/mbbB6h2/LJrTT+7BMiAkRU
	AQeEVxNSL8KuPz9qteAzntSPrgw6mSyFCdIhOXWpk0sa2mbpBqndlqDGOe0IHY06iwMswDl69Vk
	dLXN0Y74wBNMj9m3gA4nps86wNjZgxb4vYErRPYcSG7VT1uJenyXGdNHpSCTSrKOD9w7RVzAFCk
	VjOZVtzPRjjqkFQMcR9hT78sR1MmgqvaTJJnrIOk0MZAeyqxpPhBYQYE9IO+t9Fu697tcsd1fpU
	Ywa6gjJifG/30m9z8kSu0iETYTMpHRWWQKqN4+c8qHhBsE7HD1MvFijwZV95FnVWt8yHwzuL1iT
	VY=
X-Received: by 2002:a05:6820:907:b0:71b:8696:f9ac with SMTP id 006d021491bc7-71f586cc336mr843733eaf.1.1797379414661;
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:03 -0700
Subject: [PATCH v5 04/16] dmaengine: sun6i: handle the last partial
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-4-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Round up the number of banks to visit, and stop processing the last bank
at num_pchans so unused status bits cannot index past the physical-channel
array. Use the controller's configured bank size for both limits and
the physical-channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 885cb237b2b9..9533f3bdb949 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -589,12 +589,13 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, channels_per_reg); i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +605,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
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


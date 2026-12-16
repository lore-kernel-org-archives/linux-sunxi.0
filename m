Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379414;
	b=yIGsSDW8RhzL+YtsYRTQ1L2nXxe1GKwEh3dsL+lKczZRQa/rnL1PMwPkXCNvB0DMtCN6
	 EbR3Am401gPqYluCgxPLKYqY0j6cjuIysykWA7WHcLlHnZ+I7Wzxfe0EFiEKACrTklmNV
	 jMTUxzQnd6Whu9FwduGxU1O78kABXYVNmeKgWskHDeVFGT0VHxQNW7Xj1IlNlRzpMnsH1
	 im+IoXseBngFgUJa6Msb//OP4YekHpyTX4PhNxsdP1Co//n7E0OxG0RbKRJyL3ImlXgxc
	 w2t+coYX7rSzRqQpd9PPcc8jnWZi1q4DJA7RZXbnb9eYIG1l11c1K86+oPNpLottlOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
	b=DcZUFit9P0KgR5vdCyAxrv1uTIh94vqjdfGfpf4YVseASe8RY82AnPHBq5G3LazNuF7F
	 bSow/gzb6SAuRqHIURHDxIM3Otu+aAR/jLR5kO6VCIcHQoeHK+jKm8aXUV2PtlS3ay2gZ
	 WQoFNw8X/rt1p/4ooxcsQJXjLThmbEJ+4fS+dlcK1E1fi8/cuktTm2enOC05KPtNyvXJj
	 wyz4/GOSD3gFLFjLe/KjIEcabOlqTi4FIqk8qcjcm5O+IDIr+n6jbhh/vyellwphlaWx3
	 p+gjiDdcpqWQ2yzyapPgK8zJzftEqg1fYvJHFnhOgzpATUINGbMLreAWEVhBNhf0Bwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu0FVR9Z;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2452F606A68A
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2452F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu0FVR9Z
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86473d9d91eso677846a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379412; x=1797984212; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=Iu0FVR9ZC0AigcWzqnNr7hKVsQRmn/bSUCBC58eaz4Lk7tZMt+bvnb1TrOYpskAS6c
         67PRy7RfJj53WYksZBVvEO7UEeFUWISSsKikkNqfl/gY6XEBV9RVgOaizyPXq/X7sBLu
         b8gBnp4Jxcb3Dk3HbUgBHfB17LmnDt8LQkSIQiNDN/AgA9xE3NTeqkByr58I4RM3Eltw
         pq5nNKK6J/F2pIyK5EkkHv5OLF9plKGX9vlB20I7PNWJf7x0hW7bIkaE9dDPdq19BYFF
         Fi8Ttff91oKOFyRIroGxzCjgcr55QZkSouW+/St8kfoXlyGgFC3xK2W4MA0BvuhA9z/8
         l3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379412; x=1797984212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=nmT6PW/cYwfedrkmlZW9isTMPI9fQfLJt/IIsXgKBjtqYbTsSXGlP18avB8wwGxZA1
         zQGJ3JNrOGSv03ZeXtnrFlcu2WoS65Sb13eJuar+fkebaZv32dCaoU6DgzIAhdEeQBw2
         w0UN84h0oPg5TnsxNnQ7HINn0Vq/2O0zAMkStr1/N2VJfo3nCHq/5TI+F/Oj/9vv76/o
         cGyJR1tDHyqCbUF2ka+EhBWzWPHFRsy/1IJGWsrU+vgz/92aorntu4b00k/PPWjMqDfO
         Jp3gofKewWHpH/XxKHubsTf3Pwgr6pLVxmsRr7109dHZ4uI7lIAjDJHrF/zaa5Ty9iDF
         Tc5A==
X-Forwarded-Encrypted: i=1; AL+hErExRpuZ7+tQBo8qd4xrMBrKv3ZLm0MoELhbC/yNxyxeb9HyhncgrxboeQPw20HuG31ymjcCt46myNqsnw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGy0KOQojE3f8E3FFUXx3MRzj+MoTmn8Iy4pZTIjoz1dxyg/iTT
	kxLdLjfrUuapGeJBDzOAy/IZycHMLR0WurQCdX9DZyo3Oe4epmgs7S7d
X-Gm-Gg: AZFdTZcMZ5RwkzjdD18YpJ7GdL5eQi5dknzZYks+ljtbgj5KMim36aZQIkq8UQiJ12S
	Gwt/LpEQcrjVXfECxPr0ZE6FRib+MKY6DsoXobNVYKyLYMLxxWW2nq/jkxkiMURFoO8exmlCb/i
	1qzlmR/rdpcFvNNIn3P0PlC8zGhXKCKfWBOUNt6XWDslDRafSqoco9H/zUELTRLcM0RTv0CraDi
	dcnfvvcScxMU14FZvr8cxfoL6I+E1XgGh81txJC5/rH5XEElMfdxODvDAYyoVno0oYro3s/mW2p
	7ZzqDbU8Ndr8RpA9y7aavtB9blR0j7l+9ZmsPgj4hjUept9sFMzv01TZzUWldVN7WJluTYtHXho
	7a7F14Uz39FW8ObCF2k9L1qF7tYw46apqY0aijtuzGc66JASxwN8Bg7Xy98ccH0atNe2SHRjyXB
	vxZFpD4QeBq+dVsIji4VCtLnxZM7pxknies4av6yjbpSwaQmffPF8LQ2rbcp0x0bPzGpPYWTZA3
	Q2+NZuwT7LR6yGZJX5SGi+c4Z6rsUXjWCMFtCjkZqbmXaPQahPQaB4CEo6FYUuvXgtJ/bwOm6GK
	icOTPLNzbtxecW7/8nTlBiyhOAbkgT78KdFMwOrUpnFN+s3nN+9DIqqzpBDWUF2H659RvHzkvH3
	YXliJJ/te0NBJZ/KN20zFTWq/MzdPMtr20lcu0ldoPXbIyUpbOypanfDp7q2vyqbbokufM4Cw3n
	SIwgi8/0yk25E1PJpUKw8S/ntq9lAcLBbAfSYbuVbEtTfvP2BDHreHsluSWnI1z3t2UGACgKLRX
	8M=
X-Received: by 2002:a05:6830:4c02:b0:7fa:ab72:9e01 with SMTP id 46e09a7af769-8661cc8d4fcmr249457a34.25.1797379411947;
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:01 -0700
Subject: [PATCH v5 02/16] dmaengine: sun6i: use the channel pause enable
 bit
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-2-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The channel pause register uses bit 0 to suspend DMA requests. Bit 1 is
reserved, but sun6i_dma_pause() writes only that bit and returns success.
An active peripheral transfer can therefore continue while its client
expects it to be paused, for example while the 8250 driver reads RX
residue and copies a partially filled receive buffer.

Use bit 0, as specified by the H616 DMA channel pause register.
This fixes the pause request itself; it does not add paused-state
reporting or change the handling of transactions already on the bus.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..a57f530c6f70 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -71,7 +71,7 @@
 #define DMA_CHAN_ENABLE_STOP		0
 
 #define DMA_CHAN_PAUSE		0x04
-#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
+#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
 #define DMA_CHAN_PAUSE_RESUME		0
 
 #define DMA_CHAN_LLI_ADDR	0x08

-- 
2.53.0


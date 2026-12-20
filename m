Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730028;
	b=MHCQzFx2863eCBm3NnzsH+PjcBGoyycxi+LCfh82ILFrXLyJk/MSzBATWyg42dW0HITG
	 upyFwNFXp0BjKBXp1VXQP3iaD3834WLaMsb02ATmnk5pnUSZyxb/X6E1/KZNeWPpC49bN
	 iIuLDOVSV+SAr8/lxk2+nQzkKVD9m0BC1NIdtc/sfgUDKIvbIACGwdoR4LilUDvC47h6l
	 1lFNkLgk7Nyk7/g5bGEFq68LyMQoJXhInnBwKUoYrynhEHYmJEBbHlqkNrdudqrbSojlP
	 2Z/OiHjDzJVlav5AMQ9UbyWJCz3/MvpsQGpmf9bimZe/WvTsaB6J0LzvCObMVz9lxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
	b=eHwkzVEmqj1nrJK3SgRq2fANPF8CQKT24kZFnwRx4Jkwkeslqdn/gTxasWnVoRBDhI2G
	 BC0HaGTi0LFYVK06/glBYvoCxbN1ZRX7WfrjVTfpGY6rm8RtllAtPWezueR/Qd9lWPsUD
	 Okg6NiytqrNbBCgbfZ1He1VuNpKhDiYXqSFrR+SGKgeXLnJPTaZ7FcRvcdPTJRMoJo8ac
	 lCcGneoTrncuIx/L3hCRSuEA8ltaaG5uWyqg9h0tP14b0GBUCfH4xWAdjE9zd9sH/tC5m
	 A+NMmTcXS4YUqAX+XStyUlO7bgxvAUFG3y7XB949q3pUmTSR1VUVHq76pDNm9AhAHpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHtUQOCZ;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0333860A2609
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0333860A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHtUQOCZ
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71d6627acb3so1898957eaf.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730027; x=1798334827; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=uHtUQOCZM/UjycJWHRMpSvtn9H0x2Yf9SE26pkXCjHxChHHCHif4O641e3MyA+2zKK
         0T9qv2DLlzIYIP2gRzAtY6eG3Nr+AfKGj3BaDTyJ6ZH8oQdO3e2il6spPZh4J/7nlz1T
         S0iXVbvoXgYSec41KbWNnEvweRi0z1YEvsDshvtBP09cZdoP+HtAXeVfRIbVYbyaGEtt
         DjgfdLwx9d5VnTRj4h14Ipn6QOi6nh1YO2RCNXENyb6CmIvccuDt3oylaF0YsfEmY0wJ
         0uDh5nhZJi1rPo2cl+nhnw38i5gdlDjZ/TQY84YhbOcSJ1iTNqhbYWLZ18HbYsuKCUGO
         IuaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730027; x=1798334827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=fZoIgtQzq/jFbs/ooPbpYVq67VMXWTjwZI7/9uO6Z+rb/WHu4h1xGeIaZD4CC1dU+D
         gBYnwoGJrehGqnLJfVXQhk9Obrda3zr4vKcebg9tvjnprZu3zKFB6KpWR82qZJGRPpCB
         GXAsDmoloHwOlI1p+VwtwWDgbGQCIYGzPiOD/rH44ciugtsrAO+GFqDhYJASDeQWUsbR
         0qzJcjgtVavEv9BIwnd0EMLNtXK5S1IDy/1CLvFrPOBHU4OeT4mK2oJfqe+igo2EuP13
         3L5LHXxJrH8PyrmMjgjq66Pl6ajjiYqh6GyEYyZWMKGjtHuHTAQM+iFOCNH+SOzHs791
         YUhw==
X-Forwarded-Encrypted: i=1; AL+hErGqvTnt9nUfP9l3SKZmeuYIcljMewxJ0RTcjzhJyNHquuFB820ygMeN3n3bgNOyJs8CIH4PQUeHn0tN/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMRcT76g7XQ7zZ59La6/whk71ev7O6WFHw+Rkqup0j0Z6BnPFT
	Hnp9UXvxQ9Br8NHgw1dddOHXR0oLidKgn9Sm0CrtQhtj0T7fRtpebd1l
X-Gm-Gg: AZFdTZe6Tz+1kZAoDhB3D2DZ+bHorRPQcp8mxI29y/W/+GSUsg+ZIa1KRqWxwQOl+NL
	nskDSo84DgeW9OTfxJ81KOq369h9qB4RiheT3rGLhJwF11z/9EW3ipsfPSC3X0/VLXpAlT3wldn
	PjwmCW/CRNG5NAo1Pqfjrv9XnawjPgHPqhJw1B8ZwfXq8ucP0gns8FfMn1ZllqId92h1EBuK8wF
	xd/6cjyKreyK6kaAU4rcv10NzsB2XFT3Ux92Zcbz5neDDECidoqJ7+9Y8uaNBr7DZwwsAHhfHTv
	M41Z+3fZjTSM3Ck1PhOABWfiLscnMZhDQk5QvhivDxj9xYX27FOpZfzOXe1o8R56sNJgBoTTA9b
	+2pATc7YebZhtzy5PFL4xZyxVKBWrh/PovlE5W8VweCM8x9Xf7xKG07aHGBWxoqG7fo8MzVWW4a
	MyMWZMs+LeROBPJgzqcJ8SWrrR9/s70CJFt5JxpQEMuw/tJKJWpGHjTQgoTbmBSg7RpWBUQs1XW
	QWdcmFDQ1GVLEdt0j93gw5OBOnrJ7OClSduqZDiYUMgSfq02cSr3OWo8idxNPw5URgC7vxnn/Vd
	VpV0nezKuTJdzBcVuVMyH0r8kQvaA2zQkEyjmu4P6vHuRaQNgJmMyrT5z1k7YJEKbd45CWHhSuJ
	Z3R/ieDCyMwibGDOdrs32Xe07/HnmFttT3eQXo00qx/3ieI9Ce4bgmnVjE2ltLPHvvl060YqiRD
	wbfTdF/wztmWjPNHrUzT+XVc4/5NzpiiL3hGyy87vSX1+nS5mhlwax4pF+8MUS8VSd2Q3DgXwAG
	QBa
X-Received: by 2002:a05:6820:a64b:20b0:729:a3d3:96cf with SMTP id 006d021491bc7-72eccb2890emr1445576eaf.62.1797730026975;
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:20 -0700
Subject: [PATCH v6 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-11-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0


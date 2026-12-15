Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375358;
	b=PjuhkA/lT5Mg+lQQMeQv2cS0ZylQzR/+2klfAkIykFIEOlU/qw/+1Rz8p7I3f+nGrU7G
	 JRsXBhI17i8bJOUrgEC/IY2RiRZ7fM1n+Lh/p8tU2U1P9GPuH3QaqRPpKz91LZjDvty1P
	 kGqMQ1xBYbyzxe0vz8MvsOpSzLV0SP9TGFPyhpA3l0rwNpijvbkrNuogftVbjxJvICAMc
	 3N4tHV5hJo7mxBSLdpeBGlvvxTn4OiVYKkS4YORQgTah1hvBUJaJfRZP2zHz+gzjNOele
	 4VxfOZK25zsCCbPOS6k8Ee8qRD8O+DDFIDnyORW4f6tOIe6iUfYTtRB4swGFzqzAYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=Jx6ebSeQP0FvW0tPomBDqyyleAySa+/xQB0IWX8k/G/d4tHdpIlm2RIQH6zb5vrtb8e+
	 ASAX7yveXY8KFls1v7XFEnnVq0jgwn3gnYZYQcf+Hc3GvNGFNHY90dcc9eGbrHNjHogrT
	 Maqv4HBJNWJ2BXDaa/g9G0Itl2DNDWKOuiNvnULYQrHQTwsdGwkRc5bKXjHpjRZlMhvU7
	 pLHMnIgg18C+QykkQ/HlkcvARbnwC/DkfPJRJduRhk1dID9ZzLVES8zE4L0x7nF0qaGAm
	 VYw5dAPOYWOPHcjnDgD5zFd4eB3p0Swx+NaIpUOmntlN8+OhQUq8zK2Aqa+mB0MHfjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMiYiZ6f;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5095C606A690
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5095C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMiYiZ6f
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4b28d7c729fso844363b6e.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375357; x=1797980157; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=QMiYiZ6f5YrrsJcejsF8wav+u4PhWMdfivL4PS1p43364jVEpfKLLGHBRZk87O7wM6
         +nOAOLXTIw2ZYuQwQzfqFcNru/umkezXyDfSGi74UumhiRE4j1H9L6+Y/xfVqKjvf7M0
         n+0brVdPxUOZcw8UyX7erGlRCWzZKGsi8YDhn/QZ2pra2o4VMAed0kBUaUDRLFuiR7ky
         hEdqTmkZlT3XsHoEqTtMNlWQBJxW1aeDUyrnJd7bZarnsdy8E76yn9ZoOZlcrh1pDUsw
         bREQjdMQk+GxDawf85aBO+wzRaMx12LCVu7PwRI/Db+gRtldEGlMVGUUp8R/VzU9gIPc
         h09w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375357; x=1797980157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=O0tAdGIPPQzPU0yQFL0uMrZzaaY/1HHU+OMq7J60a1g51gc/HEiX+Pqx3oM6QNAa6g
         hQtDGjNR9eZUfzaLLo2JyHWYsZiOlsCjzqTavG1+e3XwhlnECC8WkYGHukhMlnDewlTA
         0mihfvVli90TJMWX2s83kM+gCYTAWm035mq548jOAlY3SFTLGaO0bt0G87Qy1j8kZTdt
         RS6YxJIh0pP/mPVmGGQXWw76Yo5VhoIk2q0cHjbtSctGGhpJV4JnUsSDmFEoPEFM7xt/
         rWEf/vx74KpQg3YELriXoTy6JRdnJtudaQ8KxW3jh2SmjDeOMiBYtQhoCmsHDxgK73Wy
         WWTQ==
X-Forwarded-Encrypted: i=1; AL+hErEp+zXYiy11cRp98dV5fkyP8AFi5WN7IFkeWbkp4kVgJM+TbheEyb6cLOfQOcHEj5J6YThkmgvr4+qmdA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMNrDsrCHcSAtn3c/VEhtY5HqJf2FiL1lwVshZMiUtxVvko720
	verP+8bBUO1t9N89XxLA4gMtBXR4Z4xaN716+ggyW7XgADpAhym9iSrL
X-Gm-Gg: AZFdTZfRTvxlW+JbbopoJN8uNSpHvZchpW2EK68UuNcs9x5BW76uGgJbn5BFwPzjvhZ
	1wRvYv6SZe8lon8yDCXODqei1OtclBvD6ah/S6MK4sKZpq3bKqQHGpCaGz8TOedLLMDzeOoRiGW
	O2ur5RaA9/zTzOBbQ3/0W3q07BjzQsjSIS6kaFS4e+Ut4s7Te5NdzwUDQQfmgeGWTbbOSXsrqw8
	vvTMcnWfTuzosRde+NNdNoN3oEX71Xgdta7G8BUJv2u8yy4uw03huJIWEz8d0qX3uD3M+tN0Lbv
	Hv0FV+oelURsVzrp5wV2p4gMwp64UkD7m3utuMOsN1kn1dcHNWaZYGbnpZ+srlb3DQUfX69l7e5
	X+nNifMfZ5Yb8Rg+Abv6tkIiilwGZ/R9+ntMTTJZNzwrStEBAhTiUL7D6++t95bob6PTGVIuwgV
	baHyRafWUlsj+Sz9exQQl51987nAepz6IqPzxDKxHNob5jIiKxm++tmHigdzkk3FtDnbivGjcvw
	8kKBgFIMjsLLSinGr+GhzQsaO6V3rj/2+3f6Kthjn63Shz+lAXhyyB6sf43QmadyZjc83CBHt4Y
	xqobXfosDpPl+4/F01y0YM9lbRrX0po0Un1++Mqj7nDWUTGUwp0nvC9kPSuat03CFMXiCSdJ9E0
	AsbQsQhp2sku6RM1USIi4WixGUid3w9v2mC26Xvgx9gw+/5T0E8I1XYhPy89BApTboj4nobbtIz
	3Lc9G8cpbONzHDlnSPvhTuisXyH9pIYUichI9hykMWZC9qRLFOtfoh/feDT3YTQOI7k5/pqkNQ/
	Pzv
X-Received: by 2002:a05:6808:319b:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5824232d982mr277591b6e.2.1797375357286;
        Tue, 15 Dec 2026 14:55:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:45 -0700
Subject: [PATCH v4 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-6-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


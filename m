Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665005;
	b=swS9pd53d5Z4tYpvxCPIFV1spU38MDDFpuD+cPKkffCfzeoGbDJjTJC+3uhz+r5C3icr
	 d2ezP4cOJqNiMYo6Tj4/pilqJs+gG4OmeRd6k93ikd+Zk0mXgo5v/sgkGnq6rhfroeJAv
	 Il5CdurScrbDPp++MySVzWWm/Wr1Oofd2En4v5/39LyoF04ueh+00Ki16BbQhNhf8XtLk
	 3Tjuox19xxaprY9fmgGJ02FCoOp2mxe+8TGhQhPVpeitXFTaa90NTra0PuXOm+FmRyDt9
	 bLDzf4PpozNVOKMjnoLFDMjYxUcWMGUYY+T8sROYYdz5RtV6jEkI6rP2005afLUrKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=BXcJ69gu3Rxebb1WQrHNZ9rCUE95qBf1jDOcWh/N6gJDQP78mRq80v8QLP0sD4xBCVzb
	 ZnHqSDVAKJxS8/I73NzNEsgG0xJI2c1w8/jNuPpA37Q29mWvVQnclSvNOy3YkgsaogZfd
	 iZcyOHn+avNPz+TaQjbd9h9ymTquxhcuVV4lez12izxohB2JkC18c5x9kainK/NtE1mUK
	 XXhpP0rHVpC9klUlEyaLq0nChh/nGVRnFQ6czKzkiqKVrP5hAh28Qy1FflnTQxomUCbsu
	 glNu+vcVeSS1KDxb0QtOqEPlyU9zbYoTu1r2XoVfwUMxQGOGJbDQc9KDfJ8g5xUMmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBb8gBjS;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BD7606A337
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BD7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBb8gBjS
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86288992de5so983837a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665004; x=1798269804; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=UBb8gBjSGiCQNjiw7t2Wt9Dl9xHG1GvKX87PEHxHqmTzUeRvzJe8vnMY8pJOVHkHe9
         uwxIInBXIpWyW92cEeguCAd15cjH88tLTVLYz0LuIemBjQ5t11BGc0sQSOw3+w/9ZrKo
         5bGwnpl04m+fgZroSZo0OJTbu1kNl5ORXN9hFa6+qNEbPHqVXM6aK5qMZDAraE8U99gA
         ZGYO71puoLid/PNq9VEChDXimV/r2qh8tCYeZCNS2WwMf8oOcQeRMy9VXPUT3dF7Gn3b
         3Vj9B3UnLllCWdP9UuK8X+6lvI8/88FA8MJ2ZLqWTIB4iGvSfExy88G0w18udMxE8lh2
         GXgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665004; x=1798269804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=tkEkTEen+4Ke0fz/t2JdHBjXlAq+5aW/+Zd7otgjnWqNTziPGwpG2D8ss4Aru9Qxw/
         rShwJxOhQ2xvWncQfFqwAL/eIbxSM7KknNKHq8pwd1nhDaEoMlbHh16T4yEegntzv6BU
         ci6VQL8enQFxEAh2lT0hqfuDUnMIyYOGxIMvMLt/gKaIrKXI4G2NDVKrrUYS1D7Ag45Z
         eVg+axva43N+UoaeZBNbMS0nbqtnEio5znCuvtDmZTOXpSBbfJcc1Sm2ZUOi/kS8Pw/N
         1CENT3LnrvE+uszt/RHNVTWTXg+P9iH4W9r8FmwAo5VzysAy6nIJbOKWKhRCCQF+VW+d
         7WCQ==
X-Forwarded-Encrypted: i=1; AL+hErHz9Pmhz06Ng6hZXmStuQ19Dxh4j+v0fZLexuap5oBNW0NN97gGm4LWLpPSs/rSXhdworI7a6p7goBdIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1EYWsaA7Nh38TBA6HbkXOWI8LeO3+mpTFmzuOIRE7pnt0b2Xb
	V1IHVp+bKWDYEMcpJu1TKRtt3M5GWCSPLPv+Hlnf8msQQv0KDoOp90fl
X-Gm-Gg: AZFdTZck/kA1u893Yp1PfxVmumG4avRFtHqYjHKbYEzJydGvJsdBYOawkyWCaZaShXZ
	ZW3lb+BHj+FuwUmmLhiL5L9Qc1zLI5aN3FxxmW4oojkT6XtebTvq5pN22MNZHf4a1hzcCDpXip8
	y/UT+InFWR5Uq/MI48D+HPlXKnh55K7/wfcISObwEs4mMMzfLWYKv0N9gjv7vmdgrsHuoQpuFZT
	lrwb7VjBZsKGWEw4T35F+DRQqlHgDmDlF1ahOE4gxrf1YuVM4X2aKs4LGXSyuuV9M0/bdOYnF2v
	qYiwy+yGeNKD1j5Abw+Bvk4VPqdN7C0UcPaYZybDM3TGNPcLyscUy/CfTmS01rvNEUzzWasWW1q
	Dy+Sd3i5Q+GtE5VpItvyZuTf3DYnX2D4KyZXA3JM+dwjLhtpeHXj/Vpk+tGl5/yFBqUlGigENl3
	jMpunZomnSdFUMdngbOIe+pev6aUNx4t8p0HUFzXQCUMISysBM9QEwhBod3gHhczpvyuVC8RCtS
	ydwRymca0BuwwtHCcAyGFPKjSy5NTBUlZqbaAtfPu8wyL3YtCZDuIT4RG79XxUDR1nHRYXdm3rm
	l5VmgWjCwY5/sEuQ9ZYVcpNLH0BNU/oxXt4qY4wy7qF06bHe6EBzlKrM1MWT65ZzyxFbqhkKj9E
	PTqYT1ksG0ob4c93LDpTSSXCJB0rmJAccZsuSJUx/f2iJA0fUeg4DipauksolFmcd9/U1ligvBx
	fGxIuhyT7SqECYea7cOr/Gh8eVaXdTDaYtYJIVomx+G8R7dh7jNFWb3oKULOdFEy+d+8cZ6UDQm
	p8=
X-Received: by 2002:a9d:6166:0:b0:864:46e2:1a3d with SMTP id 46e09a7af769-86647a3850amr1466532a34.26.1797665003915;
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:11 -0700
Subject: [PATCH v5 6/8] dmaengine: sun4i: retain cyclic descriptors until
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-6-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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


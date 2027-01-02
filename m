Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913831;
	b=RTCA48DgWtNX4NSEz+08LmW0fDP1vjN6jV2Ro5bbDiTL3kEth5+3rtEdbTyn8YUp+2Km
	 rB1xdVA3teJSC7vgVNqST1wMypZ/0WsGwwuNp+7WzPLiqHjnUOpprdYHm2VZF93t1aOZ8
	 zB1CVRVqwKLag6OuLB7rrK4xwqu/0dJBOZS8/gXlWQAPMy8GRM+fr53rgHj6Bqvt7hl0w
	 BgUTwU0tgr9nZ4E9ubUcRPGtwmfXH/QjhesgO3A8KqqFsQnk8gGslr+Jr9L4L1iF1VbO2
	 tyfAqVAMnOYtm5sxv2I+/tszCdJUXRXq0u/1HnCV5UQ5Os7F75oRSAvtsb/sXM8x0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
	b=vJegDr2+JQlCbe2Ozum3sZnq8pW5zwI+dBofbiZWkiR6f9TrvNNhjonOdDqmCN9oJv1P
	 wL0iQOP4sezHLkYEHapp6Qt9akk+AWCY9EGDru5zZ/yFshruxvmdoYaEPW0PoPqOZs1By
	 GXdpenI/KltQH36MRkRk14l0m5RP831+RfwvKzkVf+Rk67GmnXj9f9121ICDbY6Qu6IWp
	 aauhQQNGwzOr/OASmD3FmTCeqzjHshZsHLdd4OsYnWV92JrvaLFYQKhJ4imlnI7puXK8T
	 mlLMUKbxNy5yzUKBxGPxG7GL8sntZ9FfH4XI6umHYpdmQSx/wVzhDDO6E5rHRpTUh0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hj7q1xWN;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A017460A260D
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A017460A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hj7q1xWN
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-51bc4737b41so3935177fac.2
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913829; x=1799518629; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=Hj7q1xWNTyn3Sl5aG57OuyCtFV0zvpl6Qwpt7Vc1O9KEO2Q2UKaDhD4FrPdztXi4xI
         /ohdrI10LQ3/Go0I0Hp1EB841dG8yEfsg7L6YgV9XNhswbRJMQS5xdMEMVumNTSbt5mk
         VOHfHG97fHuWq2YbC0iP3ZFmDqqPC8jbraRD1VM46fx6Nxp+e0M/egN5cjzCrpk05AG/
         9IWjWO7FQ5i0YuLJsCyCkXtHIpYZWLuObh99tI8cdLMjDMl3k6RP+5CShLIsaGFBCn2+
         P6D2ZN0iMw2wHsYVKj9I7heLs05Nxjw0uxNFvWHtcK5tbJMgfkHSJc5qK7br6zS87aoN
         jwOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913829; x=1799518629;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=SgwP/ZJpqoMB5f+xYbcSQ8MJx4DIlTuHBUHwbStCTMiT1L600pAbGH4l22A9SRYSo7
         uvYGCRAlpYMsbpAZ926JC04uOszwT+eeuRQCCC6hn2nRB2R4VsJQ430AblVJA/ga6Vek
         /aZrF0zBT0KfxN8nagel0BRZVmHFry0InnME0wwbu00XLGMVTuzYlqpIRoRpFDU1z+2y
         zka9Xid0th/H9r6WJS31ryswKRa6aCHayJw9siTywHWpx+Tvq8oahTYQnH/asYswCeEJ
         scZoxK9rqEtvgTrYweZbgXA7gstogELcHwvy11z9w4J/hMlBik0PKUipZvH+jy/EQuqV
         B17g==
X-Forwarded-Encrypted: i=1; AL+hErEGkLGo9Q7C2uTDkcL2SF7e/MeqMNXZP7y6D025kw1Vtzg4SMyBJNel+Pn88ue8TRGSeiQkTg3js/4rLw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHl+P0bZDb4qiKNQoIgIbWPu8WDApB5ye8uUCFwh8dR9PsDOfGD
	4z7wDwS0BlR92desxE1lwX/h+whg7m0nd+Q4YLMU1j7L/E20YIwmZwg7
X-Gm-Gg: AZFdTZcL4Axy5UpJDf1aCSqz8wRQAHpbLifB98bhKwVlpgxxpGYE3UJKrdIoiDBMY1i
	dVyaO/H8uWw3qER9W/Q5ltPWJdFxV3MUbSYbUjYyNEkfCFX9mRo7xSbO6iupJFztaY9NZrdFCWb
	q/2tIKkq88EC8Dyd+a5B7nQohWdWIGdqJcpSz9znDZbPuKKeta+p+UNR3HjFDFmUAg/e+eFItaQ
	ZTtxUCgKu0TfxubqpIkDCerjX5vwDOnMeMNxga132cvoAtCSW4Z3S26V9dilkv6F2sTHKTZtrCu
	zjubs2FptrOlZL9uqZCoqza83jMrD7kbcT579EF4Tck2XwvVm2Y2irKJSzzdiz3w/L1zYmj8x1H
	zvxig1ayIXwSAu90MwTbMwvZ+YjmnQNu3NKmImqNZN2PDRdYGkI00ot3K+9dMd4+fod7xb7MYPh
	Z6haoSdHjxksxvEwaLeUD32whKP+ctseFBNs//UrDVZEjc6rCPCrDTrwYL5s0HV27k21truAldW
	gwcEuBwdUq9RJl7+zf1X/vZsLEVFtnv4aF13/YDc8rL72QVUznLpvLUFKuK/PgAvuCGusGMnzUm
	bd2Zo938Zph6sOpjdjMjyjliRnN6A4N33RWCbJtU2c0mdryhg4CgF+Lajwli0O9Urng7dxcHjzS
	swGHtoANTkggq+6jFEoccG48BKLaWqCCHCZ9M30+U9vCND4WkdKNQIduCCz2dc+RjXvLyb3o09S
	F3Sf2rzbrlz9nSvpLczG5r1IWPRu3k+v3J7NyveKOKQ7pXAP0YTuC3Ew19n2nKgFVstHdvSpv/H
	5y64ji/i0ndbJODk9vOdYyQ
X-Received: by 2002:a05:6870:9d87:b0:50b:63d4:2424 with SMTP id 586e51a60fabf-51a72c808eemr28796086fac.3.1798913829460;
        Sat, 02 Jan 2027 10:17:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:50 -0700
Subject: [PATCH v8 6/8] dmaengine: sun4i: retain cyclic descriptors until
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-6-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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

Detach the active cyclic descriptor from the issued list and retain it
with vchan_terminate_vdesc() until callbacks drain. Then use
vchan_terminate_engine_owned_descriptors() to cancel any pending cyclic
callback and collect other engine-owned descriptors for immediate
reclamation, so repeated non-cyclic aborts do not accumulate them.
Leave prepared descriptors with the client. A non-cyclic callback
already running owns its descriptor on the tasklet's private list.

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
 drivers/dma/sun4i-dma.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..5c79645f4fc4 100644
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
@@ -998,9 +1008,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	if (retained) {
+		list_del(&retained->node);
+		vchan_terminate_vdesc(retained);
+	}
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1301,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


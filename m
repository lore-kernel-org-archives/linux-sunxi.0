Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913826;
	b=5jR2pO0VGkiLER2a448pUNfxvmF7CbKUrbtifIHbqK1pFUSlG1bdRSG7Z10aKpxuaEli
	 tO/yh41KtRQ71AzP5v9aegmkT8Gr8fQm5b6Yk825QZ6/pHEREnw+mzZBVRzoLWjqP0xzf
	 bNxYX0l+x2oLcY2uLUBQqBKHtKcoDk18mAOculoGs24xgl3ns+waQ94dHEhLDOsEvvQlW
	 6IjrTyk1uvY0f4qzRyZEooG6i4bS+7ZKSVNXtEKa0uLvadOQjR5T+oEdE2H9XFaPC7csl
	 gPO6Dl5DZBkGb+shrGQDnlcrFfBXL6Yjy63w6KdVux5GtOgZAwyOUIL4Ft6CxfCXi9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=oFtf9VF+BGcXZaMlHQiN/JKRoSzEzFPB9AJC8CZ7sj7gPopybz543tR10TSOZHAV6qGa
	 BFI7woUdU53suvNl2uSZLFaYdKqQCRa5ZPvvfvf76xLoVGQtK0DSdQRUYVkwmRZPBDGv+
	 6veUPocVZTWHkRfMKYj3bTZfElpVL/BbK4l6aSxxSxnkfo/QzExGUQw+7/cTOdE46JM0R
	 wGAJFh5a8zD3zu1wEg3I3BxJiwy8t1rkzYrTuRWwnPnyv3OUM7S9iAOHf3wU6EWnOARU5
	 wZEhttJaLPJkJuN/HU1Tmysl+3tPOOTPdJ78YoqAhc8aD9JZ1jU7eVMuqujVd1KInaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9kWal+C;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94699606A6B2
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94699606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9kWal+C
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-592db0bd7ddso2879140b6e.2
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913825; x=1799518625; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=c9kWal+Chqh0hANk3IuoyJFAAIFJtpIontYr6dRk4HtlnXa3E5Xg5ytXO5Tu/Lldt5
         YosHAHEPj56x3Mrvadwu9cPYdllyqkrmz09Z1aRw0h56EWJ8jLcjdr6ixV6oX4M4GhsU
         geFXVUktuZ7HcXl7OMKqhBtIw4Vi7h0gK/S336kZDP+FDa2jc2ONEbqhi63fr0ibphvn
         xeQlCXwv+5oc/dxIB0uQ5bVIoYd20mpWj7qF0oHCJqt2T7loXliJoyP3AAjEP3ec/tj+
         ZIYpXXi2npALFtw/tCcbbJlPIAkNcXHOWq1nUe+tdebYZlYT9+Tt5OupikIlP9Dmr5WW
         GxAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913825; x=1799518625;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=JPIKBnnzCg4zyUolPcZC1jIKathTJs1GrjsZHxq+k6ovBiKQBFZuayGdbvpvZQ9qfa
         RFs4K9PrPkBVSHnS0R69xGiZJz7jNqj6oIRvitHnsW53G6IiL11Go1m3dSThABRdk/nt
         IEFwI5PbA/IBdyDqr7PScVaJ5cfsAsUjJaxD1UiXECI1pNk83xRckd+E8QI5kEVgK2Ha
         UxVdYw8O9W4EIpx6MIcjcD/5YX8LUEcvq9lDXbyuXvxZi788tgJkRgfQKGvhNqumUuAR
         wEFSPmqaM+4JMfqBbhz71XCJ59HlSa0wIBMxraqzpjDj5ruftG1NOPQyQaXZuCcfM3TK
         QbmA==
X-Forwarded-Encrypted: i=1; AL+hErEanCKzkMaS7CFiMHeKQvcbErYGbYOLM8Qdkor24vg4CSZ4kcYQMKDyqO+y4NyZLBIfvrj1AC1S3VvjPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJFC02iizsphouZ0qYor1mXHj8taHOwooLTu6mR3QDeI8uRCzB
	NSPncWyPYPMMp/yNp8wyQQdH5uy0suiBnbs4QepSn/d92dTrlJBuHtEw
X-Gm-Gg: AZFdTZfDJj2FVXFgTnRfQ9nXqEXGjiMnEcvsyE2uDlczcEVB95DfqPdSOsOLmGvfssj
	OzWvyd1Y6wBh0ODodJ2gIDnGuvfDnt6vuMHMyRpG5LS5XfUDMHQJ8NmuTA/c8i8S6Ds0LVUrI7f
	cQMGlANwdNojsgRAoeqcuKxXls8X+JGDkCfl05juh1qZFsi3o5B6GReSKcwhw6TRTX2tL+jNw/O
	illA9z6VENU5lk+MwnMuAeXl6i9UonZLpSGGCcmco+7bF9ftJR6YR0X5ldxcX7ukcF1DQtkf4GE
	BkDmXXlurA0y0bqXCMIGz/Jk/Ni1YzoLkj+mLcut10QEgt3CAkjt3l3cxMwpvldTc8iYobLRH76
	BdwlEo35p1yFMvd8N4Ezsjq+8AKMqczC//O3xlRxPDw4JjRWI7RkaiXypbe+zH8w8/JKOLQaT2u
	+DYw79u1qezLirEz57vyrYmks3Ap8tTGSzO3gcmhxXC3xMijDgsAfxuXqOfubSxwOHoMDHTSvS9
	OW4d7s+2Nh/l+j3VSGoXQqSEwyyrkPMrQNjTqqWRXrdSg23tenfwVVg/QnNdD8ov03JPLlGmODy
	FrA/F0RA2R/fP12pW+FSOXTAuWwaxCpKe6OoawropjnoqarG17lBJLPwk9VAaWkNrzS2xInqQ5U
	+saz/pppFPvbYeedqbbgd7e87l6OMd6g0m+TpNiahFZEXuwY6LwLtzOLP75KFUjg6mNcahRxdki
	IGV7eooCwErmAZr3M62GVmkEFt7CkPC1Qo6oXSlSky4dpXKaeBDcZZ2Xa1DDinJ+5JOxfFk2Rth
	X0=
X-Received: by 2002:a05:6808:1713:b0:4e9:df3c:c45c with SMTP id 5614622812f47-5899c7ba78amr29623396b6e.19.1798913825530;
        Sat, 02 Jan 2027 10:17:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:47 -0700
Subject: [PATCH v8 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-3-cb3b152491ad@gmail.com>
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

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0


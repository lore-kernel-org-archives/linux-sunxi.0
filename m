Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491690;
	b=m7cSVn2vdb14Gvpi324GbWGG614Nk5d+HkaOKMjPlN4mYFckRWfFCVfacHpb6BydLBN9
	 Kp8FIDhlFamVzW7JYYfSjOUVIF0Bbv8QsPgfLZCVnHx52cHpmJfAG5vYaSeWhry1Glj8j
	 ELOEUP8SYeJXowXkMSfoRTQ4jpvUIyEBBvNbrr6Ox3xw585BdKXUIrS3snPfuHyz5B5SG
	 3c26/qkqzS3NzRI9V0OWL9lPecooWEehpe/l7ZP+69N/OWsTZRNt2kCxhQteYDJnWcLIt
	 4ZipPtXx8x/6lPWI9joLFSbfexDKxlcP1BFop8RGhm+EEhzH26G8TGQzV9QTApTCGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=Vr+m6ToIB1h2zKB6QX63ZAlk48H1k0PU3lyw0Q2N5PCWz+8MnS+wN3M0RqwCEdz4OYtg
	 p2hqLPODvPKBmc+4iNBRbXAaR9PQwuty4RLqu6rhCHLp//yJcI+UBcNzzWhmLZIe0xybB
	 CC3YTmXpDjwnMzrKbBMr7d/2fIffvw8v67L/189Y+XKZZr6lpW/1cmupcJ/4XmNcySaDh
	 t+H6dlWqCON0A8i6j3wY3LaJ1JHJOPhsP2qcej4gpnRGy+A5iFI34Lpfxo85EEAZU7hCC
	 8eX9tpVlq0J5fMumIxcZHo0Dg3ODHbxyjo7vnJdSJXGh9bKKWJq8FKhajE6w595tMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/wgkYFN";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D0D606A689
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D0D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/wgkYFN
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6df5e315bd1so6774772eaf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491689; x=1799096489; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=M/wgkYFNO3IMuLGW7HdO1ZlHSRNaTKPDS7XNSVgmVyFNz9jHkUJte9PQnLFxWGd2k7
         HRCWVXeUx54JXEEeySfIR+lfY6Ils4SVZeEQL8n7Oumg08EV0nxkHK4FQd9tlkoSGEv3
         JSpZid+RIcOAhZEdCeE9ij8ffaCaHijBl8ftueXuhHfM42RYiMzLYxWW/5WULCjrRXIq
         UapjGx16ipGKMteiI4zFe8ozLI+eu0r7NOY9vHdoN7s9tZbrL76Ipdd09790TSZ/oVCc
         UO72C7lYAyWhs9ccLqP/D1V639sKAglU+CjfyU/yY16Avn0ZnLDEfdg1kLC0Eaz9Ahiy
         ozkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491689; x=1799096489;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=cidQzI9qsEKRp08ZVNzrfxbBFKvEViI5W36/cs56r0545YI0i9GjfvrupJgVzvxupf
         VYuBEO5N6hJBwzxhrFBdnqCNdbHYaoNux4JZm74mhGeXHhwb/ipYxxwhcJ4JFbz4/VDk
         4QMMZXyEcg/YLJG07eI2MUWIER9jgiqHL+I0Sd+i4AxBkbVUyVZ6auAO8fVxZRSjmpAu
         bl4bLhOqqZcNQIcodGkknrOkk4xRuLd5CkysgY6yOSzv/7fPYeFbxe7jOXr8s8fMq7pC
         GjorpfpTp49DIiSbrpP5VbMTRfd2OIMbQGi57B788UYSQccFO1JeDyJpYShVabctN40C
         ofbA==
X-Forwarded-Encrypted: i=1; AL+hErEkIFgmV8mB21h9AyjrzHsm79BIOBU4e4YMQXsLMgeyVYS6CJiSB0AP1r/jV1r1blnUujIVbvEYOlpFSQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8XPEqedPYa6c3yWezNybE3pixTHRiMkH/5R9uBG+4aelRVT/9
	k/2oGCist23LbjIxwgKu61cWT3BvjhtSVZy8ncsbsUNGOseuqTrcAUYo
X-Gm-Gg: AZFdTZf9dV/yyBIGr6zb32oTRMiWQiakOcgyvcXboJDIjR0dUiY3tgABxFZH+5SYnDf
	WakrUtOaOF9G4QtHaxS1wpI4ADqS7QQKYEvtcoq0nGIIdi4jGNeoK9Ynzq6xFFaqULJ2xVsGC/f
	yA2VH2vM4dwCwmx5CSKvNjlXzO4eBXn8whVu8NcRaXwuwqLtzqeqjkjp5B5vvTymQcU10vu5W+I
	bfAfF34/z231x+3TeH2EKnhXf4fWEhSQNa5V5O04H2rtSyRA4yzXQgr0WIS06icE+2mSbOpcSM4
	DijGa7LkMuRQLT5ipzI1JXuGYwEycpxa7j8Jo3iT+mPWfF9HUJV6ho4YTkfsM4+nMem15H1wL0P
	JOsBcVKOgvq/fys6uPsK4X6KEpexQM4yR3zIT+2C1OR29LS0b2Lv9DMD7NaNKZnYpIcKMQNMjjE
	TQbQJ1vUjJrgkTiwfOStAGrpD7DPwm632DdymkrnXHO26/UmuP1cj8qAPDpFn/E79Jjx6YL8/6f
	IF1auQBy4Q8Jvp9Fz+11MZmaV66A2fjZtGO8lstI0MqFak7I0xURt1ulGNvzwP/nL790+zgtfg6
	jNiZ9AmyBvuGTjsg9nFtEPk0+gLYHjUiDQRVGaWd48tyrsA77jl3CJnWxdz+auXi1x1n+ihJYNO
	i1dyygUc55DVVMo235XJjT/YIfH0EnF2Bss7gZrH7NrSedxkjv+3jkNPRZNNEOn7G+ATycFAtY5
	GfB7pdT8jBSbEN8nJ3NgoyWaub/duAZnw2FLKtuECNT2hWjQMalccTkFhHzmc9a+UcgN2obBjfl
	pRSMF9c+wMbvjreBRBqTazNRg==
X-Received: by 2002:a05:6820:4b88:b0:726:ee7:7f33 with SMTP id 006d021491bc7-73ac5af184bmr14083002eaf.43.1798491689315;
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:59 -0700
Subject: [PATCH v6 3/8] dmaengine: sun4i: keep active byte count out of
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-3-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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


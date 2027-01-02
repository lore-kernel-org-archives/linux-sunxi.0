Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913825;
	b=ThHzAA7+a2sXgsTKFVQ1cRGXol7BCQ8uj34vrKvoFBNWwTdZKsjU31ZLZkUxw0Mflbaz
	 3XDzzXcgad/nKbLNdKfGNaiDHE9ybSIlpSnq67WkpmCnAKBVQPx7jZPF+biSodWTG9ZF2
	 8+ZPXrzFH5DKXVxbjVsT2xxPNxNX9v4YK34kKhjimX9qdO/PXuhRaYkt67JsZ9HPKW2in
	 YIyVxdkIX/zVNEHVcaDcROqWjmHZRk7SeScaKVRKyTEQIIiiJ8nlaWSo58jvCxJfs+chZ
	 jw87AepJ4N+qKGUbdzpp9IjWd8HCv9gPQGClUOYaykeACoKnPJAPuKWAAx3tc9I+Yrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=08YderUwR6ANLafk0Kv2+nXJytwcII3DIlQxOjYMZkZlt/o7hRc0Vi1jh8KzKLgQIPmA
	 cVl+C97KCqbYAbRWCHs81j6fZVjNH+94WOUPzmr9YgcI0wESwUjTC5MAtrtcTyOuTFYhb
	 h6S/gwJ+otH9DWpwucxv/maX6h9V3GhxioneGfZmD63NUMIv1YoTUJl9xMPvo99NOSBQ6
	 Dk103T6oNnncagTmZ3DkHMd1zWTOvtzzPCy2D+aLbN5oiTpLHuJVaL3jnYURUGv0q1RVZ
	 Uty+4WkfbbQAOGUTo15eINjFdtKkKG86h0ft+hqHmjIWZzrIkLQPdoMjXzxMw+S+VQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t44QCIup;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C36606A696
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C36606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t44QCIup
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-483a66818edso4879863fac.0
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913824; x=1799518624; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=t44QCIup72GNaJmmspOVc+WNPR99hGHH+rciMHIqX7PGg6GqYMgZgnC1/BdzPtRN7j
         PXcFWEujq0a1HLD38/eGtPzuiEh1VIVWJjHwaXep41rJkiZp1NNPOhDAqUBEcsCW1pn5
         sTrc6W4V3CDV232FVsQQXfUkjLpBuinWOKOhF9R8tsi0DaHcH7Smu1IQHVeXcupzSfd+
         Vgtg7KQyQk0kkdTqTigpeLuk60pmdcB+EGN++gcL+yhsHuFofxQfO48jNVCmgvtz+qpf
         Q+vwgWlh81+JdDX3ZtLw/LxZNyni2+hCPQ1CRxST2JhQk2JHdJWhY/XeqpH6F+4+LwrX
         X2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913824; x=1799518624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=0vyzwUIGrxhigbzz/hpypio2RHylFEK8mflMaChpJ/0+pT6n20KOzPy7e6EPeWSx9D
         vYFXaIiYwNvzQdui02GYwXSG4YAJJ1HlhMeeJOanDxzuu/E4CDOqes93HfXsjC787Eaw
         nb3reiIPTqSc062Rh3U2NLfIHco2Ac1b0+rd9NIf+4TsJCcmPPOGAm7lB7Cun1BqtTYx
         AaBGel2i0jMwlD6wlpkr2O8di7TZtG+Dyp7jute7Luq7LDWpOQBjOh6/PSPnWPIRVAbi
         O1d5yPYwOAOlQAEPVHE0CYAHTXbiSdum6myXf1irwbnyjWJFyoyWPQA+5/wxLaUCT/kW
         EatQ==
X-Forwarded-Encrypted: i=1; AL+hErFVHxI7puKHS3lVZlXie9YsYrmNJwzHDfKcRA0wBgJqcRjqs2w9qZa33OETWQzB9nSzUE3okBH1LW5ZdA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGTf4ZAq+JY8fbEX0Rymv8VBCvtTM2GiyoCTDUsfcvX//crMoLY
	ZCVGM6uJ0sNERClMtAEQEi6tIzxiIRbeOCnGFexjVpE/cSSwTcdSbHIV
X-Gm-Gg: AZFdTZdP+KKcyDtwSdtD3T/yKMlX4cGe04m3QbKewP5g8m9cJtYWMh/kzfyMX2JwTnX
	7kuxi1RczpQog/7JxTSmCov39Alf+4xr6e0PUSxpNRSYG73aqae/X4BUhCVqsr+0I61yuQv8hIC
	YDIfzxjL99whatiCu/mYMEUBiC3rsoUYwePws471Yer4yrkVYv/+V5UfoGeQW1x8cYRMqw8OIHR
	FBcPYi8X+8zIVdxxHOdPNNt24+3u7vjqIG3Am+ZnAh5lARvIarIY4TLu7amgf9LS16zMjrJTaEU
	turOGQJtXbuvrLTzSbRMT5XUlmsdW+8ro3ebDllPA3TlrLJwRfvXwLfpQlV8c9KA4c+D1m2g64w
	B//I9zak6G4x73qj+W6hHdxXEVPZEfbPuAVj2G8HvV0nb++ZWbkbM6DoAqKGs81UNj4TdfPOBnN
	zfs7QD+N/u/sGOf39xTFcltrebj71Q6vNsKnnmiLqc+g2uc2ZeiopJGPi2qbWPcKdUJDGTyozMq
	bskBngw+NAJTSUSAF3fr+M3kL9xbbwuH2uEMo1zeZpmHfDehcsTwkFpUHywSQscid4U/bXYBtFr
	3gpLydKeumbpeCzZOLpBwFXw6AxCXwI6nz/HBquo9mxYzLKP7UWIjXrQ/gMYhNMy1Irg0Ckysk+
	FWYDWrpQTWWO7o1EKDCdNhPkCJy6StUCuphwV2QsYpaBmiOpZAD7UPZSAfgGVQ3rKEXweqXlkH4
	SLG53lKGR4k0rDCY5UJAPjukxw9C1n9+/vXSRSv5CvasWLD5gAgXIDGktOeCyM5tN3fI2nWVEIv
	zU=
X-Received: by 2002:a05:6870:b3ea:b0:514:62c3:74b with SMTP id 586e51a60fabf-51a76637505mr30103786fac.21.1798913823996;
        Sat, 02 Jan 2027 10:17:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:46 -0700
Subject: [PATCH v8 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-2-cb3b152491ad@gmail.com>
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

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0


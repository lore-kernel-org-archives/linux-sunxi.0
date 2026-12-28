Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491689;
	b=l6qBORqtbzsABQRroC3GYnWDr71IpaenTZ+tVRS+pmiyThBFUvWOsRZl0TLadFVrMBoO
	 Koe7XdNDfapLlPEGCw62KWGRYSFOqavnsssf41L6gZX5WqsqOe23oHgrFidMivpa1C+Qu
	 wIpEYn0WUtV80o5ux5vWdoAK3rDdM/3l7lRfXarWS/P/ZwNaR0GjxvFSRkSrwTp4rGm1o
	 nkwfhL0Zi7wiFWTJCfDle5JYpoYrnukfnID+bYHbwRTtyRe5zRtp3Iu1sBBjsOZavH8Nj
	 Tke1DCTMNhmcVelaSFBUU4AWLij3d6AUHDAKSTA49gzwerI4HHgkReegCQg16fJ5qmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=GRNy+wx8c8rKVbKqXsig55N3YSMru0EgPHacf64jxJQzow2wRbckCT38Kx/uVNkSokQ7
	 9vxG8k8517DADLouUizbzj9vqPqlQvRTdok3//NXBXU0AG2UGjIdT65tDNh8ukpLLwR0s
	 k2NRnsgzaYv+lEwANUBYwzuugqafR7h7PQCeLPzSNOf7XflUdcCquTb6ZSiFhbZUTmD+0
	 ycXJRZr523evELufe8J9XTUucgXMZTYRZ1l8dZ/11SJYzaf0TPcntTeB5XYdF+dAXgdaP
	 BoTPCvESRV4R/TXdSZesWeQ0Oi7GKY3JoXQ6uhCogJ62J/bmpsDiSJOFJdeZkHmnazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xf/H0EMW";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6317D606A698
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6317D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xf/H0EMW
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so2963576eaf.1
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491688; x=1799096488; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=xf/H0EMWYspmVWV9fv28NQhZjPphN5ZuJfzY+T+1uZ/H26oHkhWmpyLUw6JXSr7iru
         ghLJiwUT7biSCYeqLQTrHLs0OMuvBYge81uPDG/QDsKZEq/4tUUNCjEl57vwnMd+9zYK
         /S5dH7ELtbLeGC29R2IUUEeoYyKelRZ9KjkyxPix+kYxobFMpz1oc0pCXtsYMtPmXQYJ
         36aaLZYR39Wnb5jyJIpwBCS345aWzIMkj9APdZCfDLsq1zWIuGF130ZBPwb/eoju86B/
         IWWv0C+N/f2WRIKpIQOukWE6CM12sVnarY1y3N0e7nn1s69kTmJvJ8mcS8iE7UsZiY5y
         xkOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491688; x=1799096488;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=ic4DyzYhPDNgRKetvG8U5KgxeZ28OcxgqGaMzT9u+yg62L/Ts/G6KgvuGkT4KM7v9j
         lhPfjOLnuZwrsNUXzV7PxZFOFkfisW1vsRygrOPd7CJRBi5mMTjCNttIkHMo8NHKapH4
         KSmekYVsawX2DAurQYVuvWRnip/Rvq9a06s5XjA8JAsD14ymQ0YirTeDcygHDb9f13oH
         fqZqdeTYJx81rkPwrKSeWAfPgQz+/IdXn3lqubbRpVNDTybrhb+xszp/lss7EFD6RSOj
         va+48dk3m2Ugj3S+opNDQkMFpX1bWCYkoN6l01N3W1vS061mv5n0Faf17cY5YoZ3MrC7
         TNig==
X-Forwarded-Encrypted: i=1; AL+hErHvrWxFu5oiPLPMUlTY+YNirJRZDaG+ZN8/70L3CmXYBpUa7PDQqRVrF/rKRBczyXoiKsbKAGHz3NIciA==@lists.linux.dev
X-Gm-Message-State: AB4q+uET2EdBTrImibDXkJATOI+ve3HKnFrVyKIGaPHOOjjTC8+7DVHR
	WcXAqBXUHTqQJ1ycLkGW3dJaXIW2jqiM2oNk05DhfFTEK80D67WpD5Ld
X-Gm-Gg: AZFdTZfQunaBIwj3jnPxbLBOMl1D9A+P6ksgbh9fBJG8TYyaUCS9KZwXxEZ3Emv/J2w
	xY/s8fl12Fs4DfHQX1YH7lXg5TM3RMLdOMTWBfJY5AjDQDTfSmnPCqSDF0px7TtvxDdoSUouKwY
	Hj4D+lWLOxtKhr6LzzwzkLZEdOslbY1okwPglC7SzEtKQFDJw8N8ULCSmv5/nS/zw248s5o/K9k
	eGY5HiLsIQMaFVLIxBzDjWV9vUdRZCd6kDwPmlvW7vr2xmMhOObgpb7okomeTdt2vnqdQwdapC/
	/ta5/f4eqZYFF7BHayOk/4/WeYJ51/fLMCFw/QaSlbCICv+PkGh3PRzB5NrPtyNJ/fCsgkOArr6
	7P7FrjGUcjIaWZd+uc6Rlhg9iATDNo9c28vGF2A4KaeXd0bp3oL8cyJ+sM0fCaZ6W87KgjbJF9U
	DDPi3dwHGLDIuIvbTfltpDxMTXLakrY9sLCWWWu07ipCVmp8VijlJBdQOolD9Zhd46rImh42q0A
	olzXj/8tK07sfFBBYd5KNWLPbtZAmQ++qk25xX0wvNksN79gNT1D6FiTJB1fPSGv4xumdwyecWK
	Y0ZCLXHeQLXV7biYeHPRW1ZC4AfAHkVq4ZjMcvBndo6nS1RuPiewZIQy9eVMigdA4ElciMSpKVR
	G1wNozgjcQrZs02aIWQy7DCTIFuCxTb56zm7PGn0mR25pWtmI/z/xh6THezHqNansJEo8giHJ0e
	q9zmlwlbqNWhUtdgTYISliHrewv35HyqOdFrComzhDxkus1Hn1e0w/VbxV6XvZHJnlX3W2oWI1O
	e1V
X-Received: by 2002:a05:6820:1384:b0:71b:d111:221a with SMTP id 006d021491bc7-73ac6866f49mr16547232eaf.60.1798491688256;
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:58 -0700
Subject: [PATCH v6 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-2-1d58e487b30a@gmail.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733562;
	b=U8G9Co9oSrCYOpKvbuQbTYN4hW/a/z27Pd1DkjHqw4zLKBxC6QMAuQroZPaUtMmSZEl6
	 FhR8IJhq9h8lpSHSxY4TkE2uQkxb5QNmGL0DtyqJHTZ9QCJAQdp11FBYEnY+69CZE9jXZ
	 roldNmtBfja52LT9t8x51pwKm/k1RdNlzhhsmWKHi5YVYWP/njXji1ia6OZYw3BlAfXy0
	 JJ8V0zcF/Pp8N8GHArbrPss5FfDcwxMf2jX0Gwl46GdR27Xol9x+oJYBvFm6sJyI6X6mL
	 ToEdH0hNrGwy+HrtzYDhn6GzqQdn+xKVBi2TZEZaYZTgdbC2ILQzjmlT3KAg6RdfwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=p0sMvLTzrhXWS7wKjDICngPplsv082Ta5CaogHA48reTeYAvddNeqjTNanwe9bmbXqHg
	 WOBGWSw4xIiKEiBHDdDWg/tEC+wh7uCD4ONRGej9sRBUbUwD+bqfa56XjZSLTBfeTOnfV
	 /tRlxjXD9ev0K2DSoS9MaFJt4BefQ4CRr9ZVQ+E33RKdcI7qJNCvnJCmaE2tMq8bEsPph
	 ryEba8lQYXLgGh9gagSr+rAu9eCjSd0SyIP7sqRIx23S8gEUp/P7hXJcQN+LQg9MzFcI0
	 8lIj+YGwaLtHNiEtaI9itR7CqfGe5qN++/WL5KPQB9u2cR/wd3XSQq/uUFWHhDDCRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxkXS2Sk;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F8F606A697
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F8F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxkXS2Sk
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6df5e315bd1so9731701eaf.2
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733561; x=1799338361; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=uxkXS2Skei+bIVjBWuTf87F0rh2N7HKvxMhiRPFexHkOvVingN+cTSvUh4VvdfKh2U
         UEpfOE3x97euw7F3mghYZ6KpuVSHpFm1xhp/Re7QEVONaJcoDZIOCheKhgK6nTLojWT1
         wD/4A69iF6rX9I6KP1QLVP7GWzURCgRMiFJE3xGsfNc4wtgSOqNz2tIaHQuGCcK4EKL+
         qtN1DlZA6mgktywpL7rh+pHXakscZuGtsqANMt/LyvBd5w1xADAteQQf3WV5RPzietWr
         eh9CCi2nGSkbrD3y+6OD23D/5xuSMOVqyslQ3LL9mGYe+75VZReay0YMzkbMfDrLNWZe
         PepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733561; x=1799338361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=MwvFRenQkSHorPS5AwvSnpyCECc+yq+u4o6Wm90jSOsy3IbOTSFm3iPnJMfEJOmC8r
         aLGm4O0wC0ziDlQ5YE3LTgZsL6Rr4FTMDxnbGTNoeXEXBBnuxT3V6h3l1RQfzDU4TQK0
         IXjIldSLtMmgJ1JOJjgBN/1jXRV5+Rw7zcsq00ehI5EcYx/v8hFyJyUAtmjgeBpgvm21
         0LnmzcrGJnPtsgX5U9ZZS+7MP8+g/vrOR2PcfPi1YKVsEqGHOzjA0gftWD3ZK0uOJe89
         d9tD6ugH+pmDlfsKGRwohIH9foSDRqNm/XxBRr8c4GqHPA7x16b+CGPv4sY/KCq5c7Dn
         +Ryg==
X-Forwarded-Encrypted: i=1; AL+hErEErLOzfYTOToyrg43sl3+YWgYotUJZIfNjCd5pFJ02ZGZXuPwOWlwc+jzp9e61AqGfPS8Rwewe+A/jSg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJa9s6LxpknLzRcJ6oBE2i7PCWFFq3+7GsvNDGuH0SPXQSLqT6
	CaWbXE+PMyynP3iRryOnH6x/87/rv5gfOMzHCbIOnVPZ5qK3ZfBkX87F
X-Gm-Gg: AZFdTZeQzC0SyQ1bymUZQSjHlYjQly7UKBdPsRuMD4V85RHTaFdtmfyrK+dr0jUtxWT
	BuH9gwwiVNnDi7gueLFmz+oEW+MPXGqgEe5XnXitQFgSgbakaPTIv6icq8cbsEZSO7ASgPDO2/z
	dZDdp0yU1cPW9CCH7F7v1BFpva14qIil78IfnCBPZOLR13yNnR7FqC+9lIOiUQRov9mBp/uwvi4
	Nb9styZ8rcBsg7NnE/lB1NR69rIPntN5ua7dGHkfFGTI8lQzLBtooRQr/jPMTYnyZKKvKGnCTjg
	n0L/7L8oUQA5DT0l4dPeyo4wvHhKaM4UuWj+jyLSsTgdK58pMtAOODncef4oqBSyXCGcKUQqJ4w
	s3uhkVoJkj8Bl2r+anY7busGN2J/Y9D6+FPzPdY0p+CPM+JgVt7+2PTaZ4l8EVVNcpr0sczv0Oo
	duzDybA/kfLYwQaTd7MM7B5uSOj5ZY93waHkRR4JNOkIOrl+pxr7z2ipgr6JnB0Ir5TFgknJ2o0
	OFd4ysDnadE+09PxSyrDTlFvZwHaAP58fDFFdsR7g1Wc0SCq9RefLVOmDaU+DuHd+hT6eAbnN3f
	em2DLpymYVltLzyzfmNlMutEf7kRhHa9auSH5OC556/7WkY4POx9juadWZBcbIjY+EowzuPOjuo
	Nwpf0x6qRVtIk/dM1mkKBwI/UG8ElOzwXrVjgTyJ7yFuIJjgpruoDwWguA4779+8GQFyr8AvtHR
	o9Y45MAMsk0iMtZG2QyAu9K53EpjwQMkDGxkXG7jP/CcZVVH5SW6dWihsSoL/BVUPRxccoEyQP5
	mNt
X-Received: by 2002:a05:6820:c83:b0:725:34f5:39bb with SMTP id 006d021491bc7-73ac695fcd0mr24853368eaf.55.1798733561331;
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:31 -0700
Subject: [PATCH v7 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-2-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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


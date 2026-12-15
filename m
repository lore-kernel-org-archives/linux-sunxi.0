Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375354;
	b=SxHs/hTYOiHOAlOkEERTkYZBSe7ELfJqCWHPMyQu6msCNuArCWx1LRleE8rJ+ZfJYZeo
	 yv18H76okoV1GapQeLLs94AUe6xlPFZ7b2rNDrQpJv3ew/C5gmd92yY8CZ2EZLa0BxBgk
	 C2GGypdAr5OHXDlKeCXqbjHBpnlHcJfe9gEHHV1HRzwVCTFfj8oifVHkoufl5IKlkKULg
	 CI52OJpwFDoIkFt3NalSD8l2LMA2h9vwvYXKQKG6OuZcgdI4exPMSRqerjipdsNnEh3h5
	 mDz5Kp0+yHIa/RWnu3m3j/AJY2t8pz7INWb4hcys6rAFgAiJg2nsD2lovQQ0emcyz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=n2Iubd459eEnDJuL0Ms/wUlikqQSALNDRhUHAKKXPszyPerrmeyofVaBT2GiZYhZbTUd
	 WMu3KtnBPQkR+qlxYNh57pBhv50RXzHDz8YsH+PS69PEeo46UzxC1fB/naDST7/iEJTsq
	 Yyvqw7rlFzv0mYsEzCWn7Tm50z6mg7nCsp83y52tQAFOXX1LvvtBcBu0+94cQZwIk5kzc
	 gakH+f6SzcHqUlMIuMDvQRloEfmItR/4spRFClSUZJDj0DIb9dJGKJhVJHsG0fvtfkPYQ
	 9286FXMLkqKi+fYESmezRFXb+AxhUegMnpf/2ezbiwJDlgOBVtCzRc16IuolCP8r+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOufXpif;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CFF606A681
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CFF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOufXpif
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dbe9b8d6eso1042363b6e.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375352; x=1797980152; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=pOufXpifGatP9Kflj7H92UW0A1Z0nfe/9GLhyCi3BjtzKNFghbc6+n3WMxx9jEEm3q
         2SE3WOExd+AZGbLo7LtbKigiPQ5N0Y30Nr6kBbMr3QskdJxSeVeVEMuVxeAohSbhuCzu
         PIFrPv4D38AIaIKN8lBE8DWrP1qlMp4lL6TElKAewsNJbOJ5YYmrpNF96KIwfi1yCjJu
         R4+DD2ojlz0MavNWNccy2cT5t6ELXXkQujV2oRbEOyRgRbokKiV/j12kjHFiIAsOU9Wp
         s/03kjq+sVD/FGSKZqCugpYFSkLF5EGm5rBfG9Ia0ttDYVKboffI5BNleM4/UaUycEYh
         +BlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375352; x=1797980152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=Y1gm7R1GgIU+Hbc7uPaosXDdhdTaMSuhLpIU3/xMQ/9qAOHZrGsby7EFhOQ97ncC8q
         06fw6cNQzvM/dwxHMEiwnh5vd6LWLzbXu3nOginwWGNrp/Nk+hqvFurQfyLFqo8HyAdp
         3Bx1jRrqF4ni0xyCU6AOrX8whWX31sXtaxaKNeWnVIyyKxpQNUCpHcfM/F8W1TsxqVCo
         U7NHKNMQjlutu12zEjDHSYH60NKD2fLVI8AyYVpjSqRRrU+5Q5xtSoZXOgeSJZBswUk9
         Dmr3+Hwo8G0ZKm53GY2REWPtG9jN4JK3mtOHOPKexSmm6RJZftnnJSl2vT+R1dpch+bC
         TN7A==
X-Forwarded-Encrypted: i=1; AL+hErHeWuWalMetRlTdYLnbcjNqtRRrJHqwcKOdzQW0Qi4rXGuPlfBKC/WYjZFHB6emyEDyo5a+zUy5iqY0mg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQ4EilqE+NRKMKB2ntvkv3EDsUAfYOzp6vdNO2wiCSD/E5y9xO
	VLhlrAbUwPR9E0B+16X/jx21TjT+2M+JuxE2DZVzXSwWMpRDbW0DpZsn
X-Gm-Gg: AZFdTZfZin4P+0GdUjHIoDwF8BTNP6bQuiqblGyP7wU8zEvKDsNFLcPUzu7iYp0sws0
	yw8TYmCdAvQyJRcUjeL2uTJnAFDET74KUU4PzINzEL7RKeoZC8Fg07M14JwJ/gsYvV4ZjYJrK3i
	yurJ+25t3aI446m6ddnQRECUWU/1xNheBAWnSCwNSW+9GYI0R86Udxg6nNucRN+JSw2/cLES1oc
	iZtYIlg+YeXHONMt782hDdh8ze41VZ6d6Q/DRLZJihdceWqKHazCaDQPUh6PQkB2Gp4PWJY45L9
	2Lb2LNRbLJ+S4uOkIh19EbUaWFApt2ad/TG4z2YWQzN1H3A5cnNzvqUkqRunhfDtDTCsMFbMbjW
	jQsfLqMCBKT/gZNJTW1RYmnOmn38WrWNQcmMSpgBxPT5cIsbUQd9iavwYIu1Sem5cPOEUVy/36w
	dw+RLg7i83URTGtySfwe5DWGMvuO7RWDgzfwvlSKbt5X/5aSuSfzpFFLGCHt7xY/R0QIiRnZ7B3
	TTibmyV0MObBtLz/1HXGYfQjpDJZDvkQ4D6R6UrEkYBGXQZobgJFjltSm0F3FPFSoCe0yIAzX63
	GQBMvgAPIQz6yph4AfPuju8NAGbzQLkVidydAOrHvsz/soaKRvEOdDEKYOqgmIQlzL58XRll1bU
	Mw6jTkkIdEORf3EGGxoCcTDS50THXRC55mwpGtNI2hftnfgBzXSO4TU0XussxUb5PCdbRc05QLE
	KEETjQnh0xlA0ztvNlD8KzcUUzeSXlxqsItWZxuMRx2HSzxKv4Gb8oT0bSIwqW8kz7lID4XEGnD
	Fv9ug==
X-Received: by 2002:a05:6808:67c2:b0:4f1:a3ac:a637 with SMTP id 5614622812f47-58242c346a3mr168053b6e.27.1797375352265;
        Tue, 15 Dec 2026 14:55:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:41 -0700
Subject: [PATCH v4 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-2-e71a5e5a8994@gmail.com>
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


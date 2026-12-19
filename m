Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665000;
	b=2Fxwc2Ab3s+08fRZFPZS+vsliJE4p1mOFK80OrtqwG4tQ7BVhPRHoizzKO0h/x1EDAGT
	 4qlwxvSWFLMt/VCPRYA88zI53aAjt/cXzhuj8FiNqQ8v3qJyKzs/hDmYfjzoLUlzay18u
	 O4+o3txc20GEgrE+xsl6VBLzcvfFqbbiDH6XIquUo3qDUK3w/Yy6pds/PbmIeuOs34UTl
	 ZJfsseuRV2A3mhRxngozAMzVLbSO24yWTnRXiJz0sauvVPFL70XZFbmfLdU+oFguVXKYy
	 jgOZzGHB/ryc38O5HPE2eb0s8RiWUgl1763m82bB5WCSb+q1Zv9hAN4o91ejhgsDBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=j4uKApcWZCD0BjAbPHyJNb2Bhxyu306HmpNywsWuX7VdpvPJbb69PvyH5vWPWyg8/Zty
	 gVarv5341VBZ0uxwizeUwuicdNnK9Tdf4LFptrQUHDPILGYxXu+KbXCKGAYU0jhQlRhfP
	 FClw/1y5RnpTV9SUiGqQeHjDOoUQweUfyLYB7b71ZUrVdfLIwTuy91nc+dZphZpYd2XQ8
	 Fdn+rX1BLOk81KNZPWudXsUXssFhV4fZRabfjA3AyR//+V2pQi75+bpYh60MJZi5HbE5V
	 Eie9KND7o3ulGfeEGFfIWv6Ji3jie/hOO0Gle5EiRdScFZ9ZmvW+1s8rZ35A3ExDZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jinDIfHv;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E265606A685
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E265606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jinDIfHv
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865e37abe77so1801753a34.2
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664999; x=1798269799; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=jinDIfHvogKBi77UyuQDVRXv8R97KHRxpvhUB2uIoCF0vabsC2HV7qJ3jJWAOaVo5h
         qTqZwEMEulkym4ZFHUwB5jebeH8S6CwVKgFw+H/tzd7ss6ua1jZ/s9pu3qUdpP9ptELK
         dSrmbP6G0kFqAClw0DKAf94vw2f+otraC+p3pgB8O2jun+Oy4w51cR5yE5dnC0kLjfi2
         SY2qqd8KOtwr5z4hGypcV80F6LHSVjXXl+oVi4APZHlvCkK34pbnrdAadVak9Rvvlu/2
         pJzOiooXnlyLKeepWw0KfByQzV2np9KI87lo0deFQY+wKrsngfmFNry5mErrz1r9FIrD
         pJZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664999; x=1798269799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=SL0fZF6EzfttZ7S7amYhcliW7cJFrBt3b3vE7e1ChX2S3b46nsArvMknUSf4w+EgpI
         3sXaONqyLQCWYmwTjJaWPBX/kI1MQyaE28Bd50RTCtfMhqPgq+l1lUZ8GI3kEnB7a8CC
         TndmIpG8UTwLwOA4LCLbZ4+iF5y/eHUjlE/Vhy9qRJ3wSyLvjkJS6ShvvfJmVidtvHIj
         ZCrs0be4mN1l3q54KJBy1lzT8dbzLooVWC0e0sZLjULtM5ueiiyB43qfz0WZLtdixKmD
         YakU66wigQlCrLL96C/2UKyhRBEHDdF+skW4cA9/lmh5W8RQw+LW+W6GQNKirfiCezmL
         5y1g==
X-Forwarded-Encrypted: i=1; AL+hErFpYavSVV0p5NoSHGmkdD79p21/BtXLaS3CVbbGe1tkWtglKT6oOlIt/S+xgzgaCLirnySsYeEahHHVhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFn8E7y9h91FFB1bivswukbWmN4y9mYTUyLd5nas4PdtONaxHa8
	JOoQ/4ifY67n6XAqmgIV5lkkEY7leUHXa8QQRPcj9NBbuF+OX2drbQdx
X-Gm-Gg: AZFdTZe1BiN0u146G+7RqxjiFyXdiaHh9QPVknvlTZfzlccpnBRDuQB2kccEIwbRhzJ
	trV8xKrMy6JEpSLEYTG4VgjrV1g7nOueNzqpkijgXSNFnb2TEI79jRa7syN2nqsRKNm0tsri/jL
	J1vIw+564dGk2Njezz7sE8IGxxbc6Djsv+Zl+LhAfZVLJm7lFFiBfZQgP2CG0ASuOGcL3bltOh0
	bvPzG3SrPd8px9H6vxbl/N2Pt6R88ZCXJvoMG3z2eu9TCXz/HjPuxaTHClhccPYJe+OqtLjRIfz
	lMQLDwtBD/kR9G0Uvp+dbH0ZsUOq+Hl+R3/LCPMBpcWFQoB9MOlgWk8NFFsHCIug+GfQAbzgKC+
	1OPru/KmeBwT6i37DQco+nHH4dEztP9bs6wbVWJvefnL6p4PHmPebYyizu1LkNOFMLHz1J6QZRW
	1WFjf3HP92nZPeUjY/+Carj4FoSBvRc24mycWj+Kz2TPx2/43z8XGU/Et6uxDCbP/a+/qZavDan
	rsE8S7qVtyhkH4aNMXlYDNCIrtdnncBXyAPE/gWVb3oKvOKwOD/bD++PPeMufAPsxAv2lJp1r0K
	T5IiEyPIknB2jrBkauAT+ZKSPqOoe3pHUomg81hLVw6tu7TF0ogNQxFXJos+GTwReyEnuX306iR
	UU5KyQpTeoV7RVd8ugB9ml9Em41s8ieX1bD5UpmEEtUsIJ2JxnkoeLgMs+9vm+2byVtIhlFsxSs
	HYv9Ua15TPeuC3b9eqoMt1TYUPbA471PKKT7D235uETd1eyo7KuW/5mD1w8WljCp3QxTjXaPdb3
	hSChfd8F/TWFZXq4ZA/CG44
X-Received: by 2002:a05:6830:411e:b0:862:a48e:24c5 with SMTP id 46e09a7af769-8664ba646a7mr899814a34.7.1797664999007;
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:07 -0700
Subject: [PATCH v5 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-2-7f67d9962409@gmail.com>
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


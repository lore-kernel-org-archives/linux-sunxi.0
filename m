Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835661;
	b=shme/9/m/9drC4ixXIShJbwk6n+CW+lGXTd70QuiFfaoTl8r+QHiPaotrlya4PnklxBk
	 +SDnxrm0Jw4vfoVzE9lQpJ+YFuUSGSqoMZH2bVrSbfYONQp5SRz7uA9z1O7I8Qp35dO4b
	 GYjGKVIiajP8DaOHSdJjksG7oVtUI7ATLon98lxlSwdTWEPCblWyd6naGeVScnmXBWBcv
	 mprOLh1hIIA+o1hp9Kki3Z2NWgectKeW91tmYmS0EvsIFinOs47ogLfvV4RhL/JAyINgt
	 T1zKWhD4tOXh4A9vSgU/I4wWfgvON1UBLGVK/8KxAgxRqzjrqQVBnspVgdbMHmjDirQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
	b=idDTNoX8nG7VhgOfgkd7naeDOAI00pCfCM1NgjGetpm5ljZzVNRrVhgHnLpAc4PsyI9N
	 P8QMenbSn8HFdReoySGXAyLxw7aM/y6RrOnG+2x348zPM4SKIVvkKKuXMXow5Y6/E+xhU
	 VoDWi6hNkxdqBwP8AHWgfWwDEY0cSlToGzC4QXAqGQF5sZr+ioyyIvRI8K8IqIa/5Fj3H
	 Hjd50bXajQUvj02bDBWhkV/q6Z1Bp0yrtH0KHfaDgcLAMkPDb2GTsddw0trfw9VRWNj8k
	 okqbklSGhtUtRgfc4hFSjPddMvsy18FVMCjwjoTMunoMXuyFc26D2E3cH6tZGTL0+Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVCC9cA8;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97407606A336
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 17:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97407606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVCC9cA8
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so487846a12.2
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 09:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835658; x=1797440458; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=XVCC9cA8ARzuoeZa4gdnWwnYZicuM6YF8AKYOn6RPiSpc4UYXqAPZ8QLl5Y9leKUtH
         8yZeFS0Y1bMjty3/RPe+roc+x4/lZ7xIsf04Nz0eI2lW0bq5dUoJHnsVbyQurBeNAXpr
         3pGhL1lENZJb7XUuQu3psOIXId8QN8MFv7wXD470NSU48dH8IOfkPuSKTftwFfYHWbca
         Yx78qjg/Pdeszw0AeFbi5SJtuoHGM+fJMVQai1u+8b++yHW0AkK6IXSFxreABqP1K1WU
         Yht+SkpfiJ3inWIkqupc+ujO5iftPv9N4mUtpZg523wvTKQuNTFKzEwthMG6BvJCcRek
         8qoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835658; x=1797440458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=CNldfx5NjTM7fJneL9ce1becxyfUhWXUrl+X7/o06DCFL2c5dXeg3Moua+0FhnYYOY
         TvkxQgvgFPSPkAzBqngb5D6hx6Nee2Ebf5yMpEsWmBWreGdmI+sF/gzUWeaCuvCwZ4Va
         NgaKDVvxssoun/yIFoPsxyyICG7VDOBhsfpDPv27BB1KXjN7fqCwV6HSi7qtZ06UBEa7
         M9XGl0F7WB8m6yxfKRbekVhzvlXKjySrkB4ejaS2NPsWo37JxhoS4VnEuW0gryiohgbl
         MLRsSJ3fgOZds3auaqHYFmcGbXW8X7huaBVwmhJdXDaYaMgfqOMQOCMxVETvwtlKhvEd
         PkRg==
X-Forwarded-Encrypted: i=1; AL+hErFdKzYnBe/sS4EvJijRoKKGjKjFA3VWi4hL7aVUlslxwm7lBc3S81WVf21+IE+iRRWFfB3NVnxv1RaBcw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqi4Scs/nh04kBleGM8IRye3FOTROf70MZUrwZJVEPg+QwMxkK
	kRidTZ2D9WSkHRxoU0T60G2I8D9LgjvXgQDwetaLBG6ahmDPoPx1IsqH
X-Gm-Gg: AZFdTZcR5cUmmAjvV3WDZM9MEquDIij6YMd3ERF5yVinbsN8Q4rzL4SE5oTYqxeHsC+
	CfWBAg/MDAhMksZ/cnfM2YnH0aEaeevgQ+lp/LpPKxxo/vGvQCw8r5Fjo6Wygr+CRr4gOVF9pQ3
	FoIvXIX7R5RMgz7Zo12UmTGt32MN0pF2gN6AqmfwLpmobQdwAHtmW1TPt1Z5gi1dVsoQtcUO1zQ
	3sk5W8TVDeM/4uqXIT68ptepdzwoNVLYpmOlUiTkacavXhRvEaaFzXBhMyYdvMs9RxQS1ExD5Wc
	WY0SXaF9ioaYcQSLKbd7odQkDDQsG8ejUbObG+bCv+jifXqsGnmqh0xWAHR2gBNQJGFdzSoS8+Q
	kp5MyvzZLGhy0y6EmVEY81Z3iTlUTIyhfacEslez68iRYmwNOfzvB3lHzRSZLFUBc9lmBYUkoUk
	8r/CEBB/BaMEn1cIg3aYU8umFzrjyaVvvN0hYHAtROfcF1tbm4peAaIc4PqHWd/L52te4MccUcD
	aSEstIaIxiQsKrmfZz84/dQH8twFmfTEfmiOT1GN4FrxMw9POfIL9v4kua4CMiZ8grvO0YtO2+/
	TwPQH6XKtRkbnB83M0HO0HZRh23gCA==
X-Received: by 2002:a17:90b:57ed:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b86f0efd8cmr3743133a91.5.1796835656858;
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d297c9fsm49991a91.15.2026.12.09.09.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
To: clabbe.montjoie@gmail.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-kernel-mentees@lists.linux.dev,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	me@brighamcampbell.com,
	jkoolstra@xs4all.nl,
	woradorn.laon@gmail.com
Subject: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
Date: Wed,  9 Dec 2026 23:59:42 +0700
Message-ID: <20261209165942.245898-1-woradorn.laon@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..2404f5c9b106 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -127,10 +127,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
-- 
2.53.0


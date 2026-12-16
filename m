Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420905;
	b=il6IAn5NFRsuXU89M/vWrYzd8AH5akGfhRAr3/9vQoBIQ6XGJxKVQHFMCCyl6UUSjLsm
	 sgxpSLqAF4ALpPIJ+63jLJ1wk+dYfcQcdecBQUb6NUkbT7Zd3vLSBvd2Zt3XUyrfvZiLM
	 /2MdvofU8XGMrysmkR8I+cezdWd9tjymn7ZYAr3k4nLrJfQIC+hIyFtl2f/uR2xKSrn3n
	 61ejErJrnS4UkFU2rkeheNO8KqyknERJSrJzKa5iX3uyzP/SsYUIi4sgRaiJ3aD58nabS
	 sQVb+vTL0vkycJbLsanoBD9onU7pi9M03MSlpSQSU2yRLurQKoGXJ/GiJiBPY7kp8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
	b=sw0m2VozjbBnJ56dIiiO4gFtPub3QyOckfHNqhvV+OB39z4WG8YpvUngoc/AAVQpaUcV
	 ZQEznRZUE7Vvreu+Pf8Yv4FxlrkGlPXSJPibuU8fotqctuO5dWoxDVwvJUd0Dmro9iHZB
	 SW9UZTGkyCVs7qJ/Tk4y4mVsbgskdb2IVeCq5R+LqyIDSbHjwm8MY8JeR1xyk9Rnt38i4
	 P7dADiOW6mgpMgOvCMSAQXJ3uLR7AI/ZARU/kPbK7ZGEKr7WWOq2TntcbsUFkOnN6LbD7
	 BgT3EooImRBKBzEV7ol7k910VH2Ame/n44m6id6bLIPEyipwxgWtrffs8iMeca3YoEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ch4aOTq7;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9056F606A320
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9056F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ch4aOTq7
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03f3631b2so10326345ad.2
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420905; x=1798025705; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=ch4aOTq71YocVc9fzbpKGH0TXmVdAuCm7OXGu2PxnT98EQtUAmf167pXbF4qPTutES
         dbOQhBIkC7wR85rVsXcNvCEQDaQ39y/QpesAWDozaAIOXI/0euAYxk5Q9elsvUe7rvmV
         F7N0QaJaret87QaSW1tygbi38bAN/jK5lRldlbZSF5FDEXxkbeC5r+0QFqc234I5wFxb
         aMw9RuZU8EFsO5dTYxKxT1K2bvEITVfrWmXFsQHZwd7KdnBLVuMJMXmiespH6jAhDOPC
         aMSfyp4qqqdJXJCKNSCk/MsRv7jk/JIEbY+WwznGDbLiv2G5+BM0RZHtfZtbazY9TTG9
         Kagg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420905; x=1798025705;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=W3jTo2ZonUdpXde5EanwhGdkDCOgfmwoMw7da7gJnnclq+BLv8ajHm5puCNnUDhfUL
         +ODgUvXddMmQYYQ+CYx45A27ZRJjnBYi2fp54HvmEwYBpMA5XQnlvYF5Y9PwBd+UUlrG
         f0rvEiLIbeo171whD/6x351CmsW+MnybWEFdHMyALUAUelz01HY2mMWMTSDyz8tV7P7y
         ht3nRxvYMUYQ6zbp/iGhuplcmRrsoNGvUBsfQ4hYsqRkddOXnywQ2y6nHGiv8wnpamHu
         i9NZyB4Raq54y8SE3s/rfeUdB1VEDIgOu0QsGVAuYN8WvxHRYBrYoBUo4BatOksmH9YM
         aeRg==
X-Forwarded-Encrypted: i=1; AL+hErG0Wv5YlH2IKdOAnLNGfEWxzzPplW/WbEMaUaMaj684UXDEP0SyX72ava+3iMxANFMlgkTV6ycxlKMVNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGMUNH9TtOZCdJG2E9lrGdRuzuADsd/53LsDnTavbYpFG6teDfT
	N21NI8twcCjntg7TX4KMEhcC/ohkHQWqIbi2A1l2K+AeMdKrsTHnSzO/
X-Gm-Gg: AZFdTZefw1xYFcxmEGpi3yXlVqVJpLNssnqqTvPXJE3UTUiIEyTNZU+cydESZxxBQ9h
	OTIAsz+gLAdBibEeOQkDDAIwsspN1N5wr8jVuOprU0HnIaa6oN0w0vqv/ZTvAcfV4+zRHu6R+/P
	GJOiUnIbTZqYvKbry1PCwGRwUdK9UhNHcRAGE6znBmgfQiYyTP9QHfRBkDxM+twBfkKx7p5yKpd
	46YZJIWC5Na5Durr2+T6Ezn1VJdohLNDztz6ITtUVT3HVeRy/e3CR0QhpoqWHR4wsFxM5PTwKlp
	zEKyW0ZzFYryUocnCGKoFrPRkYfsHARCHMgTCH+IV3BKBIqcTUmOkb39kq2LGNAGlP0BDLX8yvx
	rlnLKRMyHMYhpZfJ5rNwQB/6orc4WSRp/1qSnDqjEld4VDozUbezIF4E44jQotRWKjn1V+yPdWR
	kE98sVSoZZybdteqUW8Dva26g9N1UQDZWFj0+Wi246SVezRvmJuJuLgADAIfdNc/6dUHamHyy0C
	rnjG3YJ/pPNcDequA/wjxsbQ9mImK6J2DdtAJts7WSmPrQvYad4SD4DUa0P6gcWYTwwcBNJYZ+k
	ijgvk6U4b25Iz6J3FbgGFGRGQ5WF4xF2A66pg5RDMQ7aMTdkEtPjMz0=
X-Received: by 2002:a17:903:1aaf:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f51f2945f4mr19061415ad.32.1797420904826;
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:26 +0700
Subject: [PATCH 2/4] crypto: sun8i-ce - fix comments for struct ce_variant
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
Message-Id: <20261216-hmac-v1-2-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=1184;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=PG/VzRlpAf4gJrKOo+PqgJ74H0zW0IohUP/kSF90a64=;
 b=ZIhMjycTDg4f0l0IjfPZvUM+OTUWvCawBTkxvpMJWMOuUbtOwG246Gc7pbnRucUjLZvZBNeux
 zKp2EsuURXjCDXKmpQx54Pymk1cLqHY8WL/YpQ8g6tJdGnDN1bQnpFt
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 60fdba963023..349d0736e0e3 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -128,10 +128,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register

-- 
2.53.0


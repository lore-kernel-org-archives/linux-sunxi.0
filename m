Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420898;
	b=3Nn1JW3ymt4GiK9DJkzI8fZ3EYS+CvSF8Hp90m5MwpCGyrWSDnEfTOIBdiC3pcCb9Ixp
	 4j1871lypluF0hr//mraNGr9F91n8lpax2t2kHTMaGzzUFse9I1uPQsBnE1yq8zJDv1eL
	 DHTlasNbrIYaORbi2131TtO7PuldXbXP0SoZ/p8cqPVmcBYGlLz+wxGevNjKiqV6exJzS
	 2CGMAJoawQLuSdtHcYHtiQWVy2k0/aZSJ+kmzt/CpzHD8ryRZAdps9mHYTbdJ5KsxHV+7
	 GLSS9cEl+zNe7npC/RBDqLXAYdN2SgWh9q07FqIOzGQvtiUAPAhPpTYcKaeUL2DPnRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
	b=wCmcfi1mEy6o9+lPxnukse88dFKo8p9D3BsYVIs6g/dwhX3Jn4jnlh6d+EBoysJ4Wqbf
	 jTTiYo6R4YSvdzNYcfe2lR6qggymSQ1xLJq/9Qz1sUU+4H8sn3sJ0RG0ktU4/SI+TdFY8
	 8GVq9w/A+kar4gQQVGc4ElgsvTgG5XFVz+nwMBE0FskTL2aAIdHaATi93wY/ZaawX/4X5
	 Vkfr49GYGBJ/4GdgGwKHl6rxfqaG4yLI/Q9ZZUtpJzT9iarFRbM41yQrAtFTLYHSW0zdm
	 oCk/Rc78tP8/sHAzIKfr8onVuhUh3b0hyc1gS1UYS8Rd8H/ezsq4ZmPqoelECeSWsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3kd5bC+;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2932F606A322
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 11:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2932F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3kd5bC+
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so10325845ad.2
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420897; x=1798025697; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=H3kd5bC+zSuOOEpCbTpHQaHbkU1yk4QFpFlf8VkILvqxbG74ubJ/FDMQ2ZcIwD37AU
         Ae+gna+2zLsuzTWCqmgwE/zLW8vJROLw8RYBrHRtXJr7G8ouJP3HxYkdsI0UAoZ6+w19
         tmjzi44mED8cyf9Uux8u9QrGci2An3pFLDhsTGf8s7GbvPLwWDXDlLkOr2A+QzwVC29Y
         trOIseXkZLCiSt+USpWjhW8rfWGsgd5rvXuO7nHLzEmWvBngcHdO2w0Aoacaf2A7JJe0
         gcpHmgyEt1/kU4uzuwwlvBf3JGd2pi2P6B1C6ehUsOi+hoXW2Su77p9Q37Bv4QSddCdj
         lcyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420897; x=1798025697;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=jebad8z1TKoo+XtDqJHgC6s4roYKhdK3jseCFMAVWNc+i/PDnjJZnacaa7iEptyGSi
         h8F1T7ZZHRmTRgnZLxpo7xpnzz9623L5YXXtP+Dxvfiioute57DwSOEKhGxsJyzkY1ms
         yct2y8w8a8MRru6RBoqi0w48y/Kxn9RJ1wzkDd1wVELKzAadv6riUuJWlzE+2HaUPHG+
         A4gyUGiUoJ6x0EFrVbORQIxvk9s2ybtmsHaUonbkz5u2YldxrsPx4qjK16OqyrZp97W+
         GIYzhBcf5OI0yyeS/eooV17zz71BUXpgkIhfnwRwKDhLnN8ekxx330AvpSfzvaY54yxe
         DKOA==
X-Forwarded-Encrypted: i=1; AL+hErGV2gl+KgP/hPh8QUak9bo820yKEPV+2gPJ3Ct7YCaaSnvD0pKVtML2HFBhs7hsz8rgz8jA+FQBmAJjnQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2D4m7J/Seq/qZZSOEP7nWJtQsdkAJAnOU5v8IRV99FnXqsyBJ
	ASZYdgRfpJUkwojtnqBehyQTMKGfip8tphiaMlSouQOeLNGwefWmcQed
X-Gm-Gg: AZFdTZc/aKn2cRfYCNUqaTDsrkOiNIyqZbHjRYP2+HMjF8CDm3NX4IaVGBIOKKmJtqf
	wErQCfn+pipCdyCdzkv7GM8ZVVaU0qRejvoDIA4m1kcP+6Obkg+ESosWana0k2Ri3VIIBGXAu4g
	DD4d661uF7k42dk5uxMBbmlIRjbycQXSV299YgRlXN3qRHt7jYl6GU3UgFF1PbaFXRsKwj/yyWP
	GjfdoCkuOTf/nZgo/KnYaw7FLpFH5BAh2S32ugeI7TJ/ZSdG5y6eKVoeQLNLZMk50hCROrgi/21
	EVBVmlj2hkF5V71fSIv35P9K8wt+X5xMVfCxx/mF31JbEAvMTRpS6+r7seNmwTqP6wMa6T7z3AL
	MPV781EZoYzU7iO88/L7lki2kOZpbP3QvuDWxlF9MaXUImnQu5L3yOM0bimz4pTwDldZz2P1aF6
	wPO4HzyghvOyUfDCETrcv2sjr+JjM1frSqpqlhUiNqvVdqYu7J3LABAF0EePC3QBZQ68o0QDW8/
	ywpz3/sDVkjmNHITHkyxl0oA8P6iRveVVq7oG2ytoo8zNC7KgGyaE3P+w/BnZ5tN1lFw1AnCC6K
	ozuS74jN8y8ywQKKSEXvgnKkryBFiEuUQcS4n4rAR0GLTnusv8h7QHc=
X-Received: by 2002:a17:903:1b6b:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f51f1b1a89mr18571335ad.3.1797420897357;
        Wed, 16 Dec 2026 03:34:57 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Subject: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Date: Wed, 16 Dec 2026 18:34:24 +0700
Message-Id: <20261216-hmac-v1-0-c8228105579b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3YzcxGRdS2PzlOQ0wzRjsyRjJaDSgqLUtMwKsDHRsbW1APkBF9x
 WAAAA
X-Change-ID: 20261216-hmac-937dcf1f36b3
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=2212;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=/2eJ33zQB1P1FanpFo+eKQsijbCBW3oM0ZvES0BKpyI=;
 b=8X+o6BlGzSeRn4Gba1vhNURaKOg8SQlEosmQ8WvMjZpdcVFfWPrVhjkaicvoZ61y8ZdB72JLa
 Y9PKnRt3gT6CwrBmjw38fa8JnwWIFpQT4udZ5WKljyve/1+xzy8DhKd
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.

The Allwinner H6/H616 user manual only notes that t_ctr holds the "HMAC
K1 address" without documenting the full descriptor layout or padding
requirements. The exact descriptor layout was determined empirically
on al Allwinner H618 board.

The Allwinner H6/H616 CE evaluates HMAC using the following hardware
pipeline:

        SHA(key || SHA(data))

where:
  - key is the block sized key, hashed with SHA if longer than block size
    or padded with zero if shorter. The hardware does the outer 0x5C XOR
    internally, so the block sized key is passed directly via t_ctr.
  - data = ipad || msg, where ipad is the block sized key XOR with 0x36.

With hardware padding enabled, the trailing SG is no longer reserved for
padding, allowing ipad to be placed in sg[0] and the data in sg[1] to
sg[7].

Patch 1 enable hardware padding for hash, it is the prerequisite for HMAC.
Patch 2 keep the document sync.
Patch 3 and patch 4 enable hamc(sha1) and hmac(sha256) resectively.

Tested on Allwinner H618 board using CONFIG_CRYPTO_SELFTESTS_FULL and
CONFIG_CRYPTO_SELFTESTS.

H6 and H616/H618 variants share the same driver path, but this series
was tested on H618 harware so far.
Testing and Tested-by tags from anyone with Allwinner H6 board would be
appreciated.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
Woradorn Laodhanadhaworn (4):
      crypto: sun8i-ce - enable hardware hash padding on H6/H616
      crypto: sun8i-ce - fix comments for struct ce_variant
      crypto: sun8i-ce - enable hmac(sha1) on H6/H616
      crypto: sun8i-ce - enable hmac(sha256) on H6/H616

 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  92 +++++++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 199 ++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  51 +++++-
 3 files changed, 298 insertions(+), 44 deletions(-)
---
base-commit: 4ea3d6cc1be2fcc91a3531626bec0a4d01dc85f2
change-id: 20261216-hmac-937dcf1f36b3

Best regards,
-- 
Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>


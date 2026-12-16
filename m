Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420913;
	b=FXVSTjMyjaY0o4IQn1hk7Mxi4FzvIEmAEvFzHknEFUMRzMBU+Xvk3tRuOALE4U6ylnt0
	 Cihi3DefVPChsD30CLMv1kvUO5ESwRk/SAKPKxEFQtu1Z/vh3T3rHPE7f6kK+CgM686WS
	 D/IrSKI/tI+1HleIIvMoYFkqF3ycHkCNAHS9YAIdl3iNj+aJMwMqHBSDS8cs3pfDalOu8
	 iWnP5/v2s2xEEuyvz6gS3M9M3Yx1gbtts5ItaTCUSbrMNgk69OyM9sZeyJAznQgT+m7yB
	 Yk1ouck6rlHxd4LDg9TZhxeHwash2+Xq+QmXKltpY+g9/krgKpJcsVVk5KFsH10+JEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
	b=OKd6QeEehwYZrIxd2XkEpOEy0P5YBb8YmwwC6KqQFaMK4q5N4Pfd/cpWzqULDi8zF/OU
	 BtLUAoGoogZGRemO/mAtDU404Mx3dEEkEmH025mK5KrWTs0OiXxJalbQGO4ELTMkw2Kek
	 8GHtYQFVpnYVee49uuzYVkLgAdMS0l0DoPjVhkiRZUwB/qEBRIBTQfsT3TQQnoD7Z+sN8
	 4d1yx3wbw159LCGXYFq/m+foby61HPaWF+PqZxJD0e44Pirg4jB+06oygEvDFPNpOUPfp
	 mocqCuRySbYy92R1fXXfr0hWkfdqrxV5s/PLnFVdgnRysJwjzyRiPpxmZbhR6/DeG1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcLmm3My;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54BA606A326
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54BA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcLmm3My
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f037bc348dso13825005ad.0
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420912; x=1798025712; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=vcLmm3MyR7XQm//kV453+60wRNWXHnh6SV9JPJxsmKLFNmBY96LGk27Qyb2jJ8/5Jh
         +WzJ5Eg8EzJl6BYtZKZKyV7THRESw5sn+rNh+Ke7W7CC4mdqcWOPOjlulfuuOXBSltq4
         fNwpJBTYmvsVLupCVRQEDr45SrKAyTeyKx/qGLZz7yFruF0e56Bvtdf3ZfMRny3apIrM
         gr5wcEsI/ajJJk0cKUUM5AN0I5H4KIWiKN/z8AbfIKZpDAC3T1lG1tPsG+hXk3inbzPB
         ZKrGCky3PN+omVa/TWktm/APgQN0xvNz44fjzt7uBqp1e41LG4oBn8rbjt2WOiAewXI9
         QHbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420912; x=1798025712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=vhHGwYVQ9As4xAYBFUqGgrjtv5YhGqCi1DlI/F75nbJz4Tl0nQBQY4ULcQaZnIVcvd
         n1WBTDgFj4K7o9Nu5wRAi1zgW4SRSEI9Q4QgQZaFRBhrktYnLg5No4IfC6jBZPC7Z+K7
         9/uyXSBFRNK/RfsaqLCapHhIRh25+Exuh/Oo89Tk7+EExJKLE/agSbfEUGHzYGuXg6xY
         lzRxofrZZf4lsZX5R9qwZtEKAp6nUFlhYj4XuH2dpfXSafTunCKB4+DcE00eegKfi8cQ
         guKaXJcrRTm7KpDunYf+boRYr6NrtvFW33zjwR418Uvp2ghCPgHElP0i+U+X261ZKJa1
         5jmg==
X-Forwarded-Encrypted: i=1; AL+hErE8YEK6sBznseMoK4pkFoXPxLNcDTrkhpoN8jTp3kfjPKoNQ+GzHqyaLAV+We2cqKyt2XNS1r3xuROEfQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOsBKiNH+DTHQaLWAg3q+wyHIQELxh/m6Sd2B1V3OX8Oam3lrr
	emcC4TqmabsGemyiPOGLKxB1FBk/RzLogScALLjnxJPH1ABJCEkITDTV
X-Gm-Gg: AZFdTZe9sjc8XYL2uICHqvG5t4Oy7k3CjP8Wwluvn3EUtecu+At4HrzcDMcbmvfxAYN
	HAZalMJZlbdoUo2u3pFrj20qrtWbmzVdZp3vCcsQF6KzsEGuv4c9OlH270piH1W0XbxRDb9Rz2i
	2huVnvYtlkVWCQwaT2Kdc8VVP8KIzPusQO5fY6nFadVkC7kGSrIPs6RqDcaFNMWVlzbmPYHg8L/
	7osP4L8jQaVjmPIeEca91N/+sQdQgANXr7ijVlzXhldtxCE+QuqkxNzEibJqHt0SvX9LWOxmhbl
	CeHyaDlqVMWtmFYoW/UqJ9a/R5oViVpepbOIgNGH4Z3kmuRcJ6yu6IkF37lt7bMqkgAtav5UahD
	9EenMUVm1JPFQooNIWj2VlMmQ+85rcNFgTc8qydg1NNonbRbywXpKiy2DAMtow+1Z7oUXl+oIo+
	DAWy5d9FNtyyI6qTlhpJC0nKOJKNXFXCh/iMTk/MFkgylmS/8sEyG4JgtK8tkovyB+0+EvkKR9R
	HXwhuLd24ATgbMraFX5QZpvgey9Ky7nCdHhR6o7koyLibZwCUuZCNJ2lpsj3YLkFw7upZmwV/II
	5iiAaFhKSpqvdk9XUiaK9tyZVDUgF0ava3Zb3l8+//gsIrsbh83N+OA=
X-Received: by 2002:a17:902:f78c:b0:2f4:66a0:905e with SMTP id d9443c01a7336-2f51ff5c330mr20788725ad.15.1797420912093;
        Wed, 16 Dec 2026 03:35:12 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:11 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:28 +0700
Subject: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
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
Message-Id: <20261216-hmac-v1-4-c8228105579b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=6512;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=b9+DJTxCbyFkZJcWYoY4PP4c7pmIwffBHQuxT/b+4HQ=;
 b=8MxGBv85PUeQ/Z/5SbvXOHDBcVR9IG+RLEEfuykjsoIP7nT8l5U+fLbF/hv3vHNNkyp7DJCqk
 1uTodA54w1MD2Y1cywejhqXUdwlopTpplR8Tt/n7PZBCkcl4mqhhQ3b
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Add hardware-accelerated hmac(sha256) support for Allwinner H6/H616 Crypto
Engine.

The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
HMAC-SHA256.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c | 47 +++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 10 ++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  5 ++-
 3 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 41d58982e03f..380a6a2deb34 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -39,7 +39,7 @@ static const struct ce_variant ce_h3_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -55,7 +55,7 @@ static const struct ce_variant ce_h5_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -71,7 +71,7 @@ static const struct ce_variant ce_h6_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -92,7 +92,7 @@ static const struct ce_variant ce_h616_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -115,7 +115,7 @@ static const struct ce_variant ce_a64_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -131,7 +131,7 @@ static const struct ce_variant ce_d1_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -149,7 +149,7 @@ static const struct ce_variant ce_r40_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
 		.do_one_request = sun8i_ce_hash_run,
 	},
 },
+{	.type = CRYPTO_ALG_TYPE_AHASH,
+	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
+	.alg.hash.base = {
+		.init = sun8i_ce_hash_init,
+		.update = sun8i_ce_hash_update,
+		.final = sun8i_ce_hash_final,
+		.finup = sun8i_ce_hash_finup,
+		.digest = sun8i_ce_hash_digest,
+		.export = sun8i_ce_hash_export,
+		.import = sun8i_ce_hash_import,
+		.init_tfm = sun8i_ce_hash_init_tfm,
+		.exit_tfm = sun8i_ce_hash_exit_tfm,
+		.setkey = sun8i_ce_hmac_setkey,
+		.halg = {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = sizeof(struct sha256_state),
+			.base = {
+				.cra_name = "hmac(sha256)",
+				.cra_driver_name = "hmac-sha256-sun8i-ce",
+				.cra_priority = 300,
+				.cra_flags = CRYPTO_ALG_TYPE_AHASH |
+					CRYPTO_ALG_ASYNC |
+					CRYPTO_ALG_NEED_FALLBACK,
+				.cra_blocksize = SHA256_BLOCK_SIZE,
+				.cra_ctxsize = sizeof(struct sun8i_ce_hash_tfm_ctx),
+				.cra_module = THIS_MODULE,
+			}
+		}
+	},
+	.alg.hash.op = {
+		.do_one_request = sun8i_ce_hash_run,
+	},
+},
 #endif
 };
 
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index af1444541088..e9737d7fb9b6 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -40,11 +40,19 @@ int sun8i_ce_hmac_setkey(struct crypto_ahash *tfm, const u8 *inkey,
 			unsigned int keylen)
 {
 	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
+	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
+	struct sun8i_ce_alg_template *algt;
 	unsigned int bs = crypto_ahash_blocksize(tfm);
 	unsigned int digestsize = crypto_ahash_digestsize(tfm);
 
+	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+
 	if (keylen > bs) {
-		sha1(inkey, keylen, tfmctx->key);
+		if (algt->ce_algo_id == CE_ID_HASH_HMAC_SHA1)
+			sha1(inkey, keylen, tfmctx->key);
+		else
+			sha256(inkey, keylen, tfmctx->key);
+
 		tfmctx->keylen = digestsize;
 	} else {
 		memcpy(tfmctx->key, inkey, keylen);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index c438cdb6af71..b8311f24744b 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -58,6 +58,7 @@
 #define CE_ALG_SHA384           20
 #define CE_ALG_SHA512           21
 #define CE_ALG_HMAC_SHA1        22
+#define CE_ALG_HMAC_SHA256      23
 #define CE_ALG_TRNG		48
 #define CE_ALG_TRNG_V2		0x1c
 
@@ -76,7 +77,8 @@
 #define CE_ID_HASH_SHA384	4
 #define CE_ID_HASH_SHA512	5
 #define CE_ID_HASH_HMAC_SHA1	6
-#define CE_ID_HASH_MAX		7
+#define CE_ID_HASH_HMAC_SHA256	7
+#define CE_ID_HASH_MAX		8
 
 #define CE_ID_OP_ECB	0
 #define CE_ID_OP_CBC	1
@@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
 {
 	switch (ce_algo_id) {
 	case CE_ID_HASH_HMAC_SHA1:
+	case CE_ID_HASH_HMAC_SHA256:
 		return true;
 	default:
 		return false;

-- 
2.53.0


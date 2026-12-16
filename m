Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420902;
	b=SWWNijjwms/4Z6smVyefnD0E98rMd5szoIAwmPVC7k9b7+nuaBWVnaI/mU2/2ZZVTaVD
	 Q6GOi3coOXP71EaiiVcyS05Mo20eedfCP7gQc3Q1OxkqPIeCukjjjndZF+xJMysR3R3/Z
	 lWpVnXwPbvW7JFeNyCtwb04681FP7ZOm/ZgpfGgFOi6XXwZWR0qNPm95WZtv0uEM/QgbV
	 TclixqsAre6Ae541EWFNmfihVKctEqkJ19NYgh1ij7IQSps5Jc0evp+j5ugpKcvJpg55Z
	 0vvSZqsU4y4g31Wtgx/GYJag4qymfS64nO/YQC3urbWKu/mcj/PvBMFBVa278iyPutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fzlnvoPERNcY6UEbTC0HEow8Th4OP5suEvREMsroK1U=;
	b=D3mfgJ1QCyHKxHCZNzUlN7JT1bgVUEtcF9aaYxNuxvv5gwjuYN9o3tqS+l5wOBVkIHCM
	 nEemJ9xjUvRHEARiqb5PS5bbfYxrnT4EUeaRBncY+HzImMfeqQrhpENh13pNZKrab/UGm
	 mpX0NKbBT0M7C2/eum/fN2CEHuRQW/7NuDbZD++iMH9kPW7WXtkRQcQMdjMcrmgoshqoD
	 c8zZcq35VlmWh+ikwQ7HTau2McIuXO/IlNXcntnz4+rMzVbdMJXuVzJcI0MU1jInVXpKA
	 quTDE45cslSeZqY0gjVXxetGvJ2kgnVxK6zt0Ueb7x+ps2fz9S+thbLbOZcK6uCZ6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7HMdGoI;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45A4606A32C
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 11:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7HMdGoI
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f06ff94acfso11479455ad.0
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420901; x=1798025701; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzlnvoPERNcY6UEbTC0HEow8Th4OP5suEvREMsroK1U=;
        b=w7HMdGoIHKFsTCSRliy+RMuoXOGcGtOfygq/BKqqdxq7K0Qnum5IzmXljFZlvalSv8
         fekTXkpc8Ib18zqai5llXQMWIdgqs0vgx3zQ5+suMyvXvMfOgXhbwdGQ89fUdqpSYaxM
         AYzOKosworRE2j7AKpw48MleshM0CxIX91C+/w0356bu9g5FZfLZ5ffFsh7F/C3t5h+b
         39guzdKi4BJEEJszPaP5VGeqo8dARve36tYaScTlLyvbTJ7EeOlAu1FLqJXfQPdZtjOF
         6TUY6j8xRVRd06aqQQuSxvvy/E6lW6Nhm1hFZAR1HewvcwXODTYfjgc1V9Le4kNFMgni
         PQVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420901; x=1798025701;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzlnvoPERNcY6UEbTC0HEow8Th4OP5suEvREMsroK1U=;
        b=B/mK5dD55YBdldQcaEeAOOqK+Exz+PQlQ+Vca6JyspuGY/j/8x3vybk590OFZpMq2g
         wF2WF/1E95jI353llcT3Pmeejz6FXv6zD1WOo2fhOPJKoKo7kIRLb4/B5wVk3oTX8iqs
         +4JKJFZzf0rTrn8EPJeOP5Mfw2tBwLOH/tDNN3SvHCsBAo9aY9z1LmGZCUqUOvlsLa42
         7XI+oRqKszu6kOFEN1Jnq2aAQK6zZrEjpDhSXy9u2+5hlK1boa9vCWuoy4Wx4KVZRI0+
         nKMvp/CeNM2+UZLiYAvoOaC6pOVnlFf1y4dfMLO2jKuIiD6uUJ8rjEuTNgdiX32UcOz2
         nRYQ==
X-Forwarded-Encrypted: i=1; AL+hErEI0NQZ35kgNo+8Vj1e+TIEr87Sf6bx2UQDYR7aYb7Ud6I//QRNPnVrJWIXIB8AEV6VPEBvgMQI16Bbgw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFsPTglX52PYcseePbDpKLdsK4h2d+T6cQLEj+14REdgDlDP4Eo
	z3+spJCwosKvDlzFVGSS6l6I/t9qKyZfKKoztyUuXCCkh0xDYqkBWZ35Km4TY9EPEc4=
X-Gm-Gg: AZFdTZelzro9Lg73sBqRUJn+tI95m/ciI4ESdmzaqEOoP7s9cjwU54J4yeIvGwqsGQP
	Fn2iF+ip397Csnf10KhxJCcjY5vPSorP7BBQgVP66WUAq+oXs7vh7PGO7Lhr9967YARTPxTceh4
	NXMR0dI8S+EjjNZ5mEfMIV+7uICJdGWAf9J3v9D8aUQfp9RnOgVA+N93EUculqup7ExQCeDeCs6
	IuRHGKcz6EKAd7vfeJMVRHE/8zmJFSRYV5y8t2vI8EIAeeSrmpFcq4944qwSh0XMm9E2XH/0ACq
	B3mG2fKn/BnCNznXz89xvJIp40GFDR+2vwNJ1mYAbLmngI0ysnJelaMuO9P/lUOW0g0d+9VA0Wz
	F3klu/CvP5qmsDbjbHiVRsfr/SoaLqzwx+SqYPg5jQ/tOqU7QXoP6qv3AY8xc96q9KcTaJ8RdCg
	M68zfBmGci7wbNnvF2icyhG8bdAA1FFvJ/bI+uHhm9Hb86llZyU2JJizns8XPMKmgMRu/vgENhx
	Vkk6YI/xMeyvem9kTuwzRCjO97ci6TpN5wEmFDVwrzK8TBwsOrGgv6WDHk/g09GIGHsZz6i1x0l
	9o1FVcD4mbtJWJ/2Az93Em2Q5kW6xE0sP1QzoSuwb2Ta/0M3go6S5gCB
X-Received: by 2002:a17:903:fab:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f5323bccbdmr7582055ad.42.1797420901141;
        Wed, 16 Dec 2026 03:35:01 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:00 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:25 +0700
Subject: [PATCH 1/4] crypto: sun8i-ce - enable hardware hash padding on
 H6/H616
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
Message-Id: <20261216-hmac-v1-1-c8228105579b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=8942;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=u7C/QDOyKKAJybVlFOkWaYlSpZPcxy9xQ68KOm/7DWE=;
 b=9n+zXBn+O3iF4Ct15IhxPOBMqkQgWPpvH0ZVUjzrdA8661lZkJBaeIVl5Hg04EuJ7dBIHUhVc
 1B0TIXdYdpZAmom9lyaKLCdja+4VRjrwcsS68Xwk60bdWRKPXm1pIIe
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Allwinner H6/H616 Crypto Engine supports hardware hash padding, which
avoids CPU software padding. This also allows the driver to utilize all
MAX_SG (8) source scatterlist entries instead of MAX_SG - 1 (7).

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  2 +
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 92 +++++++++++++++--------
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      | 13 +++-
 3 files changed, 76 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 21762bd408e5..4228f0f4197d 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -78,6 +78,7 @@ static const struct ce_variant ce_h6_variant = {
 	.cipher_t_dlen_in_bytes = true,
 	.hash_t_dlen_in_bits = true,
 	.trng_t_dlen_in_bytes = true,
+	.hash_hardware_padding = true,
 	.ce_clks = {
 		{ "bus", 0, 200000000 },
 		{ "mod", 300000000, 0 },
@@ -99,6 +100,7 @@ static const struct ce_variant ce_h616_variant = {
 	.hash_t_dlen_in_bits = true,
 	.trng_t_dlen_in_bytes = true,
 	.needs_word_addresses = true,
+	.hash_hardware_padding = true,
 	.ce_clks = {
 		{ "bus", 0, 200000000 },
 		{ "mod", 300000000, 0 },
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index d01594353d9a..e7f8cbbd6d86 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -201,8 +201,10 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
 	struct sun8i_ce_alg_template *algt;
 	struct scatterlist *sg;
+	int max_sg;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+	max_sg = MAX_SG - !algt->ce->variant->hash_hardware_padding;
 
 	if (areq->nbytes == 0) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
@@ -210,8 +212,8 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 
 		return true;
 	}
-	/* we need to reserve one SG for padding one */
-	if (sg_nents_for_len(areq->src, areq->nbytes) > MAX_SG - 1) {
+	/* Without hardware padding we need to reserve one SG for padding */
+	if (sg_nents_for_len(areq->src, areq->nbytes) > max_sg) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 			algt->stat_fb_maxsg++;
 
@@ -326,9 +328,11 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	u32 common;
 	u64 byte_count;
 	__le32 *bf;
+	__le64 *total_length;
 	int j, i, todo;
 	u64 bs;
 	int digestsize;
+	bool hardware_padding;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
 	ce = algt->ce;
@@ -341,6 +345,9 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 		digestsize = SHA512_DIGEST_SIZE;
 
 	bf = (__le32 *)rctx->pad;
+	total_length = rctx->total_length;
+
+	hardware_padding = ce->variant->hash_hardware_padding;
 
 	if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 		algt->stat_req++;
@@ -352,6 +359,10 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	cet->t_id = cpu_to_le32(rctx->flow);
 	common = ce->variant->alg_hash[algt->ce_algo_id];
 	common |= CE_COMM_INT;
+
+	if (hardware_padding)
+		common |= CE_COMM_HASH_LAST;
+
 	cet->t_common_ctl = cpu_to_le32(common);
 
 	cet->t_sym_ctl = 0;
@@ -392,34 +403,50 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	byte_count = areq->nbytes;
 	j = 0;
 
-	switch (algt->ce_algo_id) {
-	case CE_ID_HASH_MD5:
-		j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
-		break;
-	case CE_ID_HASH_SHA1:
-	case CE_ID_HASH_SHA224:
-	case CE_ID_HASH_SHA256:
-		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
-		break;
-	case CE_ID_HASH_SHA384:
-	case CE_ID_HASH_SHA512:
-		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
-		break;
-	}
-	if (!j) {
-		err = -EINVAL;
-		goto err_unmap_result;
-	}
+	if (hardware_padding) {
+		total_length[0] = cpu_to_le64(byte_count << 3);
+		total_length[1] = 0;
+
+		/* 64-bit length for 64-bytes blocks, 128-bit for 128-byte blocks */
+		rctx->total_length_len = bs / 8;
+		rctx->addr_total_length = dma_map_single(ce->dev, total_length,
+			rctx->total_length_len, DMA_TO_DEVICE);
+		if (dma_mapping_error(ce->dev, rctx->addr_total_length)) {
+			dev_err(ce->dev, "DMA map total length\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
+		cet->t_key = desc_addr_val_le32(ce, rctx->addr_total_length);
+	} else {
+		switch (algt->ce_algo_id) {
+		case CE_ID_HASH_MD5:
+			j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
+			break;
+		case CE_ID_HASH_SHA1:
+		case CE_ID_HASH_SHA224:
+		case CE_ID_HASH_SHA256:
+			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
+			break;
+		case CE_ID_HASH_SHA384:
+		case CE_ID_HASH_SHA512:
+			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
+			break;
+		}
+		if (!j) {
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
 
-	rctx->pad_len = j * 4;
-	rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
-					DMA_TO_DEVICE);
-	cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
-	cet->t_src[i].len = cpu_to_le32(j);
-	if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
-		dev_err(ce->dev, "DMA error on padding SG\n");
-		err = -EINVAL;
-		goto err_unmap_result;
+		rctx->pad_len = j * 4;
+		rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
+						DMA_TO_DEVICE);
+		cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
+		cet->t_src[i].len = cpu_to_le32(j);
+		if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
+			dev_err(ce->dev, "DMA error on padding SG\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
 	}
 
 	if (ce->variant->hash_t_dlen_in_bits)
@@ -448,7 +475,12 @@ static void sun8i_ce_hash_unprepare(struct ahash_request *areq,
 	struct sun8i_ce_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	struct sun8i_ce_dev *ce = ctx->ce;
 
-	dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
+	if (ce->variant->hash_hardware_padding)
+		dma_unmap_single(ce->dev, rctx->addr_total_length, rctx->total_length_len,
+				DMA_TO_DEVICE);
+	else
+		dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
+
 	dma_unmap_single(ce->dev, rctx->addr_res, rctx->result_len,
 			 DMA_FROM_DEVICE);
 	dma_unmap_sg(ce->dev, areq->src, rctx->nr_sgs, DMA_TO_DEVICE);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..60fdba963023 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -37,6 +37,7 @@
 #define CE_ENCRYPTION		0
 #define CE_DECRYPTION		BIT(8)
 
+#define CE_COMM_HASH_LAST	BIT(15)
 #define CE_COMM_INT		BIT(31)
 
 /* ce_task symmetric */
@@ -131,6 +132,7 @@ struct ce_clock {
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
@@ -143,6 +145,7 @@ struct ce_variant {
 	bool hash_t_dlen_in_bits;
 	bool trng_t_dlen_in_bytes;
 	bool needs_word_addresses;
+	bool hash_hardware_padding;
 	struct ce_clock ce_clks[CE_MAX_CLOCKS];
 	int esr;
 	unsigned char trng;
@@ -298,20 +301,28 @@ struct sun8i_ce_hash_tfm_ctx {
  * @nr_sgs: number of entries in the source scatterlist
  * @result_len: result length in bytes
  * @pad_len: padding length in bytes
+ * @total_length_len: total length buffer size in bytes (8 or 16)
  * @addr_res: DMA address of the result buffer, returned by dma_map_single()
  * @addr_pad: DMA address of the padding buffer, returned by dma_map_single()
+ * @addr_total_length: DMA address of the total length buffer, returned by dma_map_single()
  * @result: per-request result buffer
  * @pad: per-request padding buffer (up to 2 blocks)
+ * @total_length: per-request message bit-length buffer for hardware padding
  */
 struct sun8i_ce_hash_reqctx {
 	int flow;
 	int nr_sgs;
 	size_t result_len;
 	size_t pad_len;
+	size_t total_length_len;
 	dma_addr_t addr_res;
 	dma_addr_t addr_pad;
+	dma_addr_t addr_total_length;
 	u8 result[CE_MAX_HASH_DIGEST_SIZE] __aligned(CRYPTO_DMA_ALIGN);
-	u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
+	union {
+		u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
+		__le64 total_length[2];
+	} __aligned(CRYPTO_DMA_ALIGN);
 	struct ahash_request fallback_req; // keep at the end
 };
 

-- 
2.53.0


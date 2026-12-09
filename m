Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827244;
	b=5E+vWzyUFQWbhBj4fHB3/jTa/nSINoYbDEXj+J1fKmcdm/GneDUDY2xVk4dD2X1PLb51
	 Rjxf9sBa5u+gYUqt3+zGkiAhSXcS6dX1KS11xCHUqi/1xWUYNLuhWn3+KPT7nQKe1j7oO
	 ySvJee/DWj7/8txuiDr5Sa38tXrpxNrjrnywdTvwy54FQYWzuobYJBNqq078NDv/tHmXu
	 ICp/BMwsu+xWm1jyLBgYZc57tZa1immSm8144wBOiQTUqyl8eAAEV+5C0fxl3K9jY15a3
	 FxlT5X86N3erw1r/cbFMlNcINp+DeJTfai0TiHxWa+x8kCYpSxD4ViVpr4Wt2aIF5dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTo/6PZbtKztbkpVbiWZOCtdsudkmTr9eEbUYuxJPFU=;
	b=jVOqCxFy6eA1q4MWr0d1vckdinvZQWzcHgYUskR0E3l9fMWmUpPRFU67+RIsTg9rzLqn
	 1nEAIqsWiao6vTpDdnuGPaSEqwKiOoN14Y9U27TAptcIoNyIK8MLJuurGeuXX2EHa98Ie
	 rBcJ/76qEofgldA9khLlBlsT2uWF+l60O7LeAr58QDWZJHtYnMOdGKDBL1WMwDPzvxnb9
	 vd+Y7kVaUn9Gui7OyVmzgLebsAnb61FmRzbrLWq3USxi4CX/IPipWE93HiOjldssI7Ke9
	 kgfc+fZxHwKjiPVmfQPiLBB1hkIq2IT8PMMSCEGTkizCXnyWB0+hhIWCWb/rpYgzJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUoBCB0e;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A17D606A692
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 14:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A17D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUoBCB0e
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04fab527eso9536365ad.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827243; x=1797432043; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTo/6PZbtKztbkpVbiWZOCtdsudkmTr9eEbUYuxJPFU=;
        b=TUoBCB0eaB/JPXbwwx3JehFIYxx2dMEYiv5x77J7A1kIU6IMsi8tjdUmINqQ4EN2va
         hEcwDY3XllqSVr3kmbnx4STG8U8WxSFaCTHGUvkzubMFi62D5Of/hBcTGWxdqxCDpnnz
         l0MRMN/11q8YMvowKcHnipT7b87vxUVxWeldHH2W72gr7nD1vEXvRC0pRWqyOJ6O/Wa+
         EbsOPQsMW+lG2l4pB9RmydM2wPrHTTZ8mhYqUWdk7Y03DLAs1J1SLKJyG0DTEeNPbEmk
         R1Wde1FMKubluVzbvr62xKqXRjm9EpjW0FsXFLyPup3kuxQgy39l0d0pLa93fm6gYYjx
         Tz0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827243; x=1797432043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTo/6PZbtKztbkpVbiWZOCtdsudkmTr9eEbUYuxJPFU=;
        b=0XPZBkz46/2ve2R+JzH55py+ydaX3uH3Vl2sj4L6SNANgHAGMMsKi8EDsWOfIphF0K
         yJLbcrIyWEzm0Z5wRYEZa+tbJWF1BYCqq5a3QvBAFJPHv0DgAIa2u/CrP/Q8ny/OH6Tq
         F/tyKgURPAzqJm+TUVFSKkKZ4gd+q+ve5e8ompLhrafWBJQlNBG44Dp3GcQt7rrj+rH8
         xfEHLhFUrcv1IdJ1JE/seFsBuTISMPQHltm+YfRwryB/Ey/Qqt7BWYZ04Y/md+mtuiOW
         NjAX8mrATzUvOGgDQc0F6QdWsESEm/Hs/Z5dWcPtv+Kq2/8GcJufph+zmXpln637lJ7e
         P7Vw==
X-Forwarded-Encrypted: i=1; AL+hErH64WKInYyiZ/EnwvdHQXiu/yvh+jz5P0hXLi1pupaTdKkxId70iovdozEvTw3/GOb4TCsi0To4MgXyJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6Hlp9HshajtTD4VF+CyDHSmwRze98T8Z/nArHRxMbmAk0sRTF
	W6OYSCKXra+vWak28R2YkRJduIW33VF8AF5dKz6gsqDqGPr9wBcoHVa7
X-Gm-Gg: AZFdTZc7egypwPZSsB6lEmEPfkKcDWVj9hmVT5uIdBZpyTJeCP0LLJm64wAsVts5bBs
	ed7q8ZG9kXF/PEXRWTyMqMAJZuh/AaqWENqfI9RthIBaxCqPcUKdnL5aC3c8GEy8DYY6EON7oP1
	jQqi4NTJyK/4BdLV0kLb9WewcdS/8mXKCn01q62NClrrvO14LVL9ZF37XttsgWHYTLktppyIZ97
	PKwFxHlaT8PVQ5rDZd4wS0qb5179lp45OGgcOTFI4mjjtCosWquvGoFeGEC6qbygOM9Xfv4zY4K
	rsINmUEdo9WzdbHyjes8Pby8XwocVQ7XWMlrHq9J/Ac2DCtTwwqQk7L4iDv5PEdz9Ofnoac7ojE
	2hXEof413rpOcWWlsC7SvuiFTZb0SfjvqFjnAteeNAgjRkH7GX4xpcpMq5VGbJPjsWe3LBS8SuF
	ZxCLMDmu3kF/UCTbRdX47sNJbn9/wg1DEoTKnrdnpEns3eJ/AgN/+P8nxIYpmDJoKevrZiXYeHd
	JBnMZYwqnrVuyvhGLm5wE4+ldSz6ia67wniepRAGuAHvJBySMbe6Tjf6PGHwiM2IxpMDQSwO1il
	UWoULkx2jfrv18NtAj+bLj9RDvHi
X-Received: by 2002:a17:90b:1dc2:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b86f5082bfmr3031494a91.61.1796827242426;
        Wed, 09 Dec 2026 06:40:42 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b6bfd9sm2370091a91.9.2026.12.09.06.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:41 -0800 (PST)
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
Subject: [PATCH] crypto: sun8i-ce - enable hardware hash padding on H616
Date: Wed,  9 Dec 2026 21:39:12 +0700
Message-ID: <20261209143912.241803-1-woradorn.laon@gmail.com>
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

Allwinner H616 crypto engine supports hardware hash padding, which avoids
CPU software padding. This also allows the driver to utilize all MAX_SG (8)
source scatterlist entries instead of MAX_SG - 1 (7).

Tested on Allwinner H616 with CONFIG_CRYPTO_SELFTESTS and DMA_API_DEBUG
enabled.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 .../crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  1 +
 .../crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 92 +++++++++++++------
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h  | 13 ++-
 3 files changed, 75 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 21762bd408e5..2e180479230e 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -99,6 +99,7 @@ static const struct ce_variant ce_h616_variant = {
 	.hash_t_dlen_in_bits = true,
 	.trng_t_dlen_in_bytes = true,
 	.needs_word_addresses = true,
+	.hash_hardware_padding = true,
 	.ce_clks = {
 		{ "bus", 0, 200000000 },
 		{ "mod", 300000000, 0 },
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index d01594353d9a..08499d1a4acb 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -201,8 +201,10 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
 	struct sun8i_ce_alg_template *algt;
 	struct scatterlist *sg;
+	int max_sg;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+	max_sg = algt->ce->variant->hash_hardware_padding ? MAX_SG : MAX_SG - 1;
 
 	if (areq->nbytes == 0) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
@@ -210,8 +212,8 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 
 		return true;
 	}
-	/* we need to reserve one SG for padding one */
-	if (sg_nents_for_len(areq->src, areq->nbytes) > MAX_SG - 1) {
+	/* Without hardware padding we need to reserve one SG for padding one */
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


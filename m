Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757499;
	b=OprQC7WNgeZwhEg3TzB9LFoC3LnUZFiSEPGIcwjQlvX2l3p0Sg5w3Upp8bx8UoPxm0GP
	 l/pMOidaKoxIwIuHXAidS8yVKHKBprKiMq8MJYmwy4T/0Mn8WysKNLwGfvHjLFDIzBDRQ
	 CLXZeban+25/CsnVwdI+C/Yzdp023JXIvwlV+StoDr846Gt5j5W4k4s3Mst9LBUKkVbsg
	 ZRIMTHIk3+D07W7jqygGqpSDrUlLt3b6tJ2WNFF0IGUFzv9YcpN1zWKV3dkrlzjXo3trk
	 yYeQJ3AmIJuQMB0thkb/PGjhCcEl3vUEbVXTruqzPTRy4qR75sos3QNVE66+G8mImvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
	b=GEJ++yCch9QK1wpgbH1nEjCEEGKnNHsdBl3/OmsebvwFb22YRmP41YT43qOyKbT9DJzK
	 tsWsfifPF1hrc3425RU4bLHK64YxhOB71rO0vcQqSPLiF5ONKiq6MpkR8fKmkqURARZDH
	 h6iTH+cKmYWJRBhJyhqDtDCOeceNinoTh6GP0JKYtftbQAQ8s+6BJ59tGZyYU5Vq35hV1
	 nZSHd7porS0+fOd4Ff0PMkmXZxC0uhciFNylKkRtjNXQIsRiuw7U/N43LEGTvYJiqzvvF
	 QuCG1WkTEuK7JeXZHuEXWOugNjWh2TKVwEEA1vwrs/ZNO5uV7OIavsONJM2bzpHRoig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x16IAjqU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9825A606A339
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 09:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9825A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x16IAjqU
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681db4ba033so760624d50.1
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757497; cv=none;
        d=google.com; s=arc-20260327;
        b=WwOlSkjehsjWeci4EuzDz0utmmI19n6wmdPU8vJRjr3pi5mbojPXerFOLOS2kH+VEr
         KQ59f5FO+x7+fXTwvH/o+jqH189PeU7tgywcTI0Rhl6IaWuLmdbXZQQcIhhSHGecCyBk
         9HHFlpifn7gqGL4keaiZEaP8xjx0hBbdoWWoNfvPk4qsktEro0+jI0P6wQMlU/dNOWE8
         B8DWFws2tPrrCHwGdNFTfjfPKCzpQf3AeaXPei5BVw1nKyZaEUw6vToSHcu6yUIgVKz+
         9GKeVDGa+M4zvfgIxAvWnoWC2mh4rpQny3Pv24j8riW4m8xTUKNaR6ZqNAF8WQcew1Sx
         OMHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        fh=ygKgb9yWGSWzgp1rVzPEUXoGA+cDmYovszqh0n7G57U=;
        b=JgTFlir1Z0nHEon4WKA64Kawi4yF2bDdfEkj/koI10+goo7Cct42011JdWVqavMzrk
         eHuRB3sI1YbiJ9QMMUoPaMV79ZyLEFnnk/NDoKsDVO+r6dkVwhSmrgsbf7j5/LHIJMsa
         dZIFNzco9KREvrkCOIJkzevwNymKzMCxS6SVbmIwWXypFj1sJUPQ6y5fHWsn65rIUTAW
         bjTbi6y5Ij/7fQXT3+MqciA82qkxmzEgVGbKLnX5GLTWc4nPwvdOpEwuWZEmSS+6GIfF
         8td2jbGIcOPBzqRAqk2yUlmPDJtRBjGEB9YsEl6F78KY4/PpCuP2rPvtVR7xEXCTjGg2
         yKAA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757497; x=1798362297; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=x16IAjqU06udbInw4JWyhTaaQjcpZPo2DJvoRG2G7CRJySNNL4TyxZjx/yHMMeOej6
         ZpMAO+LyXH72kHlpY9cTmc146uQ9YGNDR8OC+dN8r8iIZMoUWcBDi7fvMltO5ip7eeOA
         lOQ3OyHDli/bGAzLFupYszCeyA6gIt3h7X/Do/cOjypmET7/Y+myymzNmAFeUEO+ipkY
         lvzychUs3VqJstpPwRL4ho8e7Yn6eiBGIoaSzPhlzsoGd/3Oh7wM7MXXxTSSmD5qKmjz
         T7JyRValKeniy5iwRuq+OU77YFAJNcvbl+3ms46xHui5+4ASr/xf2LzrxK7RqF01U1yn
         cxdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757497; x=1798362297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=c7uGLGjueBI9V/iz9J5ARr80WtFjBPiObvBIy01skEA0ZndhCXG02WXUd2jPqlpeRo
         AkSIKf5cy8IzSJJiiwLOsqdhxOqiaxT08E1DHKYXl2YwZfOTNHwWGu7PmObsTECutMh8
         SX8LLBNCbB41sHtj5btE0gCaY6UFkwsxXjFf+YV/xSFTEkO+xdPXujQNtVEguiyNjUWm
         cEk+IllU4+BqgB0citd3ZFBL0P/Htd5lV75od7CzGYozXumobulSIaTwJjtCFbLIG57j
         2o/GaXqKjUew5n/RZLu6s+fM/uRqe467B7i2SprF5VEMUL0gC18jpt+hDjdnjzg4zoR1
         FCcQ==
X-Forwarded-Encrypted: i=1; AL+hErEdmmCxSkx7P/ggMlUcOdaWMVehgwUxefz6/JgZeBgDOVTuoIirVDqsVkmbt7+kHL3DnzyAteHYvmBqnA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRNG40+/WW0mvch1Qvdbj7qMcQ7IR71B0n3JLjW7RmSdgonfSc
	rNJO7gqF1VrqGRJMyBFN24+68hDIpGUAxRsx4UEHi+tJXiN5YUOLMcQtPhqWs7hXDRZkiuO+2Bq
	cEtqvkshVYhOEiiJNo5DX3naQPyO7a/Q=
X-Gm-Gg: AZFdTZeymD5pIRo6YlmpcizyCJx7+HJj2rh62J5FF9pmqI2T0GaIw5OuqJ6YJlABJOP
	Ca0es05bIfVrHdBrDasy++Dse51gZuiW9zvayNNnB0ZJ4AcPllvo5YsmRAVtOveUbshZS9p48BI
	a8xkf13LJTXKsknLYghmnsYwFTqmM666WmYYenW6AyAIknocAHS8rKHxcMQMoaOzcfH80wMOPWk
	abysuNAeX0IOV/hWdXjaGt9VUp8C+9ZqhYqSF8YIK4bnXvzDvTsNF24DBQdQAx5uoxHwTmUiIdD
	UyQMyc3xh/AjYwW6ORJ+pbw9clnDe4fOHOP36zDCE0s+x1AaH5sfCNVQOkVQxaaI82sOhqILh8+
	ybmI93GId3BEsdwLLMkfWMCiYcfK9qRHYEFcTcgjCBa9fZjWh3j/jNtzD
X-Received: by 2002:a05:690e:1181:b0:681:e3ba:e9e2 with SMTP id
 956f58d0204a3-681e3baebf0mr792405d50.51.1797757497308; Sun, 20 Dec 2026
 01:04:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 01:04:56 -0800
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dongdong Cao <dongdongcao84@gmail.com>
Date: Sun, 20 Dec 2026 01:04:56 -0800
X-Gm-Features: Aa3M54pULeUvFjrAKKmAwU0t9rhXxNxKM0Fpf-ko_eJlQOKchdJnR5RRiD5qd9Q
Message-ID: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
Subject: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps declaration
To: mripard@kernel.org, paulk@sys-base.io
Cc: mchehab@kernel.org, gregkh@linuxfoundation.org, wens@kernel.org, 
	jernej.skrabec@gmail.com, samuel@sholland.org, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

From: minyu_c <dongdongcao84@gmail.com>

cedrus_write_frame_list() already initializes sps from run->h264.sps.
Reuse that pointer when computing the motion vector buffer size instead
of declaring another sps with the same initializer in the inner block.

This removes the Sparse -Wshadow warning. Rebuilding drivers/staging/
with C=1 CF=-Wshadow on x86-64 confirmed the warning was gone.

OpenAI Codex helped identify the warning, remove the redundant declaration,
run the build checks and draft this commit message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index fc54d99..e3d5b27 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -140,7 +140,6 @@ static int cedrus_write_frame_list(struct cedrus_ctx *ctx,
 	output_buf->codec.h264.position = position;

 	if (!output_buf->codec.h264.mv_col_buf_size) {
-		const struct v4l2_ctrl_h264_sps *sps = run->h264.sps;
 		unsigned int field_size;

 		field_size = DIV_ROUND_UP(ctx->src_fmt.width, 16) *
-- 
2.53.0

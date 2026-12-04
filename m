Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381508;
	b=oUZcZwA8WVhhPgMd54bJHVgMalNwb7KkCyQU92jmXkkWt4tjhakS3QJb+8m2Nhmjbblw
	 1oGra1wEwWFg+AU7BQ7+h3LXbEHHJK6tZ4Ar5o5PXkUQewGMor+d8O/NyjqYn6k96AMgS
	 76OP9o7dz5tYE3Ydwb/tc1BtQy/HbYEy/BpKIpJDMVqarHeECnWetdi02Pf1EJiFgkmgH
	 zykcgMaXjH2LijkdfsYKz1cWQDFTms3hTzn05gmCeTOq9jbPwS5OKOXUO/332X4KxVDqP
	 6SM2QaYoeZb0tDDllYfViljpnH2zhV6c+fa5ghQYurzG1c1QyyPZPjLeQscmfKxnkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
	b=2rp98NSgEJAxZw3uxSkPJL2CUwxms565p7+uhCaKH932gnmcst66Wfjo3h97vkUKzjlZ
	 QRa0cNPtpV15eEyjCgtCyoJ+2oqBb9JIfKAj9TMm9xTI15NMIzt2SMMKSOfMm83sDVZ4l
	 6GmwY9Xae2puzMPYc0uhM8jG4mj84vl/C1nG8OfWxhtOBD6InuUZYb7e88Htq6yaxAIvo
	 +yV4k3uojafykFozcRauwVt3YfNRHNf0VoBn2fQlGlRwVt/9ZOVX1bKLjvXBKw5iueJul
	 jjSAwK+zM1vfCRDfn3/zsvGr+frDgkVWMpMR9PO+tVmnm1oJ1Vs82R0qXOV8tf3ilIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3wW4tzM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDBA606A683
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDBA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3wW4tzM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso7473565e9.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381503; x=1796986303; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
        b=b3wW4tzMm2CTAyNhO8oEdRs4FOYjRAa2Jd/bma6KmV/zWpj21nlJmnUpMSy4qijVK/
         XFwtmUGgjz1fKwNkQph6Bi/zeaoV1oDYauZOcxfAxQy6NdpioWOyQG0ElxGzRPVJibi5
         /7DsdsifTqReQogU8S/RkYJz0dsIacRvUUnFkizJOZWYhF6Rb6l9237wYA8s6T4wXr83
         /+3SoKL5iGDBlzkfNsk29YBkC+RU8szJW4Usz5OZZLAEMbGCwmqGQUED8H/Zq19JqfTc
         xjv278NIF6nIYKMoWcvs6dZe5+CNriVlPJk6RsRlVKDdugNXNxN4s71jwsTQTZjltfjK
         Rw1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381503; x=1796986303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
        b=bATyLbKyVyHKColY17Mal7UGyh2HzSKb09kF4ieZTVkOKPUquJ77MuYmXQaSAL5OVI
         vh9gB9KW+NJ6eQNbZ+s8rvRB+46HBn58m9ARYldSQOVl2dVZ0iIEo6VTmxIpL0xCmJnB
         FqajKKlkGNFC5DRbSywqLASOq/LKtlK1vxi/9cb8P+T3FHKKrfpiR1J+5YgpJxLrPJ12
         5Lk4iRcrDBHJvBFH2ydMT5aIPguF0WYwYYpvt2LgJBbVPm2N9TsqXnpsPigVX502BGiI
         +Gfai/8LHPFqIuIgawxdLWUuGfqsPGWm+djgpEC0sipKOxSdVlbT6K+MI4fbhLnUvWWK
         VldQ==
X-Forwarded-Encrypted: i=1; AL+hErGZMo4XTUZ7cLneRBGQRLSczD+7DXFWTmmcnOkmUb+Ouf2ixgLxLPxCOh/KprOTo1JoHhAp32bJ0Jj3lA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+vQQmpaTpH7Pxvs7/cTAf0ckM6vu0nC6/wP33QmuLSBKD+0Xn8
	1/cvWgsAgwPULg8BxVS1320eAUq6Ht54uQS7kbgMNG9mLfyJRpS9dWcS
X-Gm-Gg: AZFdTZdXIJzhPB5dB0Ath6/IlATIOZQ6ikEX6GUQI1q3gX2kovsMA92IPRk8RSyGWp6
	tVGyiyj5zR1HBWO0lJ2RW8k0lrBfCqOey6y+JVwRV0Sy8Ipjyd3Zm4jMCDucRPQBNLkPiLjcli8
	3wo5JKxBe5IBDp4ezeIp4Byrxz9bT0IBAqvLeh4O+526W5EXt1yVV43BUd5v5PHqGLCvuzFhvvB
	4fDCGkIqUsqAFSBf8wnVCcALqjZhsOENUKAHADNb6g3fHe4ZI96aaa623GOoHQYPeGxsdKpLRLH
	a6Bk9n7D5zmZMynIO1V095ERVEj3AipGuk+E9x5WvvO1sJS13KLfOFY5o+8lVYEAdMApFOmR3kT
	9iRb2KZXVnWnC2nLFm7uHEzf8Sio9h0NRYl7J5kicp2pXgJF8lD2kn+fzZXZHsm1EmqYHQIbylO
	szyyE2fHkrMBIQs7MsYretJzm5Syt3DpWJeOoO3NrYdK9B2zJ6jUNM9WbAQjqP1ilxDm51yj/Uy
	NkzA3MlJyjjPRMjQkgN4TGSV/MdcgSmuyUE9Og7zMbpWCBpMNfgktDDGlphojwgNXsuhZ/ZeSao
	dJyMYwnoW/YUAQcrk5aISZ5K0zYFa44u3Iv50fqVhCXwPV7hk/W+uBkSQzSN/XLDdQ2lP6mAog1
	s7so4vJ9au5w=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr31463265e9.8.1796381502900;
        Fri, 04 Dec 2026 02:51:42 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4902321f8f.44.2026.12.04.02.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:42 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 3/3] media: sun6i-csi: bridge: Remove duplicate mbus format entries
Date: Fri,  4 Dec 2026 14:21:14 +0330
Message-Id: <20261204105114.23758-4-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105114.23758-1-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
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

The driver reports MEDIA_BUS_FMT_UYVY8_2X8 and
MEDIA_BUS_FMT_UYVY8_1X16 twice when enumerating supported media bus
codes.

Remove the duplicated entries from sun6i_csi_bridge_formats[].

Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
Reviewed-by: Paul Kocialkowski <paulk@sys-base.io>
---
 .../platform/sunxi/sun6i-csi/sun6i_csi_bridge.c      | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
index f9ee94fc1293..0331b55f489a 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
@@ -93,12 +93,6 @@ static const struct sun6i_csi_bridge_format sun6i_csi_bridge_formats[] = {
 		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_YVYU,
 		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_YUYV,
 	},
-	{
-		.mbus_code		= MEDIA_BUS_FMT_UYVY8_2X8,
-		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_UYVY,
-		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_VYUY,
-	},
 	{
 		.mbus_code		= MEDIA_BUS_FMT_VYUY8_2X8,
 		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
@@ -123,12 +117,6 @@ static const struct sun6i_csi_bridge_format sun6i_csi_bridge_formats[] = {
 		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_YVYU,
 		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_YUYV,
 	},
-	{
-		.mbus_code		= MEDIA_BUS_FMT_UYVY8_1X16,
-		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_UYVY,
-		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_VYUY,
-	},
 	{
 		.mbus_code		= MEDIA_BUS_FMT_VYUY8_1X16,
 		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-- 
2.34.1


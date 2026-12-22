Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943192;
	b=tx98wrJMK62d7WqRCiB5iA7kAjsPahZo/Ydk4K2/IZFFgHBGhX92OpB5aRj3OP8iGI7M
	 aaXonQrG5ojtWtwaQWPlDKu6D0i1nooXQC1g+dIRkdOqtWMvYFndGenWLfu/v0iRTNvWw
	 2SLPC5q0PT29fT+AANbiDBhINY+jV1pBgp+1adUlSnE9tgSqLluZJ50lpf3CdwMPVmzLJ
	 V8roP7t5GmavDXfRSZROJRwGan81UdpGnC8W+Gugw8VxqYuej2nTGrIZVOGluRVOmXamn
	 IrX8afExP5EvGB/Vbl16TxelqhbvXRFUK8DbN95U7aZ9lD9O4yjuSn2NYY9L8ESP1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
	b=rYn2bqBaur/P8Gbo2tEeCBd0kMqn/UcrLPC1cwt4JUoDyv9tzteYlrmm+GWmj4+K4Hi4
	 ILYvBrWk6q4R4Y3cSeJfhFVk9cShUZ5h5F8Y25dLhSMDoOt12eGVBiGE4+QCEkdGTRkdc
	 4XV3aqzSLEREIXike1ZzpdbESDt3oIcOu/Za5QRJdt0weTbFJyiXEBBsCTPMeRuh4IhoU
	 z9kQLMMMMkyJzJLkJoOggCmsCsGoIqXGPq71q9vRCfH/oQFAIXJq+cGiTfZdHZnKZUANI
	 LjzcY4bw00HZ4CjJe6taGSQlcGEuvkXfbCv7C5+2+GViafYsVj/4HbbpUlUS1SUyiGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ld81MyEq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300EC606A334
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 12:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300EC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ld81MyEq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso558778f8f.3
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 04:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943190; x=1798547990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=Ld81MyEq7gbCFRGIMulEVOTbibBxHZFdq86JBVauvM1dq/oD/7P1BR70zE0R/b4U4w
         v5shRSIdkM3mPsKnWzJIBAZ20SxohwUAs0enJo/klamuUzCPDhHE60sDlui7vZmyi3Eu
         DANQREnS/LrXNcPPIWBfL3VgW4ntZhSTs0GDoXoCRGPUyxsVb9d1N/zPXJHbz0ogyENG
         86AYxKU51Pd9Uyoz1JZfFlkw1VdPnx5epYl06X0aTMGBOWUoGOV0DKW7NOBE0+JL1Auk
         xfdQ7Tz25BPH6skEUKRw1h8nAnLjuA27aXnBstUlxaMaLzK7jhFF92MXctlNY+xsG5Ir
         qpRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943190; x=1798547990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=XaQPptD3svjoL3oQ98T8kbIHXKxEubMzkY7LsmAUpxv2k0mB2uS1SW3anMTu4367S2
         7xxDJR/bFYYET3+DBH45ZjIYIo7Mjgwmh89d3D8HcXvRGBodBBZT40MJgD42z2hRDv8o
         awATJGEnHbbatA9xSrdTEF37YmkOHJpHQShE/f9HjSkgDimruJEHguXAVF9kX0h3kHGR
         +uWGoYiaeY3zFqcN+A6TAJjNI2Pg+fBvYjJvTplR1ZJnHmUsmX7UuMks66iP6ctlAuwC
         LBcw2rwXtGQJKNBTrJHN/GlsqFgxMGXSA19yE06ezT8Umq5PI6DFk5emH4VssY26gXZG
         eR8g==
X-Forwarded-Encrypted: i=1; AL+hErGKfYMzpnjI7yK8sVbswFD0Rz8ev40YoC4xnfs1CalF7yH1nQcaHKhOE7ZtNZ/7Qc5ZGltT12llHR4MFw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUrKgagmKdZVguZi+1tWqR3SblS7Xb56VjV4clgcIXpzz1SGpG
	L+VL2dSezrfUulzgVDNZNGhFCYmSaV5c/JsDmotn+P/cMsUOWwb1MOw9
X-Gm-Gg: AZFdTZdQmjU9/OZ3Bsl3JVXyCzHcSk+x6FjobMCSoNfJ2IUKyMwkL5/FF4mcRkXLT5+
	vph+bZmchgOtBf6m7/2zG2j3VjxkVrEgnyQkrs/1xZR66xyeWwcq2YL5jPtJJ/88c8WdZz8V1vt
	GnUSNv/a8mS33hmoypTp47I4hDmhwfE7i688zpZ6J8ntQZ/6rOn6sHAOGpy3FZwOjEvRjylHaKu
	kUu70+9he1yZ3+AbxoCAtZllcMHwF0LPQC6/qNMwP+XGLGv9ZhAwkQmPTFcOoHX+T2GPNifestc
	0PHRhsAhe9TGHxYYBCU0c1DzEQdqPm+/13faoc8+J5dUcIrx1TaRYi11ep5Lesjfc1CP1xxx40P
	nEU0VG5tRn+JR4NUMcEwcGmaVrHOUfnJfQa7yEfyWQEaz51kSQdYVpA3P+bsFiStnORZJ69yRLJ
	wCD604RdliJTq/iwzUrs/rLGtRyMfQTBR7hcZUwsoGJF/aYWBosel0T+AknQim0Ldqg9a41+Xt1
	TP5P6gV2ADBYt+uf4FCyu0ztd2KwqfA7oRuIwdIDHWQfOp2aD5b65j21TENbZGTKdVJHSjtPlhP
	CQRu/I4Nt5CzOPVTeU48pwYu268PB4pewnjrBo3A1S1rTT5zPw3ODXwyv5N0iz8kvQsfHVVFHxC
	wd8Gqt1puPkDZckXuEIx9LuYcV7ZGRMyupo20/yTPdbaFuEfLPAYm6sI=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr38752155e9.6.1797943190482;
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm296568765e9.7.2026.12.22.04.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:39:43 +0100
Message-ID: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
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

Align multi-line function call arguments with the opening parenthesis in
cedrus_device_run() to match the Linux kernel coding style. Some lines
exceed 100 columns due to long V4L2 control macro names.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 .../staging/media/sunxi/cedrus/cedrus_dec.c   | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
index 9f8b0555b..48bcae4e3 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
@@ -42,48 +42,48 @@ void cedrus_device_run(void *priv)
 	switch (ctx->src_fmt.pixelformat) {
 	case V4L2_PIX_FMT_MPEG2_SLICE:
 		run.mpeg2.sequence = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_SEQUENCE);
+							      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
 		run.mpeg2.picture = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_PICTURE);
+							     V4L2_CID_STATELESS_MPEG2_PICTURE);
 		run.mpeg2.quantisation = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_QUANTISATION);
+								  V4L2_CID_STATELESS_MPEG2_QUANTISATION);
 		break;
 
 	case V4L2_PIX_FMT_H264_SLICE:
 		run.h264.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_H264_DECODE_PARAMS);
 		run.h264.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PPS);
+							V4L2_CID_STATELESS_H264_PPS);
 		run.h264.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_H264_SCALING_MATRIX);
 		run.h264.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_H264_SLICE_PARAMS);
 		run.h264.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SPS);
+							V4L2_CID_STATELESS_H264_SPS);
 		run.h264.pred_weights = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
+								 V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
 		break;
 
 	case V4L2_PIX_FMT_HEVC_SLICE:
 		run.h265.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SPS);
+							V4L2_CID_STATELESS_HEVC_SPS);
 		run.h265.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_PPS);
+							V4L2_CID_STATELESS_HEVC_PPS);
 		run.h265.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
 		run.h265.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
 		run.h265.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
 		run.h265.entry_points = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+								 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		run.h265.entry_points_count = cedrus_get_num_of_controls(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+									 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		break;
 
 	case V4L2_PIX_FMT_VP8_FRAME:
 		run.vp8.frame_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_VP8_FRAME);
+								V4L2_CID_STATELESS_VP8_FRAME);
 		break;
 
 	default:
-- 
2.53.0


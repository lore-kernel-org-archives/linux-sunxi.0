Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381496;
	b=3VGnpl6VJ4Zi/jFu2c5+7V1192ndB4ChsC/DuDYlwTvtJUj3UdmkF4baJQc2w0g2JZHn
	 rUZ3iooQ3DM5ky2gk0d9mhjYwY2L+ekndP+JF3x3hU913VvZb+a7f2b8cSpehCiGNI6WO
	 xCOZTMG3Gt6vwpU+CMeyDt1rJTeJ9EHvZzyVy2LAJ+cDi1cAlabG6WZXeT3U4O4oZhvOS
	 Ef/9HsB2WNlMZl74hRQm8tCYWUAb2/YZOKeRLGebpLwMGIoJlyvrU7eCnwm2lIo9hg6pP
	 8ZSrG4YeVqYD8CqBXPabKS6ByTS33yZQoj89gcgGgnYuhIJNz+zA53HN56Ae1seNr7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
	b=Jd90ckYnudGFIlC5liTqGlAX5jX+IgGjTkuAsuL/wiJDtuMF4v/kKUWg7Od+PwD/fe35
	 CRiiY8fkv1Yrocq4/CCU34+vB1BqNg7IZGpK0x1EL+o+NSJ+2s5X6ZmioU1dAYQ6s58PD
	 DEEhR+/+d6tIhTH5yvU7aOqfX1Ha4C90YPvAbrBlr7QSwzRjtaA8urgCpxiP3yXxVqMQ5
	 p1l9urdPr6doOAZOofoHXnCN+mCp6bx1R+vm0qOfvqewz1wIKBdDchmmfKS7yK4GK2c63
	 GLy2S37TRvM8L4O10SS38m44UEEd81GkUNOURIHaJ15Hht4LFgYayP8aDJqYo1Yytfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FedygEhM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68AB606A681
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68AB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FedygEhM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so652764f8f.3
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381494; x=1796986294; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
        b=FedygEhMoZj9yox1w05aVKa99nuh/5PZ8M+g75EVCAaUZdzHC4KBM4KvE1885fzYnJ
         x7vROzRwND+iQ2PkQjZP2vxSCHjkUS70/sW4aBAvnmZHRgil06luW0Nu0G1P9CXhqhd6
         ngj2pMuEISHSwCkLYyejmzBzUX7IYjHMQmpz7MUw32GCgKI5nlrs/vxbcEdIjjd4dutr
         XZYEGKgexViOqimBIo87iLL38pkNG7hOrjkq3DCt31vtFaTfp2w6jD4Go7VR0bTgse6/
         33HWajNSMlYQVWuFVUEMWmgw01RMe6OzI/4PyhSlWZAE9MayXTUsOzIAxjQlpWN5OFFY
         fwxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381494; x=1796986294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
        b=VINrLNmJwKp01VJhEeJylYbgIRlQEWDRJoX0drMjtFa3K4p48PpjER1C4ZyZco9O5P
         9m5huRCiEUNouDc7q+3lsNbrOQa69vKGRcHaC4iqiFFtHIMkQtAtuzjYawLRaqOoGS4t
         4h7eKaRRN4LbUAn0nLWhbIl4/iBkoSXPsTmMg1JLkSivo2HxHi5p5YW0InTWb3NVoT+i
         7atqGssOebT2B3I5C4FFNXtLKSu5bixha49XwqP7f8/P/RaBdT4yoiLYTPj3Sb5ja75g
         uZ1eCqDkWvJ0uMHFvA6z21ar254ZFCpeq6/7Kq0vnyIn1MuxC+ve5tQT7JR/tujp/Om9
         x05w==
X-Forwarded-Encrypted: i=1; AL+hErFynhvat83A4JCj4KCcKsx8AZ55RdccaAdFGadAANy5UYUoOIqhbzsiCBgVTA7NWrB382gld9Hhlcd8Mg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/oOVKMkHX9ZeYQtam2n5THkdkJ9FE8okxXYQMgFZu/RBn12gAV
	rN+pb4CBEsjF7OmU9QRLECz0rOsFQ3s5AsxEtEiyk7ndXoPVBmv7e0kA
X-Gm-Gg: AZFdTZev9n/oI0c+DQLQo8zvwyJ0F8zJ2yx8HEE+MzdR4OTrtgHeEONw96RF8fxuUTz
	nzOczt8EOlYT6DJTbj/u9KfeLkeONCzHKa+uD43AG9UzxVzsALOYwCGMw+svV0iQTEPen2+CSFV
	JjO+v5LyE3lFfF3vnTDxZvMCp9+pWIUBU+qJh+dxWmHTBpOEPqdXmUGfUifGSlE5zdpxuyfrZwI
	qADQHD9XQV/bRgoaoEKF3rhUm/4eHnCSgd9SORc1L2RPJypH6oU9x/gZstPd7e4ncAqIZ1kBAkk
	q7LJc0EPJlBfqYtF858jPwXPyNbF5XpC/DRlOh++4v24kSNdFQjaZJPqsiq/Dv2QBDoEC9huPL8
	y2KCF+Vshwc9qvD9Fx9rjzNyN8OMUw7EIee53/0h31DHW8WJShF3xjabrAbY0iQkNmy+ER5/cI4
	GHULv/O4nDyQHt9+r54iu5VgHXLad9VbOZEnh6E5TEZNbHPygEIESNEi8WERS4sBCWXEx5eq+H0
	3hiNDikblw3dHGvF2FqZvXqbYk4x7XyI5IwkqD6H8qoCpwU8+xYwGQMwGuhdVsQFxFAf1ZNwr6H
	2MMhFeLJPYIsfGHswBa9s6ppxhNgO+Y9sDOqHL+qdlxJ/2pgy0B/h3ksGzH1OiD7ytAid2KkW2N
	NgC3EJC3+IYppzlqx9cYJo2Qq6Q3wr79G
X-Received: by 2002:a5d:6f13:0:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4d1ebe8a7bfmr2864880f8f.46.1796381494161;
        Fri, 04 Dec 2026 02:51:34 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm4886344f8f.37.2026.12.04.02.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:33 -0800 (PST)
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
Subject: [PATCH v1 RESEND 1/3] media: sun6i-csi: capture: Align size to 16 for NV12_16L16
Date: Fri,  4 Dec 2026 14:21:12 +0330
Message-Id: <20261204105114.23758-2-arash.golgol@gmail.com>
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

The NV12_16L16 format is made of 16x16 tiles, so both the width and
the height must be a multiple of 16. The format preparation always
aligned dimensions to 2 pixels, whatever the pixel format, which
allowed sizes covering partial tiles.

Select the alignment from the pixel format, and do so after the
pixel format fallback so that the final format is the one used.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
index d90abba21309..f55edfd0b174 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
@@ -41,6 +41,12 @@ void sun6i_csi_capture_format(struct sun6i_csi_device *csi_dev,
 		*field = csi_dev->capture.format.fmt.pix.field;
 }
 
+static unsigned int sun6i_csi_capture_format_align(u32 pixelformat)
+{
+	/* Returns log2 of the required alignment. */
+	return pixelformat == V4L2_PIX_FMT_NV12_16L16 ? 4 : 1;
+}
+
 /* Format */
 
 static const struct sun6i_csi_capture_format sun6i_csi_capture_formats[] = {
@@ -665,17 +671,19 @@ static void sun6i_csi_capture_format_prepare(struct v4l2_format *format)
 {
 	struct v4l2_pix_format *pix_format = &format->fmt.pix;
 	const struct v4l2_format_info *info;
-	unsigned int width, height;
-
-	v4l_bound_align_image(&pix_format->width, SUN6I_CSI_CAPTURE_WIDTH_MIN,
-			      SUN6I_CSI_CAPTURE_WIDTH_MAX, 1,
-			      &pix_format->height, SUN6I_CSI_CAPTURE_HEIGHT_MIN,
-			      SUN6I_CSI_CAPTURE_HEIGHT_MAX, 1, 0);
+	unsigned int width, height, align;
 
 	if (!sun6i_csi_capture_format_find(pix_format->pixelformat))
 		pix_format->pixelformat =
 			sun6i_csi_capture_formats[0].pixelformat;
 
+	align = sun6i_csi_capture_format_align(pix_format->pixelformat);
+
+	v4l_bound_align_image(&pix_format->width, SUN6I_CSI_CAPTURE_WIDTH_MIN,
+			      SUN6I_CSI_CAPTURE_WIDTH_MAX, align,
+			      &pix_format->height, SUN6I_CSI_CAPTURE_HEIGHT_MIN,
+			      SUN6I_CSI_CAPTURE_HEIGHT_MAX, align, 0);
+
 	width = pix_format->width;
 	height = pix_format->height;
 
-- 
2.34.1


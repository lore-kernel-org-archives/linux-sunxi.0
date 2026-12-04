Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381504;
	b=E8ykSwOGvLZNRctampmAZnK6aOcrMUjVgvXvH16J0Wps1Lyj4X9X5d8lJwFr27cB0sKD
	 wiQ37LfWrSzzA4qHn1tfUP/qd1e/rLek+y3UcYLJwkl9U3XZXXLuXR9ZQEKBGeM8+9tqz
	 fdKL70fxombgP53Hznw8A9mtgXHtXmZfRiG087rHL0mRTczCVEegxIAm65AVHj3UEIycg
	 Al7kfXgdg9lFnWPL3RmCN59NFYuZTQQkZD0NHc8yE+ptPn7lz9m84JyPZmhENpSCHQ9jh
	 eTXdibRl/iSwlweLzooF4gYufulpVr02fuRPEDUkqciAtbhlhrTcyS6FeuOwlDEEx9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
	b=vIQ2e22LuSx/hlpqiI0NX1v8G+7Iw2FxSD5TizOiEr0YJ7Y2pAA7im9do2UsmRJY6zAl
	 ZViK0Mo7rJItLtIO6oZvXtScOd5s6BGA+xyxhHBtODomPX20tShGzy14JeIn0nzOANnsc
	 CWOPUWKBst3TDChAAX7Xf+kgWJzxP91/hSW996pxfhdBmkx7P5RBjU/5uEj7xPrWp0YnA
	 UqUdl7x8tTILbcpnhWz+n3DUdLwOJUuU32dLiAVGQkbScqlW3HdrKGSQHbW61fvFbPtff
	 SlYPYF7ZWc+tG1lYvJPwbMzSHRHHttPvmrEH8uvhmWvHdjpMLvxYJ6cahRsPU6MCcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNUsg+VW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548D2606A33B
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548D2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNUsg+VW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso5972715e9.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381499; x=1796986299; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
        b=tNUsg+VWxHfaYVHRFEXPGgDlK8CDM8A3x+dCw6FQPLh4ruyhHbROvKI3NCus+d+XzF
         dcrsJbB3dZRwrdh13WGZ2mK3eYHhFJcfAXbo8wv7GeaFA6h5/TOdglchWiw73xdSa7ZL
         y9l3PTzyHLUY2bnEt2gkIk+4fOwLIeEXzjnXx2ykHlatQJGgUQIkmmlKhYsfWl7W842M
         uizK8lK7sSdjZkj0GKcusyP+4RFIz8YARjM4haFphZWNRXyiAp1QHbSc3tVF5llPq8ov
         iMfE0UFKkYARpX81KkFP/M6PlQFExiE3Zsezu05tDqFnJY50i8uEUyKqjmmyAcy5qqVQ
         sK/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381499; x=1796986299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
        b=nF+XMSXOzKSMaCQetxU6OU4A6kPh44vrr0nO2K30R+r1upGjCJo5PmXi6tHixU0ppe
         lDvjoMReAKc2HGw2Bs8YlKS6lWdidXxUY8tbb9hVc5xCw7RFJI2QbzxQegnZ0IXsCF3a
         i5oitjygijYrkQzjE5Sz7digFxCtK7bxyGIYfaYd9FzzNZAVltqijYqUC0s4EcGVgOup
         R7Xe6dbOucthFPUPxbGlO8w1guJZ3tQfOyXp6sZFJTaq2149SsFOHu7+epxjCL7whrWH
         lvs4NDRk5N+pBaI7PGR5w3vVYUBen2/MGNp7n63/mceoWXiM0afRANly/axa6Fl5gkBO
         elSg==
X-Forwarded-Encrypted: i=1; AL+hErEGSyEUfI5zPL28xbyMCC3aTVC3QsOaUGsGw8Mjp0yWqrCB0NwU/+2UMnPVKZCQ44FxMwSFJk0PCRkoxQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+b0K/Ti0ifWEu93M7p4tym6ixaPtH9NcXAC8OkOGiQl0TFO9Mo
	Nd7V5SBBkqF9rTjLY2eeKLQbdPtHT9CeM0wqmIxcib2otNibh0jvpCEa
X-Gm-Gg: AZFdTZewCgUvhWeWzAEmq3sEH9m8uBmlY9PkBIe1KhUuRmwTe5BUxYBqyH2UJM9YNfs
	9/ByA55rZU389vzUUG0r5mrk+WBy+YOe5otoLfuVNT6chV1j3alaqx4UCChuEV1xp+7BNxvichF
	SG1wKqFKFDdC7DLEl1OAL2qV+V9fWTM5M57mjT25hfSSThbdTAhKHNi1iiXZ3A76B3NrTUpuLRY
	sFC8BVAgOiRC2PEpYQMPsre1LE6pjEfViFA2mjZvpVpWLw9Of+uC3K8D8S+Sua3u3m44IGoV+DE
	9NjXfC/GOqJFNtrD9vudhVNzdW4sEchKWkRz2PwjHRZJONxh2nT5dXOrj5aLg987pzB5X9k0UDk
	RWkSxGhd58ZsUMUIrbskTdMkTyH2bgAy5EybJOEWKew6B4H92/rrtf1SnbRkFIXZlp0iXpXXeWF
	jGgj9axCsmBIsHPMAbuYV8NJ3MqyE8z5+hVwG0QUln6FCrKe6yXtn9Rl+R9XHlPk+iQj8r53nzC
	opi2gl9tIXS6oCD4eugcot6bH35uTZ5PgSoFd0oQHYPhJ7lBcPp/wWoINbBmIK+9cMrkrxpsp9x
	z1VszqNfSPAwCRXq2pfKLvprzy8IkYp0RMu72pUSjr/srK+ePvTTPSluqKRj7KQ9qGvluGqmk0w
	69PdKzaEoZiWU1rsITqhYUn90oIO28hiR
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bbeb8bc0cfmr30118055e9.8.1796381498808;
        Fri, 04 Dec 2026 02:51:38 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm47632935e9.2.2026.12.04.02.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:38 -0800 (PST)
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
Subject: [PATCH v1 RESEND 2/3] media: sun6i-csi: capture: Add enum_framesizes support
Date: Fri,  4 Dec 2026 14:21:13 +0330
Message-Id: <20261204105114.23758-3-arash.golgol@gmail.com>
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

Implement VIDIOC_ENUM_FRAMESIZES as a stepwise range from the minimum
and maximum sizes supported by the hardware. The step follows the
alignment enforced by try_fmt: 16 for NV12_16L16 and 2 otherwise.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
index f55edfd0b174..3adb10b62857 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
@@ -746,6 +746,30 @@ static int sun6i_csi_capture_enum_fmt(struct file *file, void *priv,
 	return 0;
 }
 
+static int sun6i_csi_capture_enum_framesizes(struct file *file, void *priv,
+					     struct v4l2_frmsizeenum *fsize)
+{
+	unsigned int step;
+
+	if (fsize->index != 0)
+		return -EINVAL;
+
+	if (!sun6i_csi_capture_format_find(fsize->pixel_format))
+		return -EINVAL;
+
+	step = 1U << sun6i_csi_capture_format_align(fsize->pixel_format);
+
+	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	fsize->stepwise.min_width  = SUN6I_CSI_CAPTURE_WIDTH_MIN;
+	fsize->stepwise.max_width  = SUN6I_CSI_CAPTURE_WIDTH_MAX;
+	fsize->stepwise.step_width = step;
+	fsize->stepwise.min_height = SUN6I_CSI_CAPTURE_HEIGHT_MIN;
+	fsize->stepwise.max_height = SUN6I_CSI_CAPTURE_HEIGHT_MAX;
+	fsize->stepwise.step_height = step;
+
+	return 0;
+}
+
 static int sun6i_csi_capture_g_fmt(struct file *file, void *priv,
 				   struct v4l2_format *format)
 {
@@ -813,6 +837,7 @@ static const struct v4l2_ioctl_ops sun6i_csi_capture_ioctl_ops = {
 	.vidioc_querycap		= sun6i_csi_capture_querycap,
 
 	.vidioc_enum_fmt_vid_cap	= sun6i_csi_capture_enum_fmt,
+	.vidioc_enum_framesizes		= sun6i_csi_capture_enum_framesizes,
 	.vidioc_g_fmt_vid_cap		= sun6i_csi_capture_g_fmt,
 	.vidioc_s_fmt_vid_cap		= sun6i_csi_capture_s_fmt,
 	.vidioc_try_fmt_vid_cap		= sun6i_csi_capture_try_fmt,
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909031;
	b=HNO4gZxU7FZKyqYfu2zbD8ADRYLxST9e4qBWnhQOzcbVOWuInucoclV2wZQlF/Rfy0mU
	 929btiS4+COv5884QQIVRplL7cgeh7lQJpRe3G2LYFPUZLB99gxwCVsORW0m177l0HRGR
	 LmtMF4je82+CZ4OZr35Io0kQ5M/nyzEru1mMccbCzCWR7zNNW8HYb3LLMgV8+7czekc9n
	 Vd2WzRXw9ApDfSoa7rxKtFZnpgr/qohKEZSmfVTvVZaV8gBH0EXv74xdJmy0KM5+cki2z
	 yuTqPm0CwSY9IpwzkyPnG1YSCRQvp6oPfUVtpcrFyv5SsAYjEzI9wml0cEOCggl1JNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909031;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=2XiawxssXXv44CNWTaqQT2qKQdjrgp5aUYtmWBVrWtk=;
	b=0onOqPbbGHd8ydaG73S+TWyILJ8ol9jFq/gD1SnaJUIF2fXBA4REhp7cWXhOHSQrtvT1
	 uQq0S5iV654v0wpdZGYBEJbUb26vQ/XOKH3XTu2I460lkhAbsJqxyOlrAXt8KGEvK+3Ul
	 EgKc5GXXK6V6ht8ZQvhctV5wvCJb+Q5x6aZjjRArE98t1vPZ5163wxPLWs2fIDhL72Qjn
	 9qQg91VdSoAxBrN8CRDs2yHKTg1CLKEocdIB7lMkgp1aPxkFZKMA65XvNK4nSBV39q/hT
	 YEGJDOeieNBFodC87b1exwg+JIgRAnFAlgkk1WIa5sWBGBQQ82hjqsMY0UP3FadQrhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kkHNQtp5;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC468606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 13:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC468606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kkHNQtp5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2X
	iawxssXXv44CNWTaqQT2qKQdjrgp5aUYtmWBVrWtk=; b=kkHNQtp5aE/QSLVKrl
	qSbAjKNrgYPeqvD1tdXwX4eI69fGE88j1YIoEQ6ZUD8iQn3w0//pZtoQ3Zp1dpGw
	4JNmP8wGLAFhL404PJwCFgFHvVgEi5+u4yLH6qkucSCh8v+ty3SNYS6Utl8AhOY/
	aAATOke+O3I0+u8x8CCuUvaWs=
Received: from SYPC (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3X7SwpxprKiQALA--.6948S4;
	Thu, 10 Dec 2026 21:22:58 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	Samuel Holland <samuel@sholland.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND v2 2/2] drm/sun4i: backend: report coverage blending for alpha-capable planes
Date: Thu, 10 Dec 2026 21:22:16 +0800
Message-ID: <20261210132216.1032735-3-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210132216.1032735-1-hsyysy@163.com>
References: <20261210132216.1032735-1-hsyysy@163.com>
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
X-CM-TRANSID:QCgvCgD3X7SwpxprKiQALA--.6948S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4DWFyrGF1xuFWrKr1Utrb_yoW8GrykpF
	4kGayUK3W8Crs0qayxAa4UZr13Wa1rGFyIgF9xX3s3Xwn0qFnxC3s8G3Wa9FyUJrs7Cr4U
	tw15WFZF9FnrC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j4_M3UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hJ3q2sap7JszQAA3l

The DE1 backend planes expose ARGB8888, ARGB4444 and ARGB1555, but the
driver does not create a blend mode property for them, so the new
validate_blend_mode_for_alpha_formats() also warns on A10, A20, A31 and
A33:

  sun4i-drm display-engine: [drm] [PLANE:31:plane-0] pixel format with
  alpha exposed but blend mode not setup. Please fix.

The backend blends a layer onto the pipe below with the layer's own alpha
channel and has no premultiply control, which is the DRM "coverage"
equation.  Advertise DRM_MODE_BLEND_COVERAGE for these planes as well.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/gpu/drm/sun4i/sun4i_layer.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/sun4i_layer.c
index d65587d..0e6e0d1 100644
--- a/drivers/gpu/drm/sun4i/sun4i_layer.c
+++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
@@ -228,6 +228,13 @@ static struct sun4i_layer *sun4i_layer_init_one(struct drm_device *drm,
 	drm_plane_create_zpos_property(&layer->plane, layer->id,
 				       0, SUN4I_BACKEND_NUM_LAYERS - 1);
 
+	ret = drm_plane_create_blend_mode_property(&layer->plane,
+						   BIT(DRM_MODE_BLEND_COVERAGE));
+	if (ret) {
+		dev_err(drm->dev, "Couldn't add blend mode property\n");
+		return ERR_PTR(ret);
+	}
+
 	return layer;
 }
 
-- 
2.56.1


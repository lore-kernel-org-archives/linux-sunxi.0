Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308733;
	b=RTus8/qPGWbG7SVLukiG/IjFOP63SEkLDYgcEZvp+4OOKVTt2i3TxYRY63ervrgN7JWi
	 r2ONAYmRdqfDdeYpZSQ6kvW8+3tjWIKiuz/LE8v5hZxbc+FuOVzkzNJ/ynXcmYfC+Z+Zw
	 dWRpfTccaOGT/74uSo040lg7dhnWoaQQjHbTuxS9SXMSjFa9WfEIMzNBhVYDhCY2e4uht
	 BisSJnVtFGq3QQaSiCTE+3ZrS0zBaVgKXGjMuVgBrjovz1rmBW/5YTWv6uN7Eq3i8fTps
	 i/kGiitQ4l70u1nTgRKxjIOZZ9LRZl9MUnTMYsDj3CddzoCPNOUOnQzq8JK7nQOswsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308733;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=gvcIxM+AhvYczmBwZT2+FZMld/P+64Jm32Rh3BgoNWE=;
	b=Cr/2NSL52FmAddPzy3uqVsAevl/Ld24rEWi1T1eJ9wyp9iCr5dVxOnApXPyA9M/Cu+Qs
	 DHlOOJ0KLKePf0PoEqv7QvvEkx/uYLthaS2efJfwGr/zwev0/E+rO59DSIrpQxrzowzfh
	 2TJayb3rYjEOzUiA3PMXupdb8Y3aBgvHTLRBc/QuTwAYwtmwHHGzW218I9iDcBAx6vRpO
	 /4diAjFYBuHs7HNWvwBbTVZKHPWoufIGYGF+Fcrm1iXr0bbYzsi0TOmNofZgjgfHQieyi
	 mK6ecx+hHxVQr8g/+5QZUZXaksNY9LFYnkvZetsnhKt40CMTkXX0ycoDgPiqaZ9BYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1F3606A330
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 14:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xZ6MP-000000003HD-2rzy;
	Thu, 03 Dec 2026 14:38:45 +0000
Date: Thu, 3 Dec 2026 14:38:42 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Samuel Holland <samuel@sholland.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: [PATCH] drm/sun4i: mixer: Disable layers of detached planes
Message-ID: <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Since commit fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to
atomic_update"), only the atomic_update() of a plane disables its layer.

The driver commits with drm_atomic_helper_commit_tail_rpm(), which skips
the planes of an inactive CRTC, so a plane detached while its CRTC is
off keeps its layer enabled. When the CRTC is enabled again, that layer
scans out the last framebuffer of the plane, which userspace has freed
by then; on H616 this shows as a flood of IOMMU page faults and a
corrupted picture. Disable the layer of every plane which
sun8i_mixer_commit() finds disabled.

Fixes: fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to atomic_update")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Disclosure: Issue found by LLM after being observed on real hardware;
LLM has also proposed the fix.

 drivers/gpu/drm/sun4i/sun8i_mixer.c    | 13 ++++++++++++-
 drivers/gpu/drm/sun4i/sun8i_ui_layer.c |  2 +-
 drivers/gpu/drm/sun4i/sun8i_ui_layer.h |  1 +
 drivers/gpu/drm/sun4i/sun8i_vi_layer.c |  2 +-
 drivers/gpu/drm/sun4i/sun8i_vi_layer.h |  1 +
 5 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun8i_mixer.c b/drivers/gpu/drm/sun4i/sun8i_mixer.c
index dbde80b320808..9e8b43a0c622e 100644
--- a/drivers/gpu/drm/sun4i/sun8i_mixer.c
+++ b/drivers/gpu/drm/sun4i/sun8i_mixer.c
@@ -251,6 +251,14 @@ int sun8i_mixer_drm_format_to_hw(u32 format, u32 *hw_format)
 	return -EINVAL;
 }
 
+static void sun8i_layer_disable(struct sun8i_layer *layer)
+{
+	if (layer->type == SUN8I_LAYER_TYPE_VI)
+		sun8i_vi_layer_disable(layer);
+	else
+		sun8i_ui_layer_disable(layer);
+}
+
 static void sun8i_mixer_commit(struct sunxi_engine *engine,
 			       struct drm_crtc *crtc,
 			       struct drm_atomic_commit *state)
@@ -287,8 +295,11 @@ static void sun8i_mixer_commit(struct sunxi_engine *engine,
 				 plane->base.id, layer->index, layer->overlay,
 				 enable, zpos, x, y, w, h);
 
-		if (!enable)
+		/* a plane detached while the CRTC was off missed atomic_update() */
+		if (!enable) {
+			sun8i_layer_disable(layer);
 			continue;
+		}
 
 		/* Route layer to pipe based on zpos */
 		route |= layer->index << SUN8I_MIXER_BLEND_ROUTE_PIPE_SHIFT(zpos);
diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
index cf66f676824e6..97c2cb0ae548e 100644
--- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
+++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
@@ -26,7 +26,7 @@
 #include "sun8i_ui_scaler.h"
 #include "sun8i_vi_scaler.h"
 
-static void sun8i_ui_layer_disable(struct sun8i_layer *layer)
+void sun8i_ui_layer_disable(struct sun8i_layer *layer)
 {
 	u32 ch_base = sun8i_channel_base(layer);
 
diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
index 1581ffc6d4e5c..3ff972ef5225b 100644
--- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
+++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
@@ -55,4 +55,5 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct drm_device *drm,
 					    int index, int phy_index,
 					    int plane_cnt,
 					    const struct sun8i_layer_cfg *cfg);
+void sun8i_ui_layer_disable(struct sun8i_layer *layer);
 #endif /* _SUN8I_UI_LAYER_H_ */
diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
index 6b19fafd50ad3..28c5b1c2b80af 100644
--- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
+++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
@@ -20,7 +20,7 @@
 #include "sun8i_vi_layer.h"
 #include "sun8i_vi_scaler.h"
 
-static void sun8i_vi_layer_disable(struct sun8i_layer *layer)
+void sun8i_vi_layer_disable(struct sun8i_layer *layer)
 {
 	u32 ch_base = sun8i_channel_base(layer);
 
diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
index 29cc5573691f9..53bb0c58cc879 100644
--- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
+++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
@@ -60,4 +60,5 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct drm_device *drm,
 					    int index, int phy_index,
 					    int plane_cnt,
 					    const struct sun8i_layer_cfg *cfg);
+void sun8i_vi_layer_disable(struct sun8i_layer *layer);
 #endif /* _SUN8I_VI_LAYER_H_ */

base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
-- 
2.56.1

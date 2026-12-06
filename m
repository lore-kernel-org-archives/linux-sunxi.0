Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535053;
	b=u2G3hLPdDTqOoDZF/kxAHO5Awnwbi++2pARAlSAVtl9WZs20XYNlNcDuXsJyD/6v/Ihi
	 wzQt5CjMByX8qqM1KOxwPvTYDAi0bf7JGuRl2bDgvS+omrVV2HKCCo0TTDxNlqEw2cZ4Z
	 A8xQwToGWihJnLyQPhnvNuHUo37koAU7NzGHiSBifvxtF0YONn63Y3beeOZf/oxAuHUYt
	 D3FE0YWiTDItcuZWN5s3Pkgv/4Bf/Vht8CDUUqzBjgVVlOCDKO+HUZFKXmLTs5+/4Uc8q
	 ogJTLToJisRV1sbDEQkGHsWfnd8QUz7iez8WSm+y0fV86gaXdNrRL6uwM+6uhJ73Rpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535053;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=npEuSUMSrjzh89PJ1whczHZIDV3XXTzt5/fAdFM7Pt4=;
	b=cu2yCLYwqw35o8Bpv0qlK+sHuF2Pn3+PbsdVs0ZWOF8BS6fk/Q+CNyeNt6Zrsk5AQLs2
	 bH0C4oxcN1p3V8iTY1jXqIypzoKurg7i/c/nCN1Pfd3j6xGyHJFsFe5F2GQfFuYO0Ix33
	 31En5hNbAR+rRKAxW115nAaCfpPYp79LiTtFrIsZ8E4AneMA8caReN6jx4xYLAllDx3aL
	 pOgXG8vEr24MPJpCgqMhnosI/Xr2EfIfVNbpzdGpfeiFGdHX+RDqSkNS7qA98VQihMa9R
	 jyo9jbfjTtjthbAGy9svT3Qes8FohSRc1DucHisMYoP/oXCEqDFWD3Qu0MstuOmaUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="QOTjVMQ/";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A85E606A31F
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 05:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A85E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QOTjVMQ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=np
	EuSUMSrjzh89PJ1whczHZIDV3XXTzt5/fAdFM7Pt4=; b=QOTjVMQ/uGz7VD7qXk
	OGwfjG1dqaP17ggWo9rfrCK1yRIasmg3sUOuZGWbYtoEZF8bAGsFi5HLMK+MABoY
	NeLuQ0TAEwMfmW+hDYK6/YwnqqKp8IQAytJL/t+NW2EfIhr3qreYoHr+V43BGE/h
	cQKdzjzjgBJ+woluX9h3Y3IHg=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nx7w8hRritHTMg--.61012S2;
	Sun, 06 Dec 2026 13:30:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v3] drm/sun4i: reject zero-sized layer
Date: Sun,  6 Dec 2026 13:30:23 +0800
Message-ID: <20261206053023.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205023430.19-1-shxzhaosr@163.com>
References: <20261205023430.19-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3nx7w8hRritHTMg--.61012S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1UKw48CrW5Ww4xJrW3GFg_yoW8Ar4kpr
	Z3CFyF9F1kJF1Ygrs7Aa4jqrn8Ga18Wrn7G34DAFs3Jrn8tFyFgryUKa43Kry5GrZ3Jw47
	tw1UCr98KasIkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi7GYPUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hHYF2sU8vFo8gAA3W

sun4i_frontend_update_coord(), reached through the frontend path, computes
the scaler factors as

	(luma_width << 16) / state->crtc_w
	(luma_height << 16) / state->crtc_h

state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
DRM core only bounds them from above, and nothing in the sun4i backend
rejects zero, so a commit with a zero destination size divides by zero.

Reject zero-sized layers in sun4i_backend_plane_is_supported().

Fixes: 96180dde23b7 ("drm/sun4i: backend: Add a custom atomic_check for the frontend")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Point the Fixes tag at 96180dde23b7, which wired the frontend into the
   atomic check path and made sun4i_frontend_update_coord() reachable from
   an atomic commit, instead of dd0421f47505, which only added the
   frontend driver.  Suggested by Sashiko.

 drivers/gpu/drm/sun4i/sun4i_backend.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/sun4i/sun4i_backend.c b/drivers/gpu/drm/sun4i/sun4i_backend.c
index f01ab79..0b6505d 100644
--- a/drivers/gpu/drm/sun4i/sun4i_backend.c
+++ b/drivers/gpu/drm/sun4i/sun4i_backend.c
@@ -442,6 +442,13 @@ static bool sun4i_backend_plane_uses_frontend(struct drm_plane_state *state)
 static bool sun4i_backend_plane_is_supported(struct drm_plane_state *state,
 					     bool *uses_frontend)
 {
+	/*
+	 * sun4i_frontend_update_coord() divides by crtc_w/crtc_h, and the DRM
+	 * core does not reject a zero destination size.
+	 */
+	if (!state->crtc_w || !state->crtc_h)
+		return false;
+
 	if (sun4i_backend_plane_uses_frontend(state)) {
 		*uses_frontend = true;
 		return true;
-- 
2.53.0


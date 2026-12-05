Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437077;
	b=5rvaokYsChLzakugGB4ijkxQ2NceZeTIgQDgvpjjFfHIyvOMio/zGTXJhfJ1W9r0FK03
	 GJKnVxfWV7tsyO1l/E7U7x2Z3s1kF58tKUEJwpWe961ZJXWHTbBtmLqemYlSGv3UWaV24
	 FqvGk4etnaMIRR3LwkIma7Bdk99DC2eajDX8HvQjdEi+DsaGxcn6LDs+Lry+ygvxxHund
	 qFqA7MhPpYJIVhVxGRC/wsdff0C5vZP3qQpNtBIFUPX8eKuhoaRxeJ58UIRQyqX2Nnvj1
	 rpGc2x9ANwQ4ACS2UpnZZcEu+sXIz7qPbMSNlSVmaDZFdfxZHlqZ4bDtBmQf9wcFuHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1LLFg+P4HcTmjtd2Kh3wXR0nQ5lvcATR6L3ZUcuPsJs=;
	b=A/bPKv+Hmp3+Aw/VKsgDZJumn8WIgBXQKWB/R9xzETTSLKYSq9S2zjx6QDt3Z6PXPLpt
	 WyN77W73/t8HI+nBCto3Xequnf4Pg2roxvxX+3z9OG1QcgHvb3VZn6juuhthhuXtfyKXB
	 IpjaTsO9tjstk7k0yeZ8xb5TUikiTiWiTaUJ4FWGsx0/FgjY94JjeR8wCz1hZlPSrd0aS
	 AYozHwe53ZzR0lS8Ic6qfIwjAIhteDhhwNmGCK/E4UDAvMcgI53osoNhPqSk8X7ga/BIa
	 eATgxrZ4Ln2QcsdDDvDRP2o5MORwwG57RK7pr0U+Vwf45OyLFjMVKhEPwZ8QpZGgcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XI0GlVAH;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BA4606A32F
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 02:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XI0GlVAH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1L
	LFg+P4HcTmjtd2Kh3wXR0nQ5lvcATR6L3ZUcuPsJs=; b=XI0GlVAHMA+w8TrjkP
	JkLIuN0Fus5GAFrGtmXpb5miCV5mwXZ+fyQNjoR31U0wca2W+7T37bPaVF5c1BDI
	S0zqQQI8JZOtC3hGmtES5NYjEoG1dj/wM2Aczj08scTULgIkJhCE6xArIlcFlkDL
	ArUzrBYI7YB7v+uzYCWmVBgQA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X0ZFdBNrpSQsNQ--.37237S2;
	Sat, 05 Dec 2026 10:17:42 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/sun4i: reject zero-sized layer
Date: Sat,  5 Dec 2026 10:17:41 +0800
Message-ID: <20261205021741.44-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3X0ZFdBNrpSQsNQ--.37237S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1UKw48CrW5Ww47tFy7ZFb_yoW8Gw1kpr
	Z3CFyFkry8JF1Ygrs7Aa4jqrn8Wa18Wrn7Ka4DAan3J3Z8tFyS9ryUKa43KrW5GrWfJw48
	tw1UCrZ0qas8CaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piEoGDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gbNDGsTdEa7tAAA3s

sun4i_frontend_update_coord(), reached through the frontend path, computes
the scaler factors as

	(luma_width << 16) / state->crtc_w
	(luma_height << 16) / state->crtc_h

state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
DRM core only bounds them from above, and nothing in the sun4i backend
rejects zero, so a commit with a zero destination size divides by zero.

Reject zero-sized layers in sun4i_backend_plane_is_supported().

Fixes: 9026e0d122ac ("drm: Add Allwinner A10 Display Engine support")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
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


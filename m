Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962303;
	b=WZ9b3U09QnbbTNIB6yqXLy0sy8TcVdlGZxjvu+c01+nzdzk9PRCsywXUt2WuLZSWotoP
	 xkaecp4LxQ/8YO5ButqxTdwDbyo2gmkq6Vy0Y9jhJFWy/XJ+1L0aGWQvzYhKrFI88vaZI
	 TVIoGsK7640GNfSDny6OdklWHvF9kjgtnZbimtvVRclsW7ozMXkijY3ZRHuGGze8dQIfZ
	 fgaB7KI5yhxgqhgmDeiDPU0AW/VJEdONjd8MoDULJynoWpexD/e5euXFK0eYxIsz2dWDN
	 1tTkUVs5aMBOUitS/nhfCqmXBZDjkBnFNz422zYMKtfsmvjK32QK+9N1p8j7hpVT8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962303;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID:In-Reply-To:
	 References;
	bh=9cUwnjO64mnAD/mXv0/VDg3+KfLpwi28eSY5hwBrz5c=;
	b=ZXZqiGqtbkw+p0vpAbgJanv2xvheduYWt1AuSSFrYU9TOwShiuTJGKUPLpCHtRDnzU6z
	 yBhgcz7CLeoulD7RTUgxihtWwM/AkNy8rGbWWc3Al/C4xfWCo1ojj1yZ3k2FEkSqbWDwu
	 zMh/k03RgL0IW9k4ouA8eNeYgJjop6Wwe/atZh2TdgCk0p9QvkYQ4CN3uP3wLf4TYE99N
	 1ECqNi6AeMY7h4VNPgpOmLmf19M9tJ/FLj7heaKjJXIOB8572wOqto1Sb3x2ACqWVkEXw
	 8fcgC/OdQoYM+HDSSdxUMhMEMdREZgkb1T3xMQ2VVjdHoEXn8bxquIhEcBTm76l9Rvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p3KXxbHZ;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BD6606A325
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 14:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BD6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p3KXxbHZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962298; bh=9cUwnjO64mnAD/mXv0/VDg3+KfLpwi28eSY5hwBrz5c=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References;
	b=p3KXxbHZKcB3f7lrottHXETkXDFHpZwWRI4ji348+FTqdG2KaSPGH0/7/f8PictHh
	 QqXxbsY/Mg9uWgdmLlF/Br+Ws22HMEf6t3hQsIjDhbrb0Z/1Mja5JljAg6R10PXW5y
	 /H/D2uvPmqjRKugpskp9lyQPB3M8fCjXjsFjQvfo=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962234tmxqmo5zn
Message-ID: <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznSqTugOIIMC6TW6osxm6tCP90uy9xiO706IUEHUA4gJi199hJT7
	 NPeH7ix6lN967q0x8GC5V044yOu7GsSJLM4ECZi52arR/cCUsXYeX70oNYAM01H+vzlnldztnU4e
	 eEdQTO0roo/wqzuV8QCz30KWQ4YTEigp/wXS5hQQh72t7jGMJPebEUvX4GKQMgzY0247+kds/5ra
	 Wfx2qEDYLOEyzquQ7l6sVFbvD2yAz3YrglT8CzdFT7CMvWvfHM5VAOkkrwHqlzUivpgMXkbDFse+
	 lCFdW6BcJccrolJmNKft5+qLt/NmYZOi/Yv8oJB4J852OdwqYgCZPk1CYhYWlZHPrJvMI19qvgcS
	 S0bnx8rB0rj5SwW7orGvXNtRMULDBE9TO2hnrZCYDcFd0E2jO6XR08W9dPHzWDUAfylQ909sQ8SF
	 I9NOS6MIPrYrllsHlCzP4t5uR8+ocPRaFv96ybRS3YkczKZVvSRobQDyZEddvafxOxyVuv51KoaH
	 xNVruHLNjE2VNaSovnZXg8fARyjF0JrTwtCcdLR/eX9FtKwTX6E8SLvSGTHdse5vtIKowCV7beLu
	 T1/1EKDpZka/QvJlllPPwyE93DG80dwvRv5uk3GQeBnMAPcaZtDo/0Eg9dn9MtnzWPfOKj671OKp
	 ibPlgtsE39AfpP1PFHumIza7+MLYHAr7Y3IhyuVKQx/4JUzp1jSW0zfoJl4fUjnz8e+oAQMu4bJB
	 L2A4c84oY236vA7ydLmFtjR9Y0T4oA8jpFRzcHIigFCYrWZhjgauxm5O4AP0mprBzJ7k+iXEJdiR
	 Waz/dqTAwUVZ8FfJlUK25PQObnbbMm7tJcEmniH75g2tSLzb42aW7nfl4ndqg4Kp56wWJ2q1HZqb
	 lm3TAyWXefyK+PLXGzvCkogWuF/F752BbXoVyX7B12LPQUxFmlmBcrvE09tHL45IMX1/E98jUxrV
	 /0Z+vdaBlrkCUaKhCGHQYQl5y/PadXjGj9A9lKFOOB2mb621zlb1+lKrVpo6dfEVwkseZfSamBlp
	 iGWlJSCXLp8kszRomOPa2ah8m7iye4d7hUkNYmP2B7CLsaDL7+2RGEGQn5fAYMmjBD2le1Fg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 17:05:07 +0400
Subject: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after resume
 failure
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <7f14cd334c1f1a04741c.2.20261129142251759689@1298662399.qq.com>
In-Reply-To: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
References: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>

sun4i_backend_layer_atomic_update() ignores a failed
sun4i_frontend_init() and still programs the frontend through MMIO. Now
that the runtime resume callback can report clock and reset failures,
stop the update before touching the frontend.

pm_runtime_get_sync() returns 1 when the device is already active, so
only a negative result is an error. On failure it retains the usage
reference, which the existing deferred-vblank path releases when the
plane is disabled.

Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/sun4i/sun4i_layer.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/sun4i_layer.c
index cdfefbeee7b88..384e210d78503 100644
--- a/drivers/gpu/drm/sun4i/sun4i_layer.c
+++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
@@ -84,11 +84,17 @@ static void sun4i_backend_layer_atomic_update(struct drm_plane *plane,
 	struct sun4i_layer *layer = plane_to_sun4i_layer(plane);
 	struct sun4i_backend *backend = layer->backend;
 	struct sun4i_frontend *frontend = backend->frontend;
+	int ret;
 
 	sun4i_backend_cleanup_layer(backend, layer->id);
 
 	if (layer_state->uses_frontend) {
-		sun4i_frontend_init(frontend);
+		ret = sun4i_frontend_init(frontend);
+		if (ret < 0) {
+			dev_err(frontend->dev, "failed to resume frontend: %d\n",
+				ret);
+			return;
+		}
 		sun4i_frontend_update_coord(frontend, plane);
 		sun4i_frontend_update_buffer(frontend, plane);
 		sun4i_frontend_update_formats(frontend, plane,
-- 
2.34.1


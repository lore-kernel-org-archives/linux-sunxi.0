Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073883;
	b=BRr3fwBXdO4hLegoctgZTOlxser0Kk7KtjKbkY7poaaqezKOmk3jlUaJ115ITckzQw/D
	 KdNIYClh1ev9d20OqdADl82o1xT/0VzyMxA27EYYtmAuDyT1aWOPqMQsYmBCAb9gGtcEj
	 HqzeEwLOCpTSlH0aaByQHOO69XR9joSaHqVlIIaRVlax+UI3LO+EnC7MHxEdNIEkJI95w
	 tC7ogvl8GRUhCFg5ro6+vYb9ARh+8kEgAJcnudwkgH7DMz+Dkdi7Yke5Ll7hhC3ebrMj6
	 zvI8YdeM22C88UsyiGuWByKGvpQUoSyzqTtJ0mWBPI7Jxhy1hdhYYJlaYY196UYLwBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
	b=Ox/2WAPFiY+xtiR1yKOtJ8WoKwtpiB7RQx8nhEWM+aztWqpaqfLakql6TYRdchWiDPXk
	 1pExHvL+BpMkgqp/D6cgfHFDMbFkqH2GqyHlVNQA57lxuIfxrJ8hN0nYJ6k5HbD970M0T
	 AXMnoDvSN6gBEYm2fyGNKzxpVQntgsDTZaXB/grC38AlH5lC/4GvutdJfK1uXctwd3haL
	 VtqGmXPqJUXjLQtZpPys2U4uhoutcF9p+kmMoJ2T0dptuLOUwqZta85hTZKV9eA96oHCf
	 vRIe8QqFgZ1c5a7RiuUrflaq9Omu+Ol7S6Mtf2huJWbYXhxCed1JVGzYDBl3fzVJwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GaKZBXMF;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6670A606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 21:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6670A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GaKZBXMF
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so102886075e9.0
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 13:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796073881; x=1796678681; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
        b=GaKZBXMFQxdfLdqD2JNBvZp53DeAeCGV7wwPZ3uVnxecO2sUC1MU6OUjWGvkkVb6Bn
         u5Xlc5RqoAih3e1VSkdkuDUwQODeF9WP6pQblQp/rzuBw9oVtBtRZcrX8288uk2Cr28+
         uR+uiGbGWtR/tf5kzi4QV5Dc0Kpw2jfwfVYAWgF5hEs/lm4gIMweCPbgZECELzDoGMgm
         merxgXZT36tXJ03vhBMRrLnTnZMYtz0/jLrdeSejkwtLST26jG/roUA5BOQqCMrGUNq9
         Vc+l+o6QjAUCkWFv3UYlcUoKEMaMHAvC6QyLJODJ9Tn2LavuNd7aKPO8QcTUsLc05EKi
         5TcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073881; x=1796678681;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
        b=DpkcERrwIfqwTGVXrbpxELc6X9JIfTWs+1LnqxctDPSpb7QP3BqEirWx5xySreWoTr
         Xhkl2p7fbU+rhju8zAVM+PVee+awO1vRFuiuBA3EduEP4GZK9lc0xRgSAZzYzUEf7VNk
         r888Zd7pu9C0hlQu5Y5JQ3UX4fuFApq/v1nC8YmKub0GqwpqlGI94JIIitNv0xyCn74g
         547UWwL8L2yyCrb2781ImtVCQYjCL+VZAGvnfaX4xRRomDwzw8zOtDMWQSYlzYO9FcdY
         fcbDVr1+rhzOqZQo7BI5Q4DYjGDIcU1MFYy1Bc+qcqNWqKLhxiQ0dKuWMRu7cpSa+Kgs
         PryA==
X-Forwarded-Encrypted: i=1; AL+hErFowf91hk2mHjMs8DS1g/UPR0dX0p03COFHbyuGQ0Az17m3cN1imphBPy92vw6wtQqOMcBHmQ5RWgL8AA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8a439FWOlZrNMjxh67yJVBRd35tf8vQXYpg88h5lDuaJr5GtJW
	SqIrTTPSHNpNz2++X8O3waYwQk9gtuYj3mEOnY346IXIXBRXxWOhea2ZXL8WhVHcmf8=
X-Gm-Gg: AZFdTZc+jcr2dW6N7bQ7iKB30DyL1vdP2lw9SaEblavnkXCsx4LYzekJWvNH46mQrM1
	PJi5mzMXGTRWVmnVe9P6F63O2+glqXefLcE/z70ZbAfak6wv5+ryyNYmKtMiwZcf3+XQP9cskke
	AZz7YFqiUIMU2z1AMDG2gEUBC+FoLogyTGijXeLmG8D1ozu0D1Yg7zqj09RoQBMumc/054eDEhu
	MLf4B//kDQdfKhiZFUBwpJaHXMpq/dRd1GgTuFqwU9ia9oP5ngRYgy3WmbKarQLP2PgJaW83hQ+
	LStUOJmQtDeGc7/8a3USRPD3Z9fv6U9TvPw+wXlez0X1Y2yN5JKzkN4+C+lXhQ6okO+H5C1mwig
	tLpfluy1usxsNx0sbZlmycABj828cfhNSLQBG3qmcrBvxy75qkeslyLJ12RVl9O8ebusob315k9
	09hO+/i2tX/ydwmNX+xqEd15Y70umh/8/6s2JYfdO2y7ZwKjzb7t+lANhaPC+N8tBGi4DYWmcG1
	3Pzt4SYLfNiPmt98+2dgjZyPsKH8M5Ch85fAeh1sFUK8P/QmXZ0XsfMezsY0dr+UrqZ+wdM8vg0
	++jwKNM2ETtS6/BvfRoJtOpfkFe2YL92ugo=
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr682828235e9.27.1796073880586;
        Mon, 30 Nov 2026 13:24:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb853c9170sm1014672625e9.14.2026.11.30.13.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:24:39 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] drm/sun4i: Don't include <linux/mod_devicetable.h>
Date: Mon, 30 Nov 2026 22:24:29 +0100
Message-ID:  <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=/pnBtdiB8FjuUMn++zYHkwbuNCsbAxiUuUbzcRZUc8Q=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDemNaXQ4TdYtdVNdr3K09+m8NgpCBflQpvOZG x4sxvh6dzSJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw3pjQAKCRCPgPtYfRL+ TqSTB/9V9ryOHV7F25uN/OMXDVH7W3VvK8fJmkmbpuEDDE6Rsv7Ti2pm6+bSeRFZGwgF5Clt1VS v6plNRAjwhuMzEpibbH4PIzRo+jpgJ5WsXimg8dIkWaJGUyPE2HSHb9BQ9ywOBLWmuct78Qx6tg I4AB/MtxHhFnGbELoBGV3vVyCTurIn6Df2X7NO1RwKfZCxeDHsFlMYqCHDoBwdz0tRdgA7kfSlj T489LQ608V6FStf80nEGxKgk54KrTaV90jHakafLYXjLp84Duc8lWMvoMa1pR5NGt3b+ZKqUf1K +S+vAHabrmLb3wMs64fsqMtrzqshIqAvtzzQR1P86RQVvyGQ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

<linux/mod_devicetable.h> provides many *_device_id structs, the sun4i
drm driver only uses struct of_device_id. (See

	git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" drivers/gpu/drm/sun4i/

.)

So only include <linux/device-id/of.h> which is enough to provide
struct of_device_id and doesn't introduce all the other structs and thus
reduces the build dependencies.

With the goal to remove <linux/mod_devicetable.h> this brings us one
step further.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/gpu/drm/sun4i/sun4i_frontend.h | 2 +-
 drivers/gpu/drm/sun4i/sun4i_tcon.h     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.h b/drivers/gpu/drm/sun4i/sun4i_frontend.h
index 61c24088772c..760590f67862 100644
--- a/drivers/gpu/drm/sun4i/sun4i_frontend.h
+++ b/drivers/gpu/drm/sun4i/sun4i_frontend.h
@@ -8,7 +8,7 @@
 #define _SUN4I_FRONTEND_H_
 
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 
 #define SUN4I_FRONTEND_EN_REG			0x000
 #define SUN4I_FRONTEND_EN_EN				BIT(0)
diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.h b/drivers/gpu/drm/sun4i/sun4i_tcon.h
index fa23aa23fe4a..ee2c9927a941 100644
--- a/drivers/gpu/drm/sun4i/sun4i_tcon.h
+++ b/drivers/gpu/drm/sun4i/sun4i_tcon.h
@@ -14,7 +14,7 @@
 
 #include <linux/kernel.h>
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 #include <linux/reset.h>
 
 #define SUN4I_TCON_GCTL_REG			0x0

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.47.3


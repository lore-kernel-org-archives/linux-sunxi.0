Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215983;
	b=djX4O1HA0f420VV9QnoGs+fyu3iP5YyJ7c7Uwu8qvkS8Qck2DJzwxG4o5bdSofaZdOa1
	 zqEKRdCdz9hp/1tH5Un00ADfYJjlPHcPhAecb3iC207t6T/nPfGmnKoUkOZ38D4Hv1K9H
	 O/EM6p91xD5S/1jKqSg0/ak5z7x98FqK2HnhwSaqMLtCN1Fk+M9Nl+bBMhKieke/80IUz
	 QEi4OHb61vdyMqr7AAUskWLovRSSjW0+sgDMjof/ciRs9ekwCfO6HNGfd84e1slH1pfuq
	 +srSGErl1xrselscMhJMHNd4w6TPuNT71J0JPskPaHs6hqH1coWqlqPb+JXZ2UI9o5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
	b=uhhnSaDiLmqWXNu7xvt3HNPYmqKfN8uCoURkmjG4+dp5sff9I3cLG4j8IUVZ0XWdszns
	 isVerOl8mhHGmGKLmA2rs44Hdq/GikIxzMWPE02uo9f8oK0dV4vkRuvgL+zwNFiByBxJ4
	 2SZyG+tLRC6n2vGm4RpmjgO4h0FK6LSHNua5JKrXUam9XXlnm9xOfXR5kcTStnCJWIv0L
	 F9G7vOxplV2NZTMsznl3qB3Xv2qhBDhGw43pvV+abWHXXI4YSLUU/tU0ml7446y88+qfh
	 lqQztW9okk9WtJD6cEK5KUufujT/ZL+VjeiY4qzxbgJSZVMMuVBrjV986x4cjIXSYGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwnzRatZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD362606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 16:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD362606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwnzRatZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d387cb0a3so109446eec.1
        for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 08:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215982; x=1798820782; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=uwnzRatZQZ4AC5ZNz4WLuzI3hcUuepNi4HJ0XNFO6ar2OIKbCbJKpRfuNrYpECVkBI
         gDdQxdtw5oSD24EsiCezvWzA1DQ5Fp0obKkFTDV4iCfPM585fsN9LN8t3Eg9gDg+DM9v
         8ZMOvTvB3M83ebLeTSOixIUGyiz8tI+bXDoiMaTHuzVbXiKM7OIRmbLWpFOZ3qCc/dS5
         BeRAV77XI/olwwny0j7OrZ3VBqtxybOJMSufmOnsjAMm5+H24/yz1p2Qt9mkBr4ZCGiO
         HXIjZmVC3+1V6ouG61/KBkhFAkqU878Zn2SulM8nTKmKhEYs7avbRLYoLESr8KDym+Qb
         PwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215982; x=1798820782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=tid/iOphDveUg/7FKQQyRm/mFx3vJP1qh3o3IZptYMnj6eG0rqBpthx325IRYR4DaK
         pzHGQDQ07FrcpUPk1gu3O62PnSxLqZRLyO1VhyRHb+PHd3CONlEJXpxCzH8GVeBdTlMi
         Vd2EyfvZe+7StqjCFK2RuV4qlGI1mu4wmfDfRl6OlCoLyuuBpjnsDyRXZgYUncc8RkGF
         p+caZt5GORWItMoPiJ3hKC9OINfmpjUGM/fyQDHsrokqXX5QrlyoJTCVDz51AWY+jomG
         UAKJmMmlnj6LId5qUqNT1LWVviK+QiWNNQjiGESr1Se3v6/Zi1Ng5JRXazpwVT0Y0E/1
         azLw==
X-Forwarded-Encrypted: i=1; AL+hErGK8EUGP5d+0FY0tfpSaiXgNH84CZMqlkGJl4tgZI8Qfn4bJN2m0zqmpKTJ7Wv00tNS3Ua8MoGiCfyATg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHCjlkYwv0G4WZ736zs1k/Jn9yk964p+l9eklRp2RqvhraGGZ21
	OM5NMCa9HNxgGEAxB85JY31bPzDuEhzTCLhtNEwulw39JAoRCpSLiEpa
X-Gm-Gg: AZFdTZfXtsyeIBy+aMXGQP8No6DC57f90CC889D1e9pQvg5ebgnrHGLS1waR4BSgV6p
	w3WKm3xeIlyq2h19sjOweBYReU6na1eulus/ZEBbovcHjZx/2KqOLk2TX3JoeOR1jvwOUHZETk0
	9VVpiitt3h+0YksYBPgSi4+KkpRWZSTgxBiBTdgm4h3zbV1xeIDTSIXPV+oJ81y5UJ5x0sSPnjY
	CwDkAP/94afV37fvJM/IMXEGrRGepLWkdC1QnXarTvMDRM8JP+OOtqfCL7c1e1uskLn2hsG//xF
	elNmZFMnk71li2gK9Tn7Vh0Muqmuolm64MHyvBeu1JuKZUZGtBETZnMbvLedZEkZck2Wp36bQYi
	FQFSC9NHtzyp63tjBPlvhpbMKbCCzajuQ+BMTiqDVzNz3MpvO3pN01flgv99qwMqiiR4gsqE7ru
	DoOOKsNI5RS6IEcr21PrqbKcrK7RIKuJ7WQxLtJR2A6EJm+gn1pcPHG9a6953MFKksYgnUUZkHw
	AfyI/NjLo0kjjTyEm/NRGlFbj7bY0w/1XtgLgBlBaDELi6sxhMr5Z8WmNXPOd/BdyjKZ6z1YucC
	n0pxaWvzPMDT9s+JHgqDNIfrRRWScQtQJsTesltzQEzLf1R4cTiwRVq98WXqF56QF0SmmdzgCdI
	7UuRVopu6AokLC69L728Fpiilwj96erZ86s5DLsvcbOOzy0IGUg==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr19752875eec.7.1798215981731;
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
Received: from nixos ([2804:3868:f3db:cf00:1146:1047:8735:34f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm25519090eec.28.2026.12.25.08.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 RESEND] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Fri, 25 Dec 2026 13:26:06 -0300
Message-ID: <20261225162606.2759897-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
Resending as my mail client mangled the patch. Sorry for the noise.

v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
 	if (id_notify) {
 		extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
 					!id_det);
-		/* When leaving host mode force end the session here */
-		if (force_session_end && id_det == 1) {
-			mutex_lock(&phy0->mutex);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-			msleep(1000);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-			mutex_unlock(&phy0->mutex);
-		}
 
-		/* Enable PHY0 passby for host mode only. */
-		sun4i_usb_phy_passby(phy, !id_det);
+		/*
+		 * phy_exit() may have run since the unlock above, and it
+		 * holds the same mutex: only touch PHY0 while it is still
+		 * initialised.
+		 */
+		mutex_lock(&phy0->mutex);
+		if (data->phy0_init) {
+			/* When leaving host mode force end the session here */
+			if (force_session_end && id_det == 1) {
+				sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+				msleep(1000);
+				sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+			}
+
+			/* Enable PHY0 passby for host mode only. */
+			sun4i_usb_phy_passby(phy, !id_det);
 
-		/* Re-route PHY0 if necessary */
-		if (data->cfg->phy0_dual_route)
-			sun4i_usb_phy0_reroute(data, id_det);
+			/* Re-route PHY0 if necessary */
+			if (data->cfg->phy0_dual_route)
+				sun4i_usb_phy0_reroute(data, id_det);
+		}
+		mutex_unlock(&phy0->mutex);
 	}
 
 	if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0


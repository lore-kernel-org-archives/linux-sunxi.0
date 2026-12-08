Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738026;
	b=inMWsr1C0aS9HRfn7izc+Rok8917hUqVIv/irW8IXlCFPzTl829eQpp6tkt+nYfyYJWF
	 laDFt4EHxauU+nQOy5UyOMtzd3HkXtadoIyfGqX4bmW/USFNj/dP8EdRcuBxnq3gFSZQ+
	 vEYB4rh1+ucuFJSlsYk0LPdUWbRw1pbdgsMiTBIlPPagqKao6XTspEJ3U5sW3Jz8agW3r
	 HSnD02Xb/IW2FT81XeJTtZrqr6ivNYhP/o3wiKpSGCik5iXVXcnUsmuRpAQ12YCSH8s9g
	 M0+eVOoS/itJaHSL1kbD2Ct32AJlzKjgv3wPNrx1F4Tm0SuO2hO5vaoHNMtopP/7tag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
	b=KKldaXym40lx/8/O5wrCrJhzDdrJ7CT4DQgVi1cj9yK33R552f6mpZJX9rdDjp/cFLM8
	 6fYPWphiA8YsT/dIzH3s5COsL0tokEbLi/9lDFJ4XeC6XHV/hsTHLRel+FTbZXR1N3D3O
	 xukBaPrPESSV9WE2fzKdgTpfQ32/lbjZW8cs9NXoyQDn5DXJMh6keijCCzEPRiV/G917Y
	 7ShzENC3Qtv2QjDghSOM55xmhHc+o6i0GdxZFqkJTrFvEUP/LDCdu5hyxqCX15TJiXTSq
	 uLgAj2GN6gUqrshPXeGEAdDwB6d4O3zHPE7wGR29ACBScvKk+4OIbZrvgYkXTKrpdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCZpD5im;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7CB606A333
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7CB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCZpD5im
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so1851874c88.1
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 05:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738025; x=1797342825; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
        b=zCZpD5imLdkY5pSTgGR57gEAg/bycCAlW8qZZSgFCjddEt2eTocBAFSbcg0FMreUsg
         FP0TPRfxERYcQUQIwXv11mT0gQ7rpZmM1ttBskPzxlnuJOV9XM1eskGwaDuD9L59LvDI
         1AR8/Cu60/EFX9hdXkdERLcjfc6Gqc0JSXs6ulcjouCRRb1nG/cLePEAcy3XUnuFOZW4
         dmkGkZt4JS2uEaP+8qlt19l9Xm68aIcG3DbB5wQQffThl3QYIoU8YbMefuX2DqkzLzML
         dkAOIyfmtmEZaOAcagtJsB8Zc2Y11g9lOft0lk8DTJ6M5Dc+LmSLZSlF1PeH8YLGBoEc
         xw3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738025; x=1797342825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
        b=fE6OtJ374FX62Lgunvr2Wjb57YbfR9Igc5UJlVOxltzjI5XmSgx0cz+d67k5+gCsxl
         9tjKZzgo1KqlhG/lrzzF/wS7vRAHQypbujkx4t9lguI8bXdZcyUXmYA+u6Pqro8HA2o1
         w6uYxjEa1fiQCr6HefAJpS9LODt8YoVzymoxPOaOUMCuGRDOdQG0e8M5NasE6ric4oa4
         Xj66SL9IiBxjt8v2+Zg4lp0+4KGsX27mesG3uNGc+o0d5oz8Hfp88kFdGH61E6O3b3FW
         mArgung8iNosUxuqTzPfkpBF6aRVtxsUI4Md92CDJlgHb/heu/j8j1e7rj+5HAhV9NT0
         3KKw==
X-Forwarded-Encrypted: i=1; AL+hErHkIYYEkpgy1Hvde4ikTQnXRptdghIsvbTp6uqDSusFwO9QU2PGtbp4Mz7FxtWo74vF1ECHviAAQ7QjBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOpv0I0w9EFAqimUowrG7S+XrzkPCyW9dDbXW7Tn2c77te+Wch
	vzoFtWv4UfLJQ9IM/E3LRuTnes5A25UyUF4CKYpEcpcqySzb5rOz5Gt6
X-Gm-Gg: AZFdTZfmigQpF/cWwOeU9zsLvMYX4lehijcZGnv3H0urlu745FF6XnBw2OukGz3VOPw
	/gWi+7+7HqjL2gvIVn5B+Aq/0wxllh9AQmTxbEXMJMvqU5bedoWqx5Mhtong/qrg0lQih0PRal2
	udQX7LrfB+DUtW6kHn8gMuuNTjfwzJHEmPrZ3XH1J0hXbhoqACT5iUVKv52bTeCctfEHudZAzSa
	Kzh/e2cUitxHxOzeBGlOedp+14g5+SxJC2YNh/4ekgydcPnejzSNQvgyJ2smIwG3Y6Ya8vHYpGr
	LIHoCqF0/94QkqeCYWU0z+V6mCkaCI6ruPuOvou0ZG/5yX1HafN9rfBtMLBXE98/W4r4PWZ+zAb
	J7BkUVh9alw+zxCcKJAkiK+7RP6BIGim19NpibgMGvnWvlGBdvKB5GWZzCAwVq3tOV1qyMIKQ+0
	aZYhZslUVOCOHOPY5gU+Q/rYy8SHKE24LYt4xz3cvbDsAX1Dp63eGU9Z8AAuQ3NooTzd4OnJTIk
	K013j3au1u1/YfnpdPM2KxjD9iSs7FQUowN71esJF867orz+ZefUvnYt9+rXmXkcyidLBRjKp0e
	cC7xFp8hAR9LY0fIq61b9JIBai+bMxON3qr+YYcjeL+72lCPL8JYZydPv+R8Mfwzay9JDuerD/S
	2tL+RRABX52NZ8UTZnTSE5vBJVoM/VPruowPi1VetDMNRJ9bt
X-Received: by 2002:a05:7300:f40a:b0:387:4409:ad1 with SMTP id 5a478bee46e88-3875217363fmr13009315eec.32.1796738025297;
        Tue, 08 Dec 2026 05:53:45 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm55566540eec.8.2026.12.08.05.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:44 -0800 (PST)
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
Subject: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Tue,  8 Dec 2026 10:53:32 -0300
Message-ID: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184905;
	b=BbtxJGSiu1aYZwsao3LZjtObiV5wPBTJdr2I1lXu//2zNhh0ohXXBg0drjgfT1CK1ZW6
	 I82Ipl+/zSJ6OsOTgzKdiaxstTsHQ2/BW8jb6xOzE6uRg9+x/KsB9n6BnFP1fSeVQPI5q
	 RRH0oOLOtHRbS+xrIR8VszrYC6Y7u0KFmmqTQQvqd0dTl/BUwNXy6IhXwNKdoY+5goBnZ
	 1HYdELyw7jyxN+1+YYltGWT8LxF9c5W8y7IM3n93XAjpQQpKgxU07jFRmJwv1YMeX24xN
	 94zJh5JziGkEq4DH3OeYr5Uv5aJKYebjiPo+ZJH8D4lWaEjEweL6RkuFjwHu+qYSEiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
	b=khoGHNG+UuhdlwuRjmKNgkpt/pJny7vV5vDGb0jr6cLTaKPQkQfuBYAQ4t5Y57p5wiGD
	 uN4542NNJLyZw8YDH3h1tA+FD03BGJWlDbHsbW5teF9hGoboumB7yk2kKtJ8bh+1v7uEU
	 GW7m7kMVgMKt8HUEmR7SKW3u3cQTQOEOeUDk8rrO9pL0dAZ2/DvXsHbSRgIE/r1ZQmYxT
	 OuU6nDF3p9eQql4zVZKMYeoNB/Dj1Bp4FZSyrZoPmQHHLHZtYn4DCdzDX9o3RnK29pqv/
	 QpP4WYZlkEIPJt4rs3qRgSMsnHkGiLeb1+/aPUgczQ388afWuRMO6wsMBx4cHhP6YhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIP2mGqL;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CC5606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIP2mGqL
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7747500eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184904; x=1798789704; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
        b=bIP2mGqLOMDhs/JNMLyw5sDvwh2ZD953hWRIfQgyb/XfOh9bEkgZAN+hiTNbA4PNrg
         psASh3z0XErbowtRX13V4j2AE4+TlMFMOHfpBPWoA9HSqZ+Fz9BWaHmTpLMhm8DBpdvx
         qQQtvTTZTR/aE28JD6PcRIaDrqtBvNLQGlxXklTC0EcJFyG54H8+59b7g9iueOehMHC1
         CVHP0mP2kZ/RRobVKPM7EenQQxoNl+i9VPFOT/IM4prFFep3mBOED5sU4k66yCEvBOPt
         cWurHyASf1zUDX7FTHEF2yMrbRa85sOEMMgsPpp+KV+n2sP23eOXS7Uighqv4URYzHWZ
         K46w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184904; x=1798789704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blnOMPuuKQcAazNsC5Ot1NCzL9N0ydKiWGH6yLemJwo=;
        b=QZ2M7D4ksXrAdxhs3vmnpVIy3XAFWZlWiIZU3m6GpG42HJgG7Se8QURwHOeEwPF0Yb
         giAyk15Fol6cNXRDg1oVwpZfwKCr6QVox3GlQBdrDaXMPy8Q7QsnU2iamSHVxFiXSUdk
         amP23P/mRDAMkYGC3M9chAgZJlLRwjN/LFef8+BRAewFWg2j9JdAqM0vd1n9DZaInQYf
         +uijcD4I2vYtmBG2ACCaluCR4oVlZffbCh37PXKMUegoqMvsCd7l6x1vWf1zVbo5wywM
         lcHhXXpPtiF/5flLCaE4CkAJ/rUZ2OuGg4IIGLsjNuRO8EP+MQk1hqB2DeBdjb9OH6k3
         0Zxw==
X-Forwarded-Encrypted: i=1; AL+hErHlAxGAL2NPSSvl9M4NZLR3XOdWCoP2C0lXYqYn6BTX0TMrf6fWp3jkX8enw0hWjaxsPMqVr+1AkBbgQg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVxG+Wc2q+Btow0g/WkqSE5M+SQ7qWHTltpxabEERbjtWiz33q
	FSzLXsjYRyjgDg6+aVRVpb3wCMRGb2cDyJqvkf/R/apSd/XFkyPvIBoU
X-Gm-Gg: AZFdTZeCSvgzfIGHtW7vMPeBMtl2mfrWZ9b7szV5Q8KdS5LHEfwm5lcildKsTJCoCqO
	TJ9AffKmX64hRhuJpHk6M8Wj7fpCBvZfsskvtpl7YR8df3lSFbupLIhAImhIFGC3iLIr68lNPSS
	3quTh24sIZHgqcPZMLr+Qp9nNMMGvnyw2+HxF3i208pAXGLtmHvngtR9SLYRBAetuIAjGBzvaYb
	mv4A0lTcs+u95W2Ms6v/5hwji81gsvTSFZdV8/JVrY06cehvU6hGzVpOtPEUC7yPVFj8LOHWMl9
	NDeGyWZkRDQUwuOIeUPhwSvXnJxf53a0b7Fz790tJLupcsnNxSLMm4tFm4QlAJ+3F9NNL7pkoN/
	7Pf5XOfgyfKyp7+nTHfSgpYKbsLEPiJWvq/lkeAGqXNb9d5J97OdwwnD0CEmxVdMWCvcoDeiOCO
	oSxoclhgREdBDrbr5a+W07fPtTMhOQMRdzuIeGfYTdpOwfP/I0JniAvGch2SXEtUPvQAgtFkJXp
	bPXtD24aEVnPaekvfK/nzLoUtRHHHPPZgW8U3mk9xx8rZYfJpNTFLbY9tHBsdxSyV5UinSlJvlQ
	UVy3mc92vgpaEt2NjHPUxC1tNTmK2yy0srfyRDzTmsdaEQ==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15435016eec.29.1798184903846;
        Thu, 24 Dec 2026 23:48:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:23 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] media: cadence: csi2rx: power off on remove
Date: Fri, 25 Dec 2026 14:47:49 +0700
Message-Id: <20261225074749.299670-8-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

csi2rx_remove() disables runtime PM without powering the receiver off
if it is still runtime active. pm_runtime_disable() does not invoke the
runtime suspend callback, so the clocks enabled and the resets
deasserted in csi2rx_runtime_resume() can stay that way after the driver
is removed.

If the device is not already runtime suspended, call
csi2rx_runtime_suspend() and mark the runtime PM state as suspended.

Fixes: c85d3d5362a8 ("media: cadence: csi2rx: Support runtime PM")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/cadence/cdns-csi2rx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index 733ee3da8333..e575ecd4bf8f 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -1092,6 +1092,12 @@ static void csi2rx_remove(struct platform_device *pdev)
 	v4l2_subdev_cleanup(&csi2rx->subdev);
 	media_entity_cleanup(&csi2rx->subdev.entity);
 	pm_runtime_disable(csi2rx->dev);
+
+	if (!pm_runtime_status_suspended(csi2rx->dev)) {
+		csi2rx_runtime_suspend(csi2rx->dev);
+		pm_runtime_set_suspended(csi2rx->dev);
+	}
+
 	kfree(csi2rx);
 }
 
-- 
2.25.1


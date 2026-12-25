Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184882;
	b=phPR3x8JQ2uSAsrD5MtR3XjZ7N0fcsf87au8ngjUCyZJ7ddsFaYtIx6w3GdzhENIUgmG
	 pVsv4eXqtLVn39b+jR4cGS7HNpasECfr3S/34xjEz/NuVb/fpQAKplTjGVLXcG+Qslb9F
	 8U+c0NScBJ5jxFbiq9DkVQAY6mHILaInV63yx231qisvxuMbwxRr7LlCkrPU6o83XSuMm
	 ZLQViGyci/XhGKfAN+RDgWkbvIUs+LxoXkUnp2aWz9aZ9XPGZymPchypsowSQTk9k+C0G
	 JMt2GtvNCy4Ya9ISF2wyVmWH88iDjWCCa7TM7kvNf0/XXLBW7OdbPjGyfUUkZt7n8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
	b=BTZW5l5rqWVbzSyTZB/ulubOdNKyi/YuVNjSjbKqrP0TB6cUhUeCUsPlIARsISeafK3/
	 TNCqu9Jb33xqAASg0khoZ7+VTXdlJlBXbYrY0zjGkZE/rM32hZW1hPsklfiLkRtUoV+2Q
	 fSQ2xZMsqggbp2GHYwpTievLIdby+Xt+FzMIb/ttsAayS5xFX1Le9oPLKaf6dpkfV6B2c
	 W77aY2Ei2/asR4L7xObNgFHAByq6GouR4krpGNRR5HlbuVLC7xX/g25ZQTkXl2Cdbiuwp
	 cWpj3vR7cHmOKyQmd+aFEGqYI7nMxzwracpOkRC6MDxPmOlCAq0BORYatEPqcwWcf3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEIY4tIC;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09201606A329
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09201606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEIY4tIC
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so398731eec.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184881; x=1798789681; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
        b=lEIY4tICD9NUlxm8hJpICbk2gPx6nwKxhnJDtYntcVP7OWcKZGBTIPk0Cf83P8fBlY
         GHKYGfuvbiny22WVxOpxD3mk+jrgQXu+Yo1APC7CnPB9rPljZQwq5CwLb75ThSgl++8p
         sdCA4K8cZ1DphwLxXhg23LllXOexcbMHBW8xJsjqxWhWWMBFsuylkLusd44u+E0t+MWl
         aSwqI2op3S1OiIzSe4T6TH7HfnvaA1Xlw+uhj7NR9sinfzDZ/bPOvGT9xZOvCLzVn4t9
         6ZUhRKsT3hGIPRXfRmx6zbYoq1EHMs0N4h6z8A6uwKIXMaG8sVaToFfs9awv4sULrXGi
         8Emg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184881; x=1798789681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
        b=R/CSEdj8F1k4/znZsmVkItriSy2nnaixU4NuRSYhCi7Ut4dxJp1gYCYghQ3vw939Hv
         387Mhf2ERV94G7/cU2WVA4pbHAN0QXxkm+Pn/fF2bdYEt4cT4PC5ti0+dvVnKLVTVzwM
         8aHIKD+e1nxHs/ESFfeGwaxYU4QiWSz8D+0ky2uoTlYpY7F+P9gahnMBTMCRS+wuupj5
         xs0y0z909GC907EqrSIaJAmieblWWNM14hO/D63uTww/YCg0Osajsh555Mvovna9L7ri
         OFRTEgPy1fkmEfi+7R1z1FhcZVNNGq3sK9iOi77/J3ENffJMW3dp0jEtqti5VmOPP6Tk
         fdhw==
X-Forwarded-Encrypted: i=1; AL+hErF+5e5yzoXIhMwATcauuUVNEIjMUotct88zOI88WM29DEtNkcMMRi/ICWL58D+uanKZQQBNAmDNVRTAuA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF9DEEbdbQmTm1eUueCn3vR0SSY4v+SmUBweNx9oa0QljcM9pKf
	PkF5GZQa11doqbAx+k9SZh4SzZvl0Xm/3YLQq4U+R4Ga6QONDoBTn+Ht
X-Gm-Gg: AZFdTZeeB5dvOF4jNI9PhoW3viW1wF5piQVl4j4LYfYkhDOtHV/N1Pw7nziC/neU7uQ
	wsmw9uBS7WokLOyibYhcSihGcLSBuHhGaXYrvACQMiDtiHgeOLSV8HyYRnKUCbCgcyzPLxoMz3Y
	7r/9tfXX1zD/9hcMTlYh7SJugA7VEF3RZ+4sVjWY/ApcHLQG0k+fkEjWMq5xZbWddKe+n58lw3Y
	7pp65cfCAFoeV0FV/bLYpU0kR38tALGOkRitRBxY6JsUwSUV8dcZj7xsdevvYbBABciI8N3g17E
	3bvwkxwTg7CWxQqg9zz1SD+Zxr0q/9GPp71w36HGFTniu5xavGZlv4HArjsQSnUm4v1oLk5nSN3
	CBE85D4J6cO99TgkyAVrc7mN6wj/NXW53GzT/PpyouMszudkbtuyYdzlB7k3iBveNelZ0KcsiJO
	TfypIsI9QNyHkzlzr5k/uCzoaGGIM+BrEnEUbetpcYXgqEuQktlexxUfmFDsjT69+w1d+b02j5F
	uVoImhuAIhrEDCcbtC079lMHSEz40GKMgSKht+fOUvEwvO3op6Lun4CHFOD3SlD7K713wu/OTdq
	/mV5jpzc0B4aBjqh0t8kQWpZQlPLGblDRZWuXuDWqP2kMQ==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr16916161eec.9.1798184881104;
        Thu, 24 Dec 2026 23:48:01 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:00 -0800 (PST)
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
Subject: [PATCH 1/7] media: stm32: csi: move remove() after the PM callbacks
Date: Fri, 25 Dec 2026 14:47:43 +0700
Message-Id: <20261225074749.299670-2-congnt264@gmail.com>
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

Move stm32_csi_remove() below the runtime PM callbacks and the PM ops
so that the next patch can call stm32_csi_runtime_suspend() from it
without a forward declaration.

No functional change intended.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/st/stm32/stm32-csi.c | 22 ++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index e71142634a17..a03de0da306f 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1065,17 +1065,6 @@ static int stm32_csi_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static void stm32_csi_remove(struct platform_device *pdev)
-{
-	struct stm32_csi_dev *csidev = platform_get_drvdata(pdev);
-
-	v4l2_async_nf_unregister(&csidev->notifier);
-	v4l2_async_nf_cleanup(&csidev->notifier);
-	v4l2_async_unregister_subdev(&csidev->sd);
-
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int stm32_csi_runtime_suspend(struct device *dev)
 {
 	struct stm32_csi_dev *csidev = dev_get_drvdata(dev);
@@ -1128,6 +1117,17 @@ static const struct dev_pm_ops stm32_csi_pm_ops = {
 		       stm32_csi_runtime_resume, NULL)
 };
 
+static void stm32_csi_remove(struct platform_device *pdev)
+{
+	struct stm32_csi_dev *csidev = platform_get_drvdata(pdev);
+
+	v4l2_async_nf_unregister(&csidev->notifier);
+	v4l2_async_nf_cleanup(&csidev->notifier);
+	v4l2_async_unregister_subdev(&csidev->sd);
+
+	pm_runtime_disable(&pdev->dev);
+}
+
 static struct platform_driver stm32_csi_driver = {
 	.driver	= {
 		.name = "stm32-csi",
-- 
2.25.1


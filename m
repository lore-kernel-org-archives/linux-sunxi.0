Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184894;
	b=5d449Chj+DuJWA5bTu7Dis1iyeU6XzsYN1hwKuGAdgmFJQgC2Z+fazAyCP9acjItQbSl
	 xfZoSVU84jQuz0dbvs1d6Jx09afTtHclTXFU+YsEtuYYkrLdlALlr06VlsoVszQU3XdgM
	 O1nED57D36nk/7GvVZL56ypZwD1eVm8VEq83yQz0DkqV7yxqambpNv/Q6QRxhBVeOXMHd
	 XCH9Yih2VUi16lOtBcIdC95BXJTcZj74oDZaQnYsk0/qq1jOue5CIFgyTzKhlHtwDoL1Q
	 pRVo4ddiRbURyKr9WHea1i9U4sv4rU48MRtePBR5LNpLSnEA0yt4IzgINLUqO+dNrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
	b=osRmZXEEX95pu+dKzgHDfEw9AKPjJJzCwX+dg9dh9eBuT86kQKsPsBA8qeKAl/ifJlQ9
	 OAF2jHcoUOJMSfxygGhfF5wo3F1+lp0XtSXU0+r5y3gnUwXC2w4WavkY18pK5O4puNe/R
	 DUXzcfPtIF0qNMGanQXmwqxRSmJQB2KcU26ERKFvQtkCgVqQeWZSfoh5juC0umJ6uXJC0
	 MtDp+biR03fcSXwDVj7j7CQJfAOmcQ/5dvgh42bHr2OIrrAL1VicniczC2cIdgkSwDG/Y
	 JN+PdChZOzaWScK9ngDqCMdvj/iHx4Y5DRSModHW9h10TSZzy+JnbLgmtVHLksHG7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4p6qujW;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF24606A339
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF24606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4p6qujW
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso6121791eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184893; x=1798789693; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
        b=F4p6qujWi9bBttxg/GZHRwVbiMVunhQQApN7BNLuLagTwBmKRvzjFJA944CmfEnz4h
         SF2JALwXBaGLd3/vkl5vvDhBJ7uHBcXtS5jns9yQL5JdoS61kU0rcSpY0oXwDAXXdxEc
         fPskM8SWhxCtUFypglwoQVkBuigU9/hKPJ/XqV8VkMzvVywnhayVR/64HCSRbfO9xfHF
         +7ie9Mj28AbcIDM5wGvPW35XFIsYVS5/DqZDvhK3VR3XWFIGYZ4wtcURbrPtfY2Qk3Nj
         S7kVR/f2iR3qNnkGJl19LXRt+nz6ReXMWnlcGB4bnyHAZsUPqz3mrY2sdvwH/rmgmoZL
         sCUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184893; x=1798789693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
        b=Q0PhD1eL4LT/7pJ9G07cFK1sD2xa9j5Adsnd59srf+vbt12NBmX540a9BcwwPiOle/
         5me7slN42NY6vg8rVAu8Xqx0Sb0QpCbml3f4TIvOLbnlDuy0SKaAPdxvxRcQK1oYmTyn
         4UgnYglOmGV10GlDnN4hN751eYMv0vBuJTUBAn08ROgWEFr513DmkipfgoMKev752Ah8
         QRx2P+Pj6rA8FvErTp45w/bcgMoyHV1J5gDlXlIszrrKcciDb2W+snbjKUxWrtzkK6xq
         BFZO95IxMwdwGOIwpFYcMv8K0CyQAsBgD3TGU+/FV7AAS9Ao++Zg3WgwUhuI2Sudbl6L
         AlYA==
X-Forwarded-Encrypted: i=1; AL+hErFW77Yy3RcEv6sj8aFGgMLOKMlcuCOn10WVsmytmmD6iRUMNb3PtKIqSoR1Gv9JDxIRqGgOZggAIbtTaA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGU0/0RVLRaZ8uC+zdqQX16aIiQu+0eO/rrSuRfWF3hg+tNqJEb
	yA4gYzBe90tlQVpbWamgeASds6xBqE5tbKGshD5Eje4NTsFpTyl5nWO6
X-Gm-Gg: AZFdTZejUo6UbVukGGMlTlKRG16P/owUA8NQQtjb/TFlwa8PaFv6e5cBmB9/Qi0RY0u
	/sGlPSgh+9SEqMJXmThxTwaaVKEROSt4OwTk96USlmfqgj6cQT3f/cJyBVqJ/slDa5A2ik4ISV9
	zD2X+GpKDgjAhRsfY7E8hK5tQaIhC27+2sR4YUnUpb5Tu2eCPpWRaYvqNup+8WnVFvcL5C8Xz1K
	Z86zQTj8i6s3O1ddZS1YV+BVlza+3HdI0KCWLfJBxHHoHeZwq1Y2C989tcDQLwicV3Q9QtbPZZi
	tdGxE+TUXY2sKLCqae3P+xKWqx/QdmsssP6lScY2CvfI9m8Br9df7LJNs9yTQ03xt2c2gKcm//b
	WxpytdkL1o2PZ8o4gKEcg8LyoYxkC30TJyav3xUdxPUIYSY1ZW5cdt8jC9mLLoNN36wr7Qf3mgW
	AytCt0DA8zW3dTDg+KjwMvY4+PDhJArebEKcmDmS3HoCvg32JDKkLIidW3gQhzkcGyMKag+VHHn
	txf/4vBSm5vDX+zYcKVIDtBh1sA/10N9gqwdBaBC0RabMSdfqJmvzA4Q4fm5T9sxe9SOJAyemYL
	AQCrGQ/Z7msU9JA6MJzcI6z/LUAkRmRXbC1AF1YM4e8Vbw==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr14592538eec.8.1798184892673;
        Thu, 24 Dec 2026 23:48:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:12 -0800 (PST)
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
Subject: [PATCH 4/7] media: sun8i-a83t-mipi-csi2: power off on remove
Date: Fri, 25 Dec 2026 14:47:46 +0700
Message-Id: <20261225074749.299670-5-congnt264@gmail.com>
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

sun8i_a83t_mipi_csi2_resources_cleanup(), used by remove(), disables
runtime PM without powering the controller off if it is still runtime
active. pm_runtime_disable() does not invoke the runtime suspend
callback, so the module clock enabled and the reset deasserted in
sun8i_a83t_mipi_csi2_resume() can stay that way after the driver is
removed.

If the device is not already runtime suspended, call
sun8i_a83t_mipi_csi2_suspend() and mark the runtime PM state as
suspended.

Fixes: 576d196c522b ("media: sunxi: Add support for the A83T MIPI CSI-2 controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
index 46604dcc8dcc..8915cf4050aa 100644
--- a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
+++ b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
@@ -773,6 +773,12 @@ static void
 sun8i_a83t_mipi_csi2_resources_cleanup(struct sun8i_a83t_mipi_csi2_device *csi2_dev)
 {
 	pm_runtime_disable(csi2_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi2_dev->dev)) {
+		sun8i_a83t_mipi_csi2_suspend(csi2_dev->dev);
+		pm_runtime_set_suspended(csi2_dev->dev);
+	}
+
 	phy_exit(csi2_dev->dphy);
 	clk_rate_exclusive_put(csi2_dev->clock_mod);
 }
-- 
2.25.1


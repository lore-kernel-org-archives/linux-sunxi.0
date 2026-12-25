Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184890;
	b=PW+WS9mc8wAJv+n7ah+0dy6hDCiafeU7MpONa7ANdN8Mb/0YgZihaUeFgE1YfYQftCbS
	 6BW3T52jN39miazoFeIe15bRzFHmzqAf/lHVm5O/gdRihc4FvWk3kkIsJmjK0EhNsX0l3
	 FwRDG0NTqQVD0FNyVoW6tZE3BFuDOI2+YJ7TW21gksnvOq65zRpYUMjOwuRROKiEIpH8j
	 TueppIKh5lG7j3N/vUgd1L/kgbMDcgTywYAwIvNtnC3mDCPZv8FmVY3n8sYciPBRffYtt
	 LwTRk3mcVvizY3T0QpM0oa2X9PIAsDAZ6FQWuwjveg7NEH24S4iYOPPXFI2T9xHipOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
	b=b2VKTTS/3PvJFmhU0njlWRphV4XIpTTUcDA2kwioUwZM54CmzS/sa6cGceDGqcMJWw8E
	 OjfKnjLNGfG+w6cowAJu0Ay3YCZ/L5V6H8DgCWJ3samwbNDKr7dywquGUFMnhwj5neIxv
	 57arAUBuR/E4Aha+NGGCo2ahvDuTWlCQHyr8YZw8YVn5RKG4ZqvKyN6rCbqrE57YzbJ9v
	 r+LX6+slelKWZIvPYvS9QnU+Kx/nENDXcsLIdm543nH9W6oiVudhSQQuE4t178SshCGLM
	 qjf/E3vt5NRTr5pcNSZfgXEHg5D14vdt90D09UwGim4urx9f3d9A1wBKXnyf61oTAHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8mk2saC;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A9C606A326
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A9C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8mk2saC
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d1f92f073so854372eec.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184889; x=1798789689; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
        b=f8mk2saCUehSye6BQxR3OaRmC86TBsSWXRKfOcasSmPRkIPRL3bsFTV2HRuXrpJ/Sf
         mjQ6cG+oqlnphDsIMiTyipGvAJau/pXPf/Q15wPXVtZoWakArP7E1Gc8hz8+KQAS78pB
         HYeXO3+ToH3+2BcyEMroIbTYzSHNiTcwc1tI3VvYIEtB6VL+ohgVzGIgOmnwPgwfGuyc
         feQhad08cEbGO4HvK8F/OEvvXXQIFPT0XQVtCltQJpqatC+p9OoNK3xuqdbbyDNw5U6+
         /on03Nez5Rlelgp4Ff6LRJB9ek2T6w23ofzSPA5TYKObYGhpMAAxSF4Z5eQ/VFCZWKJv
         hOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184889; x=1798789689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omVJf+JfFJQUguHjleO9Ah3OGU646XNXHSpZv5x8WiA=;
        b=sW0xKph7sdZ/cxyLa6/Mmwp4Hehac2dxLhc4KQoOzTRcM5vEDVTB8Wc1mgkOIiP8Qx
         EMV6VfhZO5b2iDEsv4pyefsYtVJ29HY8TifChZSzP+APJZD7wSeD45UxAB3anlkSDLhQ
         RE0L7oTzNW51U5NzPX++7WdR2zDqhGRZZRPdzuszhc0R2m5PxtQ+hylGZMRWcWLCZvwq
         E5CzMaIgDDePz+hozwZ7bnBcdptwBJYLPIpfb206JjU8hiKghGc/W1L0eZOeMd4BPBRG
         LS+kMOjq+lB3GQgj0wS1jk26159oQIdEFyFWSjyMC/jqL4j9zryAeTXmexdWWO0QpykW
         eJPw==
X-Forwarded-Encrypted: i=1; AL+hErHVVz9jaB62qOwkx3gRgXrbSOlk5AhbLZt6qaIZX08ChdZXVb/W0oxQcDhg2g3JWrlECpI4xB4phl7sUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH77gJJWnmT3TP4GjXyIWqACjF1AMdIUsyYHny1Ni/WbSCuY4BL
	mx+YDSIZ0eN8qNLyE/nqMiHW/u8ewUR7x/eASSWQNLs4W7p1mv2rdErA
X-Gm-Gg: AZFdTZdeDwIMYZ/lSxVvtZ6MJ/1e03Uvf6+6pJwkViHQZgHaBPrTdRtNvEl2lh6ySd/
	vN8aAf0sMAvpcQu69kLW92PoJiQRd8phDSGo07x7FqxUIosUfZmHzZYhhxT0WBexqVHj0jgGzcI
	pJmWRFFRsau0dIFCZ2Frli0GhwOuWzPuZyggzdHpfNUzW7yCBQITVrTl1TkSQbdQ20ryCsDDfsC
	oDzohdDFSysx0zSgbeqE6vMn9l8RmXFEJAHOA1jwLl102okvlJoIRtXYQsBHCLlFLcbuTCv5Xdk
	IVgI7w8U7F81armieChTrKSQWbtW+qz5SykJ0CovIKVhWfT660DHO+Xcgr1TcuF/1XOQOgwc/BP
	7a5hb07/bILED26vydM8e8W1b11q9zYIRjASd12fq3CkidXmPXN8CZZCNPfls/ovMz1XIGuuxEl
	JhfOmcS9n9uCsr3Si9uYQAbRv72FnPhStgvOnLKy6UegHslWFiyEbDwwbmaHy4RCZJ/JF+xFHSG
	fgN0IKHj13flpNpoZHoBvpGgVcKOgi8ac9j5J8nWmKmIMHqVkz60mYz03CmCOq7kDzcpYMBtKYF
	oh5MEp6zpwA1Y5eZk8y3MX207ML6y8F1G2OFdTdC2WfDlQ==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr17292344eec.3.1798184888922;
        Thu, 24 Dec 2026 23:48:08 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:08 -0800 (PST)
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
Subject: [PATCH 3/7] media: sun6i-mipi-csi2: power off on remove
Date: Fri, 25 Dec 2026 14:47:45 +0700
Message-Id: <20261225074749.299670-4-congnt264@gmail.com>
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

sun6i_mipi_csi2_resources_cleanup(), used by remove(), disables runtime
PM without powering the controller off if it is still runtime active.
pm_runtime_disable() does not invoke the runtime suspend callback, so
the module clock enabled and the reset deasserted in
sun6i_mipi_csi2_resume() can stay that way after the driver is removed.

If the device is not already runtime suspended, call
sun6i_mipi_csi2_suspend() and mark the runtime PM state as suspended.

Fixes: af54b4f4c17f ("media: sunxi: Add support for the A31 MIPI CSI-2 controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c b/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
index dcc8c7eadf9a..ae71aad8bfec 100644
--- a/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
+++ b/drivers/media/platform/sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c
@@ -707,6 +707,12 @@ static void
 sun6i_mipi_csi2_resources_cleanup(struct sun6i_mipi_csi2_device *csi2_dev)
 {
 	pm_runtime_disable(csi2_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi2_dev->dev)) {
+		sun6i_mipi_csi2_suspend(csi2_dev->dev);
+		pm_runtime_set_suspended(csi2_dev->dev);
+	}
+
 	phy_exit(csi2_dev->dphy);
 	clk_rate_exclusive_put(csi2_dev->clock_mod);
 }
-- 
2.25.1


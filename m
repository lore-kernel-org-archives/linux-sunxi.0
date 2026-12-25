Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184901;
	b=N6J1iHRaW+uodzSjNrD3q2Lf7wQhf2xLaclD+D5DnshbdPPmSDYfxZtSiPnewgxsSBGN
	 yEi+gOTGNXeSRKv2RDLCtL2GBIXR4AroK8+8+3KWqSYIJYuKoiG5tyJQ1Yzxd7z7W9J0T
	 for8Mg4mwzckQ3eaL0d18wSg9NOpKYp6YFWL8egIEpThSLRecncbTMp6+g5TbZTf30YTu
	 bTZG/HisCkYxF9lXQCduLDYHvGayacgelCXA5752FyPRSQCyW876Me3LRyYgkEXmdBnEU
	 wA+dexp44emOYEUgshOBD38HZ/yB9u660/sqEYzdekgQLSWU4X66i6vr9eXZv1W7UeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
	b=uSzvDXINM+Ip6OUMhBMRgWh2AgBFB+UxzS/xKGrbRzTgoUvCy3nuaFk/M10SNlsHerzn
	 1mkUrMJFIh5UgdLYW+fwfzMkLlUV2mDrqbEQxRSP0s8ocUtIzEElb4gcLOPg38Cw+5lib
	 LxGIUJqig0FJrigW30seC2yplQFBJGAvKW5NsRjYlzQyhgCJ0plwenXyaYPXUzUuIS3Ne
	 1eIAK7NU/havFgQiy3B8uZebJRxUVU8kER5xlGh/HGBIJbnaxtpCD66Aw50iEPc5Xaf4y
	 VHcGB9/UU6ZS+EqD7dXxrFrtgXYILLVFL3YAgtWHimUmfSrPq8N5yTBp1gnzuqE9O1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x8BNQmU/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7753606A321
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7753606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8BNQmU/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so3391464eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184900; x=1798789700; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
        b=x8BNQmU/4ZO1Uxp9Oh5vA9Us5cunHswBKI0wtQtLPLoz0oF3xylEDDK8Fby2fcTeQf
         sj2n+sd+IXa/Y0QIN1wg34khAffY4AugFikU9i+LgxtDKp1lFS8qpf9Y16RErnO3kYa4
         tOdHgnqG+8dXi41FXShWBm0aL8hU8DwDktXHRuYB3nRne343p5S740DKcremRSy3HSkY
         6poms1szDFHgqMAamkWkygEvqp2We7rumOKTFPfujQYZvNziPU56TToxZXCHT4gGcHUF
         tGkTHkwCwwupoxHS8+z2R7rMYnJTzCqlLh9jHT8GxoLDn9zu9hO5UTIHXtS5hkSLyWWo
         hPrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184900; x=1798789700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
        b=buAeyLG8X3hOXAiENV+ccjI85mCScgmC1CSoO9CQqDqrw+mNVv0riREOeKalyAWaCj
         QfoVp3OeAp/23wRQmZHXp3pclGosJLKF85nZL/SABPaehwIWWzi+jHs/FTEh9voYaWLA
         ZYqcoBOeBLxh1Z9vgceC47+OIp0hWspoTPF41hCYtnP9BM2f2hOmwzF2S60B4PJb73+6
         Hi3kId8wxp2ximlNewpG97mCacWlIIz3WDU0hCs3DqsfGUUD8Z+Yvjh4Dsg1qZex0K97
         n98nx68AobGz1lC5P84fIq5ZtpLKwPr+PCkRP+HC52B8VW+Aluf3mmRTUmENkJd7AwBg
         Rb4A==
X-Forwarded-Encrypted: i=1; AL+hErErgCK0pE07r1yhFYpc92/o6RXyOwp1J3u0smAnxIGDFsIm9E/zhqJqzV0uUsmTt3o+1QhzsAUQl0BZMw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGj3uSmAIGBNSmy8qfCBg2IWwBSgdq65B4kJJJYrberu2fP6vRV
	7MbipYh69dFwjyIWgu1Te3IsEOa1i/CkGbHAwtlmevJjBnBTBROmtxgs
X-Gm-Gg: AZFdTZe86gNaPjjm1BToPTaYpcFyDOjx4l48Ky67vTgNiN0sIiMD4tixh1iGKq+5XIc
	fPn6XTGnyEHxVzkPuGIUg68q/NYc0hSaNrL+ZL1KB3rh19HeDA6RMi4+3MznlXJXd940ZMtjPEv
	hB0XF/Aequ4CCKMfMGJiT8hR6o90oj1NhC/aoKwbS6QwA4yjXm1ChB6ZS0THAg6nWdUSHHab+DR
	OevPavD5/QyZzW8HpdjxjzFzDG/xS6ED3Gve1joIYjItKuodyb27gW3+7aJOSExRoTQGaz2IZmH
	4/LnpDQs24d5iO7W5g6Bh39rQtPGOL/Hq5iL9YhT3kK9YK0RBb39mGgKV9S90VaUx6eZ5Xbl3no
	rx3v4uWSDe/BZMSCXEbEjaAkkXUTXCoWu4Wm9Z4xa6UwHnO8LeyKS+j5Jc42nItVVK76UvWRkc9
	Ap14dBZm3UwTqoxxlPkILfDM1rhXXT8qQPErPMv7x91MvyT2pG7jjtlDPXEFHyjjhvtuSLGJ5lO
	e751nObv55TBwt6K4840o+kg3/gxVMqu6GnynkDfTK5rk8Jsgm3vrlfBsLwEk0LAHV2q8LfMZHn
	WwPQZ4ZCExyrgdMwZpAVqHchuNCLQpQqP685xLg5iKNNXg==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr17868692eec.7.1798184900136;
        Thu, 24 Dec 2026 23:48:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:19 -0800 (PST)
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
Subject: [PATCH 6/7] media: cadence: csi2rx: move remove() after the PM callbacks
Date: Fri, 25 Dec 2026 14:47:48 +0700
Message-Id: <20261225074749.299670-7-congnt264@gmail.com>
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

Move csi2rx_remove() below the runtime PM callbacks so that the next
patch can call csi2rx_runtime_suspend() from it without a forward
declaration.

No functional change intended.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/cadence/cdns-csi2rx.c | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index de7cce76397a..733ee3da8333 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -1020,19 +1020,6 @@ static int csi2rx_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static void csi2rx_remove(struct platform_device *pdev)
-{
-	struct csi2rx_priv *csi2rx = platform_get_drvdata(pdev);
-
-	v4l2_async_nf_unregister(&csi2rx->notifier);
-	v4l2_async_nf_cleanup(&csi2rx->notifier);
-	v4l2_async_unregister_subdev(&csi2rx->subdev);
-	v4l2_subdev_cleanup(&csi2rx->subdev);
-	media_entity_cleanup(&csi2rx->subdev.entity);
-	pm_runtime_disable(csi2rx->dev);
-	kfree(csi2rx);
-}
-
 static int csi2rx_runtime_suspend(struct device *dev)
 {
 	struct csi2rx_priv *csi2rx = dev_get_drvdata(dev);
@@ -1095,6 +1082,19 @@ static const struct dev_pm_ops csi2rx_pm_ops = {
 	RUNTIME_PM_OPS(csi2rx_runtime_suspend, csi2rx_runtime_resume, NULL)
 };
 
+static void csi2rx_remove(struct platform_device *pdev)
+{
+	struct csi2rx_priv *csi2rx = platform_get_drvdata(pdev);
+
+	v4l2_async_nf_unregister(&csi2rx->notifier);
+	v4l2_async_nf_cleanup(&csi2rx->notifier);
+	v4l2_async_unregister_subdev(&csi2rx->subdev);
+	v4l2_subdev_cleanup(&csi2rx->subdev);
+	media_entity_cleanup(&csi2rx->subdev.entity);
+	pm_runtime_disable(csi2rx->dev);
+	kfree(csi2rx);
+}
+
 static const struct of_device_id csi2rx_of_table[] = {
 	{ .compatible = "starfive,jh7110-csi2rx" },
 	{ .compatible = "cdns,csi2rx" },
-- 
2.25.1


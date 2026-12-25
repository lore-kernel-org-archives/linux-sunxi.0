Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184886;
	b=2OTBBR1ewe9zWzcROrNoUgKF6NsEb8Cinrm0snTDIxaZY95ZL2Akcnp+tG/LbRVosPk0
	 V2hBUUvZU60DbhW0BgYFyru5PTIm4SHfO4/Ixf63PfpsehQXGbkZtbi64eQcx79RjK+be
	 uvo/pXRuZWeF3nEmvjEpQHIDQf6qSxQd9XwYTetYdksJ3yxjWK8v7Kf8nwxI4R+C1fzZO
	 d0wzbHihk9kG9HDKjhcQ+s7vkT+ziAjJgDToF5GO+BiWWVn4bHirlOQ91k5RfK7U6x2tb
	 zHgCmibqzsq6Ydew6fdNWyQpATf7CTnlGkIrVVDg08wAVim4+Ng4DUyGCINF/eHN4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
	b=zuGfLkwdXou6CMDGsTCVp8ngNn8NmA6KDs5k208I/80Zm/+XiSR+I1qX3BXM0V3iD52l
	 JEv2SCh7KBxOjoVTg2dAzTbj44XaKuLjrM4VKiiyWbA3YR8nCF0VNYvkc6fMvDHc7wXVP
	 mdIhS7+QW9jXZsLxHkx8nox238DxZKztZXNf2KvCIK2B6oBFqD64ccHC8vpIQHmByTd8g
	 fIENxcSB/8dmV2rhHbCMm+UytoNlRLsLroBRbRgTt3L9J7EA8t2pyFU9X8vKMF1YnLeN1
	 SXNDGCcRQm8N6514OrKdNCgUbD2vHiu1YvzJarzp9zWOYEO6yVhrhoKuvM1dMYoJOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cannHqH0;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1030E606A324
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1030E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cannHqH0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5709578eec.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184885; x=1798789685; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
        b=cannHqH0StkDSQWql/yZLauynf2Se5i9tFKlS+IrmXoPni0ZRusnWz8u+sMTW6X8uP
         eDgax891U8TidAZYEr3m2jjO507bYr5Fj5tQXm+ygTtCoJg2gWxwW8Jq0mZiGvwAV8/y
         2YUYlijq/UFGBcrW0YEm/wsVUtGKhjaQoTQDFMhhmGflDsc8Hxbp3tUGYHvnOgAvCMcC
         Cv0fdOdjHXv13fYoWACgTmu/8HTVNr9jyZU7WSMd9gEBT30VtA2hEgsXysr2bwvB/KUu
         wGnF9rI7tjZ/gCNN7hlzDSy9iJjoam+ldJigwR9hcoxTDdstyfEElvxWW+dzujPgmJnR
         2Ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184885; x=1798789685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
        b=VLVu6RKZMPYHDMK4UdXXbHLLC4YuqSghtu/4jmusxRtDCkCSrETFPrLaXBqnfwjTKU
         smTAi+Sn/upc4pqvoN6HCLqYrnThllehV5E2aLineXrjSJBcdsiEh18ZBywExZT8tdvn
         pbV0gSmQxxTBAsuSZpZv4ODXuI/JQZWa1nh02Ca89IvLMzO4XKkMPUUCwBVahqYbGnW/
         UitSaxpLdD/sOnCCsoWJkyNhS897Rj0TuW1hW9Mh9DRX6jFgbaXn3MDHDZIYbcFPqVtN
         Lqmb+TWQVZxHR+ZALXli4lzEp9zylxzJWODcz0TrZFFnXEUvv59EEyIZh09h5mZf1KAK
         WAMw==
X-Forwarded-Encrypted: i=1; AL+hErGC/P343rfKBlQwmvbZ6sXs4nw71vZwNGyL1Rd9CtjBR3XOSmk1WO5bq7It+tJwqVG29M3UApqSTGBtGA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzlyhUuKkkiV9uA3qfFhu8cuzgkfq5rKpSdZr0l8Rw7m2HFvKz
	lRQMRpxWsKVksSZu0jz63F5Scal/3e63myRMF739hfyro6PD5aGEOZCNNMByC3As
X-Gm-Gg: AZFdTZe94VRCN+FRXA0CVYXqauFOC8TPEpTEX8LXoScPi3SZjMa0ko9MobXdupsVjsr
	aPYFfafJwTJN41GjFr9Ddxh1CXr/MJjSpjJSiPz2F4+u6qOhMKw12axMHfvXIqA0C0j/V367SR/
	oxmtb+kS4e0s98HHWtN0Qg+sG3VXn4kZFKweOPhxn4oGOpM46dZ10ElsLR32KB212TSq38Q0JBV
	jcLrsXa3vtWAlqlDEDHhswNLKa2DyCdibiY0jQGf3NClADkigAsq/J01t/TfSwwbajRYAzxTTSc
	pFLyFTdhxvb0Gtakc39+jTMv9bdSdGMgyx7yTKwl29PGO6eRU/UkENl0rUQJER7/JJYjFrCy8j8
	OV1eEztJD/1kRUlhoafn2fsfEMv/o7LaFBe3tjU+ZLzt/qay8dbNg1QBoz8K0hwPaKavuPcjK/6
	uyWlCupTGFW8/qgBZu+66S9N6fzPVKohmghqYWz7pMwGB+Q7QlXbL4m6zHkF/aZ5OLXXlEFHCfN
	VqXGaOFiwbieHAaY/md01ONBIFYOZLeq5hVm9vALizY5+to8vzeupaH9nesnWQy3nwBUaxcAOOz
	/ysQcjgwODyKUjM01tUiUaC7hUVBmxRFLh3gqrdVoVfB8g==
X-Received: by 2002:a05:7300:6ca8:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38b278840cemr14819870eec.15.1798184885214;
        Thu, 24 Dec 2026 23:48:05 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:04 -0800 (PST)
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
Subject: [PATCH 2/7] media: stm32: csi: power off on remove
Date: Fri, 25 Dec 2026 14:47:44 +0700
Message-Id: <20261225074749.299670-3-congnt264@gmail.com>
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

stm32_csi_remove() disables runtime PM without powering the controller
off if it is still runtime active. pm_runtime_disable() does not invoke
the runtime suspend callback, so the bulk clocks and the supplies
enabled in stm32_csi_runtime_resume() can stay enabled after the driver
is removed.

If the device is not already runtime suspended, call
stm32_csi_runtime_suspend() and mark the runtime PM state as suspended.

Fixes: dcb0f4c16be5 ("media: stm32: csi: addition of the STM32 CSI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/st/stm32/stm32-csi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index a03de0da306f..79839e0da643 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1126,6 +1126,11 @@ static void stm32_csi_remove(struct platform_device *pdev)
 	v4l2_async_unregister_subdev(&csidev->sd);
 
 	pm_runtime_disable(&pdev->dev);
+
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
+		stm32_csi_runtime_suspend(&pdev->dev);
+		pm_runtime_set_suspended(&pdev->dev);
+	}
 }
 
 static struct platform_driver stm32_csi_driver = {
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318203;
	b=Tf9K/vhi72gO50hZBfxU0OCDmzsSwLck/49RbifZ7Pdkh/uJcEMIjxkAjKKstAbhmknI
	 Jr8ve6cDT8kK+2iYdDDe/kIzTSERrANrP53QRlODTolFpE49zrPMiU/89BHiEtnC8/2eT
	 mgiFcN7su0d3vd8IrUFFw7Wj4OewIsuonrVBDak7eJZV5fje2BDnfM2RJKoZ2Zx6tYzWN
	 leSBzKtx7j2NWwlyN86QmvuL/KFRPVKD/ImWXKwbv8P1TA//CNGodDvGGmzz9CGbSChOD
	 ulFgmUa/gjkm+4y0LXOj7fnNk4OkJOw8TjKh8asYvTVpBNbcLik25luOszAtVjAc6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9JyOfV7nB8iT2OrULnvWpZgKw5TBg31+IihyauEKbb8=;
	b=iUzxlcRh41yvPf4UZBh0Lyv0G8VKyU6MPXKgsUKfs2tQ430itQEAdak0PH4eUQfsakWP
	 sW6ANFApl2mFgEpIypvaBK7DOtIR4U75jmqdapIoo8P+blfmIwnYaya8ZG4y0wBsFoYLP
	 gKuIymRHrDRe1UwR93A56sVsUmiLIRuuf5H3/ZDyGAN1/KWmNDmpj+5bN2FiCmvOjFzHA
	 Wx8JrKG8PY4EkUJdPZxuUP8CFQnuFFkJ08EUVB+RLL+r2hPNOVa4neXUPN+wIGpQLdk0t
	 01pj/UL3vvYyjeKik7LOTMV75jrFxwlkFX/R4vSIHGt3B9jS8t4cjRctdUFCjGU84Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nr+yGaiH;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E82606A690
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 17:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E82606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nr+yGaiH
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso21371344eec.0
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 09:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318201; x=1796923001; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JyOfV7nB8iT2OrULnvWpZgKw5TBg31+IihyauEKbb8=;
        b=Nr+yGaiH6WM/t2C0hLgugY234S+lWNZNCTjs9TpKSel4aN78gOMWzKaf1l3pWkZI+a
         By+WueiQNJqQZzPFiVjSN88CTxyo38f1FM7HaaCcwo0xqulwqMMl0vXReuczTNWKMkJp
         aX3BWguZI53LV8Uk+wn5Lqv5GlFn9H4oH0bvrNAk7vWQJZDtsMHnyOg5tg0EM6tLZ399
         +Os+HXkLsK4Nnt/imWJZRJ3PzM3sVZX6LzrwNSSLeHteT/bngKJYAgzVz47KyjKtuCIK
         6q7R3AtJufG87WzDAPamELiGQw1skyE5CsD9JIsM0bmiIoDUi/FGv/BMK87F89Acuahh
         tDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318201; x=1796923001;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JyOfV7nB8iT2OrULnvWpZgKw5TBg31+IihyauEKbb8=;
        b=GoMyZx9wELJGP+kWr4hF1aTgnDV4OgLa+gpQ5DEV1pj7J6XLRarZmNOzGBcYYayPJR
         u8/FEPSW7squ3NuSYc09kWhQmHOGrVnLpqQy5CM7KoeJTq9/vBeci9B38CsvEGQKxwXR
         ddd77PD7TUslH6D5xPv1XfjClFh6khVtkgLQ5rRH34nbJKFwbip1+8mEttLaLThwzkL7
         vBUuMX4xM3InLrrHL+vAvbc77+WKqTSpd8GmGCr/MtnioRHqFqk24khnHRdL+qOV9D/z
         wcsEcUrA0lPwwU1bmwkFyEvFcwdpEucyCN0bhMcyLVAzx5qOmoc7jkuTd7fWDjoCtxml
         wGSQ==
X-Forwarded-Encrypted: i=1; AL+hErEdAsXz/N05LzvKgvlqooAd8Cx2CkE4v1/5Vbh61CEg8gz007/edrTW5CTfQQo6hMTKdKjF3y6sSEkbUQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/VagPXSAs4Dv7pIDK4KYik1DPp4Er1uqjts0e7tRAa234bLgbU
	XUUuo0OVgniaGqg/5znAMf9r5TpmC1+Jp+q3G/a3LXZKrC5+mSWWMRKsSLqdBFTIyfz8bSjeZ1S
	IppcV1KidfA==
X-Received: from dycnn11.prod.google.com ([2002:a05:7301:140b:b0:386:33c7:a7cb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6908:b0:381:1926:dba3
 with SMTP id 5a478bee46e88-3856983c0ccmr36340898eec.0.1796318201003; Thu, 03
 Dec 2026 09:16:41 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:47 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-6-irogers@google.com>
Subject: [PATCH 5/5] media: sunxi: a83t-mipi-csi2: Set .owner = THIS_MODULE in phy_ops
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Paul Kocialkowski <paul.kocialkowski@bootlin.com>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). sun8i-a83t-mipi-csi2 can be built as a
module (CONFIG_VIDEO_SUN8I_A83T_MIPI_CSI2), so omitting .owner leaves
phy->ops->owner NULL.

Set .owner = THIS_MODULE in sun8i_a83t_dphy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 576d196c522b ("media: sunxi: Add support for the A83T MIPI CSI-2 controller")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c
index 24bbcc85013d..b14982df5f25 100644
--- a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c
+++ b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c
@@ -47,6 +47,7 @@ static const struct phy_ops sun8i_a83t_dphy_ops = {
 	.configure	= sun8i_a83t_dphy_configure,
 	.power_on	= sun8i_a83t_dphy_power_on,
 	.power_off	= sun8i_a83t_dphy_power_off,
+	.owner		= THIS_MODULE,
 };
 
 int sun8i_a83t_dphy_register(struct sun8i_a83t_mipi_csi2_device *csi2_dev)
-- 
2.56.1.839.g22a8290db9-goog


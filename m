Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246928;
	b=TInMnXb0prZQiDrwEPeHcnD+rCjfgWDCu5CKy1mRmz25AzRQ6ylihQ0GB/m5HR5teQT8
	 1mkAgA/23dRAXznapqJLFZHkCsJ7Mv1uNAf23kmd8vqIPTgfZ9jCvb0dy7Eurwjwc2C8z
	 tpfZ40hmrmWYLrywoARfUhOrz6bmZRXmZHgxZUp+hU2qz6gLZ0OYnw3HF5is79npySyM8
	 zjCQNd6UrbJ5F+RoTWrSJitwJu12IoggkHubp4slOHsUv24Hwl+O5GzhvnMfv1oDL/w73
	 LID3ePecCx/ZxdIVzKtHYBlZgX1MDw3/7fuCzdBwAcIBtVusL3NDAkPcu19PyNh5eZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
	b=G9L0ObBDEyPuHcehj5C01eO/Z/v1MRB63it/ADy+xl4HA3PaH3imrR8V6nk21ZZr1BmY
	 2+iceuN0Zug5/7cau+AO3i7Y+c10uukS5JW22A/qxqwbIxtvC6OkyEhiGNrgTtWpw+cn9
	 3e5hXX39818nuSITlMyM9LbS61ppQDnD5zxUOm62JQSQJm/pe0P0QZYziCjVV773vp5Rr
	 CdcwlLvGY4ozFk/sI+t06jIOHOpWLFaVOlhYFweH7SZ1agoS50TgseNKS2RFjAeoADDUF
	 w0x99oDXPxmwqWv3iS8DoyTGNaWU2BNdcIrAURNFbFqTG2xCH9f87/XRrXybeiCwNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+9MhTBW;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CBF606A32C
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 21:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CBF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+9MhTBW
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso97844435e9.1
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 13:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246926; x=1796851726; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
        b=p+9MhTBWrr9eiRKF3XgD6RktNbnnro+PjD/yyaMJZGND3IJC7NkVPsG7zq00xq2bsP
         ynIz8ii/8RDokMJEVvph0Jrni4topsyl/zYl8eOZC6G2/YNOsB2L6nziPSWJwVhV2Y3T
         cx8I4TpXqVkh8bFjrZ1JZ3IyQjxRtmiJuvZngpan0T3Y/0/YDV8Kg/4ODR4zSYhUMqiF
         1GPrbFNDFIHNuJh59uZsPelSd5jA6Xq+iAvSYS0lph5CbmEw3YFKgws0ejZVdQouskNY
         fLOQlFA7g8i21JkyFw7tiHb13XaM9jmteISvyudzu4aycWVi+kMu8RBedWaqtvjIY0hu
         APvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246926; x=1796851726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
        b=R6mCGupbu2wMDAW+p0MXY5Plk2z6mdpVGoQbTwaI+KmkOFnTg/AO7Fa0U/0/UTYWwV
         pK4UIqZHWFw3hmL9nM74aSvuGB4KjoQnLWRO3mWkFHNbBoZeNXT7MHUNYcKbpFFiu23v
         xphxpeTVr2B6/2H5ryNFvXUjF82WBcIQgRv/ORM+GQSO3ECuxmxbS98H+dP2aybnpnyG
         mlWcQ0CzCh0k0157uHPtgxuU08HsCtSDoN9Z/AaJvkJ312p4uIjnYGvUThNXCZRRGeDG
         34Xgf7VDiCWcs0OLTYOAAjFq3N1mjn/oG4BgahLbvEQ4y/QdyziclULeGgGcdgjzQtON
         Jc3Q==
X-Forwarded-Encrypted: i=1; AL+hErG1ZMrRuDah/uKCNkH1+93+oUdy2zer0wlmJRHTgjt3e6f4nff3t2Hbx/8wLjGEztTS7aeF9i9xlwyVsQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z93XK9CMpvmHuf9WTEppbaFLA7i5pEF2+RdJr6d2x+ExxmLN1TZ
	gEVSr8/F6ph+h4YyTZBZl9tZIThf4C51bumMPdIS6am6Sp9wwzjw/nvZ
X-Gm-Gg: AZFdTZfYlMCdvgFDGMNAB4aK7cqR4DITeXLTQRlElL6+nWaf0Gg8UZKfGmj6/jQIU9B
	S6gLXNidv2m8kQ/1yKOpnIh2BEHxj1xLTAzoMbJOtWyuX2MeI5nv9yn4FIPsrYjTJoU6JN4gzCT
	R+QBAIOlNnKUGIf6QInXBUGLES/S+Te4UhtS0SUBCgRHOzdEFswnKDTY300XFaKmNvXlAT+u/Zd
	npIijascpMFlwgcRcutr1icMQElLyLfcILqDS7HvWjeC4DYz5zQB1OrJvpwh3kngqCd9UfdNgBQ
	dFpd/6oMiz2Lz4n93eAv3Fmpjduox/fCTeN8RDzy3y2Rr8UzfRmnqTr6sH2RVAyfs02lKg/hfy1
	y69gftSr2b/wvFx4BjIvpZaXZ9wuff9yuSKQrGOco94eDzi8xcgrGd+QtogASF65hdriKODMVbB
	saLd6m37MKwzFJZvW1+4GSuDNNCVyRelzAW/T3vFy98AZoB/Kstq5KCZaADTYe3aukVG1dAj7h5
	qZctbSTG6+HQSw4H/tlk47WoLwNMh36OS3ul28W73yF5L0Pc64vxTScNah7/CNe0EAYazLAQ8fX
	6Iw2rG7ZPPnzXupweOUjoFeYzyoB9GL/Txwe/P3d5Tl7Nr8S/DpTUzLZl3MlIVrVjZa8B6LzGZe
	McK956ULlr7gxAu3TsLX6Glr6CUy5wtbX4nXCYsaBZeuVnSA5VNuThXGhE58xZzwRMTVsgXjHi8
	Ktym/miXv8Emmj
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bb888130cfmr933938955e9.18.1796246926108;
        Wed, 02 Dec 2026 13:28:46 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm16659225e9.13.2026.12.02.13.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:45 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the panel node
Date: Wed,  2 Dec 2026 22:28:42 +0100
Message-ID: <20261202212844.3032693-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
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

Hi,

Gentle ping on this one, sent a month ago. It still applies as is on
today's drm-misc-next.

Thanks,
Romain

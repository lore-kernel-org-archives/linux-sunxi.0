Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027932;
	b=Kx45JHwqylf8SpAj3SUuEjt1bAWW3hmn9x2cJ6/qZEvz7ywMmZGs4nmmasDGSPxSQ3W5
	 xIb+cs0mzz4OwS8ZIvN9zVqv/hj+bs5eYAfApoGzKteybwR5ZaSFVHBRXeiK8a45+vNqx
	 BJi4iImdaBxtAydL/CbbRo0SYjNlbHWc14518NY2hqlNev8guHjbLd2b1Wfmokuzx6Fct
	 HKna5Yntjsif402ydpmoDAL21WrMJ++RrXpRwdLJFaO19gXrfKYwwK7NsgimaDElrhzNP
	 XrSrCDNtLkNUsapk4D+xezDD/c4cD4S81SBiQNbI+Qvyk8ptvIiAdwXmZjlYfc0kVmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
	b=hTLd9ivREzBIWfs/aqBOAEkuExWlo05ksLUO9T9Pnz6f4Jq6fjmJyNiprNBiXy8owv7J
	 9YlezV32Gxp+CopdEBthiu2w+axJXdix/hCZ379xx5XhCntQ3KlHzbx0wZ08kfNKQ4tqK
	 UppBhAsAW00/Ks9BPE23HBEfjtyFgAdZH2b7bI6Y/5PWoOnItXhre09Nte9BAEH5bx4qz
	 BSxMxW7xcMU8FRemBdTUT3f6pLUWelmRbAHkjE/+147dHjNSWugzTVS4ui/WmzbTyc6AS
	 3/Bl/I8o5dASOGfuEQnojZCr1EMQ940lB9jUAZTk7bp/FeOWLX4KOKCOmPsf6o3Bo4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a2INhbV8;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABE2606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EABE2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a2INhbV8
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4895806a91.3
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027931; x=1796632731; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=a2INhbV80dQEsYqasEztc3vMzGWhX5hoC+pGzo+8h60Xkq+MPOkioFG6jhgpBvUN93
         WHcaSzrffFbOSaTCHKNR94w9pQdB11Cye+OGG0SjlKypVND68SramJGCopTrHrFUNQ9K
         BooeTIBZJTA3xmKg0nOwAAywhi0GVfGwII8Mo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027931; x=1796632731;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=TWEjM7IAnlhf+TbMM1qFTXni95MFAohKCv7kY07ehCA/v1lmcfk795hESfuSZf3WDD
         aPCd6Yfgbeh/74u0jQ/Bt+Bw0rSo3eVznwpUOYCCfS5dTvgLsSD7gmYcoEZAn1iFfBzK
         geFPonbPPevE8H+raEslOg90zTUGW6uxvrTtYOEr7XZG+/GUp4pGVkIrm8s0N+ptjgn3
         Djbww9iaugCZ+9srjyw0FrwalIykZ1BZm/5w7MmBaK0rs1Fj+rXCHAUkIY1dQh6W/PXT
         YJyyPvV4cpOyQlLarveYHg2fZdyGkCGFLJ3nk91uztyC9uOQQWY98wtnDEa2cCd2dEMd
         zVOQ==
X-Forwarded-Encrypted: i=1; AL+hErHKlLzcUm1R5EmCJD0AsaGi3edpqblpfpme4qPHAJaqKB0ByvcOB8swwU9WvKOdBEfXJqqo+8y/t68kuA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8S5LfZ7p5X9JhcF6ahrVuHNLkTtoftwWerqRmlJVN+YTPBKvzC
	aquiZxXDHLE/DESF9r8azgGdrbOKHMsrScWcWM+rfc9b7oS4RsxbM00GUs86bRcEkQ==
X-Gm-Gg: AZFdTZdjbqCc1x7+6qjw43cjFCGWgc0yMb5JREiTgwPCXbtlSPKbUS+30ytIyPRA2Hy
	cYiTCTc/rkfpq7p4FxWA/TJ9EWTQ2wvahwXTS4F8skUlk2KN3WpuiNvUBbkOmnDfygCN+1ICSYT
	1b3GM+9LJsHbadIniPJWobc9688sgX0eVtQ3JK/31h8gRCRqkcQ8bGzJC2tcs0n5+deALSxAk2x
	/yKqC+EiEsHtC2leNBZs3ZqO5krlOmsfFxBtepp/9K8xacVJlrBJMBLaxgeaqNE6wwwZNdES86d
	Nf0SWjueFRRvijbFoIYCXVkO+fo5yxtlpYInXHzf72YeA6VyNlXV78xesgHPAzZXDsbzcCCFJeN
	5MtSKXoCAfFqE5A10iOH3FXCRDjAHZ/4VMbStfwWlbFWBAcmZEewNZV09WVTXiuVz3U+jJmo2Bj
	PsakbC+6K1eKTP/xSRS5RTIgwUchchXSExf1U4XTwyN11LLtAwwZHI+7t6vTWdKcrhzObT33OUT
	XDINffEG+vc+gN4D2ZEL0nJOBfW1rUlggS5HCp/4ZDFaHYIn5PgWXZ/d0evq9U4J4AaOw2TxrFA
	w7gW5n1rNzukTkjXLRsmMQSngFbOJ2e1tUVNVZ7DyRS3XLyXXfxH2iWdJfM=
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b41c8dd1a2mr32187751a91.15.1796027931344;
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cea770asm17852585a12.3.2026.11.30.00.38.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liu Ying <victor.liu@nxp.com>, 
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Chen-Yu Tsai <wenst@chromium.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-sunxi@lists.linux.dev, imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126071314.253890-1-wenst@chromium.org>
References: <20261126071314.253890-1-wenst@chromium.org>
Subject: Re: (subset) [PATCH RFT v4 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792598.2912928.2659530476666190290.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:45 +0800
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Thu, 26 Nov 2026 15:12:48 +0800, Chen-Yu Tsai wrote:
> This is v4 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v3:
> - Expanded drm_fb_dma_get_gem_clipped_addr() kernel-doc to explain clipping
>   and added an inline comment highlighting the clipped source coordinates
>   (Thomas)
> - Collected Reviewed-by tags on patches 1-3 and Tested-by on patch 3
>   (Thomas, Jernej)
> - Link to v3: https://lore.kernel.org/all/20261124074041.115251-1-wenst@chromium.org/
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>


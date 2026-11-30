Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027932;
	b=DQLv6uU7uIWj2it31gvfJGK/YVDSc/3TH1k26xNFsJ+bKEM5No0hVjtoOs1s6B3upb05
	 s9gqX3MUr8QKjqf+p/fGC80WvG0nwuiM8EAIVtG2HgYdZdCPCKl9Gfx1/m2z5SGax2dCY
	 0Csj+xqqPPxn7+ld4tVvMMJC60alEQFSdf37GF00n5cLuggw0nOaPob0/2p2Jsr6ttgtj
	 +uDMprq6ixVhGWtKEbhjMhWsqpPLzkbj+uvL/RRCaqcqbNx9HgURfE91eoEJ/Wc1X3rv7
	 k1AiLeUskFQXtfad/X7XQMcQODzzrmaFAIx/0QwsZd3qwX8tjK+4NMTsaTOUNNqyFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
	b=FbatR1trvbDLxw/KFz9Jk9JGcj2+zkeMmi5Tdf0xhUIIEUx+tTj00RTM97sWinwjxkCb
	 vqcmFcYFpncCqPjWhh+MprT0QCFfHksNMxP6kOsBoDX2nR4q/PuQzT8MYkTtI4cxD85oX
	 vG7LYT31eH1MHiotElN6+ZNnhebuqXm8MFczJCliDHBd1nu8Sut/7/IMjSIk8k7pKoZxe
	 6RboKXyNc3/mjsqedcGo9yj0Ru9ZGwIrBAXDY5ygFVHstSYpzVhAja93egEzDqNV+6DqZ
	 uL74ZqALcShhdR+VMSoryvby+kQ/CJt4jEIWZRyQVGiWQx2jPm8eucI1kUphbnAvHTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9E8606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 08:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9E8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so2469104a91.3
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027925; x=1796632725; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=lZ+5HC1y0nd39/JeGNkIXo7XvuVas81ji3pYHN2A4ZSD00MdW8HesKG3uMHi5xscrY
         r6Wu9KjQHuhuFydv4O2UFIt+KHZtN+XVQXLNJVQzSHqTJQQkNSJ/cI99dJhl1bhCc9TN
         TqWaG5t8+KV+GfnpAAFHFmnCmPM/PfMYfAwj0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027925; x=1796632725;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=nBSMBPcvfW4kAp5UC68aenztV4uSs/uMZ3mnE55vX7HO7DL3BAyNgL4lxJo/3dvOvf
         W13ABw0a4oIkJ/aDQna/GxOIRkxDQRG0Ras+xAibn6Ls8HK9rZNMoz86N/mINzNBd0R9
         0gAfgTUNdsG9owrcaBToN16+PfjkqOO1jHJhedr7V9y+iNDeDiA8U58lnLtFjE3lxoi2
         59+ZGGv5JZvjdym2R3z0Z0srYb89dhvA4rQiPdo4gcSVL8R/68nxNyFaWFgCudjldoda
         GO3qa0nmQmZPrcskKKyTg32wP5mHDADmdlvKdnvzi/wPtundi7H7Q2k0D4sU86j0Pc4Q
         KB2Q==
X-Forwarded-Encrypted: i=1; AL+hErF+l+wKeHKStXv3RzptPLGM0srWwsniup3V9gxiTjTDxkoD/d3T7yGhqCLpkUxkXBuPMSeXUkRpt7CHQA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/k8+OLDl9q9athO+103yZ32sEdyXQhIlnejtLoTOtu4wnc5H+Y
	yxXrvdSZ7INtr43WQESp9hsuUSbHJiO3AoaZ9uNIXfDmy+FaJB+Z0msIGEgWrnWxIw==
X-Gm-Gg: AZFdTZfyuXnxTM916Y1Q2QNv5PIv8aPAswC3vW3z1P5G5Fel9aXKmd9yE1bAS39saKq
	U18mi7Mq+G3YUAZ4kb5ezCiAigor7zluZqKru7H1DFKb2B3cCcZVcHg4N3F0pYs2SM+qCEgU3pd
	zrITC2B56i/gE3ojkz1yhZfZvuO+QzcMuYndAgfB9+eqTLHM3HaxAcnQ5mH4TN3ZUGrJ3yIqvIE
	csECtH0pwUZmE4YkwKQjr2tUMzGhM9sJOHKgn7C9UQKuRVUghAx7SfKyEKU4fgrgKs6Krg7xFBt
	oM44mRFm52Bjs4bih9Nz/Yo5Ec7LSa1AYSI9rnz/gGik2Et2I+WJxI4JhlRwfwkvSd7eiA9no76
	nWPwGIRH/M+jlska2cjckyYN/xMYRVcKjKhEKyWMPkVJ/p83SWfEStBq6YqPDS6txIv8ZYuMofk
	gZ2FeMUxtOIN3668iN0vyanAnzUjM+4KoT32iykf1CrX3Eo6oucpGrj+H2KXExoPayT6kwsl7pD
	iROZeXnv1brwmszV6TyMUVNeTY6EQYZLHw4pza2tE2AOGccWDHueoa27swJcVKmCvSE3Y9TE+gD
	sBKhggcEpW+oxSsdRu3iH//axodUJVKYERqFoUYYmht1IfD4dM6yG+CFNUM=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr32150891a91.13.1796027925630;
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cfebdbasm17436353a12.13.2026.11.30.00.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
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
In-Reply-To: <20260916033327.3054126-1-wenst@chromium.org>
References: <20260916033327.3054126-1-wenst@chromium.org>
Subject: Re: [PATCH RFT v2 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792025.2912928.9665601046842881869.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:40 +0800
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

On Wed, 16 Sep 2026 11:33:21 +0800, Chen-Yu Tsai wrote:
> This is v2 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v1:
> - Add and use new drm_framebuffer_get_block_offset() helper (Thomas)
> 
> 
> This series adds a helper to retrieve the buffer starting address of a
> "clipped" framebuffer. This contrasts with drm_fb_dma_get_gem_addr(),
> which gives the address of the full buffer.
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a
[4/5] drm/imx/dc: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)
[5/5] drm/imx/dcss: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>


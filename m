Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986220;
	b=olEGxZq4NwbJJzEsZk3/SFFmho904xW+vjNLxHfOqypw2KU2NWbib1WUmF8IV5bZ1NVj
	 2sb2SU2G6qS25V/BchqVSENZZJXF9X6TZAXlNdusk+tioQuHOAkufkGLnExtRKSda6Vk5
	 NyIv9+6oAA5quuEOa7zDb66zIn9gxyIbGuZolTdt/2VY3zjVr1822rDqZd94QBl5woO1Z
	 Z5PdNu1NSJslQgs1JAb7XnVRc2T/Cm38ESwnx5d1G7qIp2K4NtuZs3KrG6lwWYN23+DPF
	 CbHSK2R0PWMR/tl/GTX3VcIXOfXs7697vu5onKWgLFSQEM+HYaVsVJIan+qbQRPVaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PRSmgOuZ3JDOnDt3mA2Z+IEsYB+DP9AEAedvQT2Y32I=;
	b=jUhOiAzC70775sX3YExoW+F1cFr0XMPDVasMYHAPM4VMwlIeq6yJ9S/ipQVe0cD44ieX
	 v9Dzwzk/b42Epez2/rzgIvCRxeCtkAnWRlppXUXJfRmvrE2QoC8Nuse1mNz+nWIRMvSu/
	 BNFwlTW/NnEcMdDcHGdZ6lIoqaRFjLxTWhneym0O1fmzFWuVDtghvP8xNwjdFm8ZR12SA
	 gCu5lPG2zR1G5PkqQRPXzLOCiXatPPFVSS1pv2XXtUAcNeLQV5YL2Qgd2nOTigKBVp1to
	 Uf+aRREO4Sps4TqMo47ihFSkzGdnlZ08Z/6BgINtxjK+HSm0VaRn1TcGmmKZ9QxUhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th6MWJzF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9BD606A333
	for <linux-sunxi@lists.linux.dev>; Wed, 23 Dec 2026 00:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th6MWJzF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3D61F000D9;
	Wed, 23 Dec 2026 00:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986220;
	bh=PRSmgOuZ3JDOnDt3mA2Z+IEsYB+DP9AEAedvQT2Y32I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Th6MWJzFp60SDiMkRNn+kcNcBsdfLxrp3faHNe5ihIIBd3+uNT+Fm/ArsP3iorsTZ
	 ldsqet6VJWFBjiMWKFXJq8Nb1WZSY41fYf8UBXakjZBUoO8A/OowN76dlAYCEF85Gn
	 au64FpxGlhHS98G2HxVpGNz2zQD06JA+umKDiTQcyT0JbhYpyr+4Oq+E2eGEnuOv7f
	 17DkCSRE4HPt/SLuPgCP/Ler46OlbKcLfZFgu44ddKfAw+jNa30rsQ+D7vvNcnclwW
	 eceY6bISSufoqUEUvsRyy6nrXE6A3oTsYPbjwcOK3gW9i+3xOq1J9lJzMxbEuaTDYD
	 o5iazpJ+k9xEw==
Message-ID: <sashiko-outbox-285206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: cedrus: align linear YUV output stride to 64
 bytes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>
Cc: linux-sunxi@lists.linux.dev, media-ci@linuxtv.org
In-Reply-To: <20261223002724.1901229-1-hsyysy@163.com>
References: <20261223002724.1901229-1-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 00:36:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: cedrus: missing Fixes trailer for linear YUV stride bug
  fix
--

commit e1e9fead9861b77abc703ed53a74969876c9e800
Author: Yang Siyuan <hsyysy@163.com>

> media: cedrus: align linear YUV output stride to 64 bytes
>
> On H616, a 720-pixel-wide H.264 stream decodes I-frames correctly but
> P/B frames are corrupted with the current 16-byte aligned stride, while
> widths that are already 32-byte aligned (704, 736, 768) work.
>
> Align the linear NV12/NV21/YUV420/YVU420 stride to 64 bytes in
> cedrus_prepare_format().  cedrus_dst_format_set() now uses the
> negotiated bytesperline for the chroma plane size and stride registers,
> so the hardware configuration always matches the buffer layout.
>
> Tested on RG35XX-SP (H616): 720x480, 720x540 and 720x544 H.264 P/B now
> match software decode 60/60; 640x480, 704x480, 736x480, 768x480 and
> 1280x720 are unchanged.
>
> AI assistance: the code change and commit message were drafted with
> the help of an AI coding assistant (Claude), then reviewed and edited
> by the submitter.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
This fixes a bug in the linear YUV output stride alignment originally
introduced in cedrus_prepare_format() and cedrus_dst_format_set().
Should this include:

  Fixes: 50e761516f2b ("media: platform: Add Cedrus VPU decoder driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223002724.1901=
229-1-hsyysy@163.com?part=3D1

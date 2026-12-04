Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381707;
	b=IuQer6OwocQEHqluVTRYq09Ibzhc2w4LvkQdBMa6XzNKSR63eCHPcCas45T/SjJVkgTZ
	 CWCXPI8xET+aokC1VPyAKyW6au5VZ40ONfgEtINrQV3H1VgTZPJbkx37Lgnq64+bdmX2K
	 FcZ3sLJbsB04HtYenHYkzud2gEIwGdJ41DI2D0iGp1cLSQaovsUMkGVd2XVRNZEXmpFIO
	 DCmgyHn1x5rIcLntTGc8csamp+yqHGeG0dn+/gfcgwlUbNQEwSDikX0MVkkNwfaMHDkUn
	 rFVZN6BbJMyYxA3jjb06rdB3iUNtFLlT8VLWjT2Xv8wPNft72f4zE83U3raqmEvw4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WsPl+7BzgTTtZzPughsMp/4fAFEDXVqQ9kB/RnWVehE=;
	b=tFrnDC/1sk6LUeGBlAjrND5ICUh0dULyz4pu8H/Jrj4pjFbg6Su5I+/CFBFOSfiOFBaS
	 7OaeqhnpAwuJ73+K4qiDwmTlcN/aV6NLxuIb5eSccvwfNzMaQjrYfsFTvT82dmBQus2RX
	 gxIMascqp+y00de10hnJQ6y6IV4D2ZayyWfvPUTPC6BPVZdQzQZHlUycTwsZaqqlixzqR
	 xzaQPMzYKUMH34iwUMCbO5hbxi+xxptIQYMTLams7gcuyRudmFphiz3eE7qoozuX7A2Hg
	 SzaisPLvj+a1Uav+DF61fxY6rgEGarcRKz/fUCkZTokZ9t5QsRKMntHaFTD2f7GB4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCIL2nNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA68E606A322
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCIL2nNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56BDE1F000CE;
	Fri,  4 Dec 2026 10:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381707;
	bh=WsPl+7BzgTTtZzPughsMp/4fAFEDXVqQ9kB/RnWVehE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCIL2nNVH3Wp5Trc4ZTL2+Vmic+ZfX7P+u6FzJpw35o7GdQuTjgPaFAGQUzpYvCz0
	 sQuy+v4OevyL9NZmp7vLa0hDXf0kxT18DkqVYL7Hudg/XjQurYE3BQ6qyQv3jSzYCj
	 m/WmHfXIOyBsPTbGD55mOZ6wVsCMLYKmrCnsOSY5l6Ep6+jOw7Y+q2UAWw8xr/ELbu
	 dlbTypJn8dF84mE1/v0imgpSyPSt+eulZ7n2E90RpIf9X7pW2hnw8u/QIzPzzIOyNX
	 g4Ctx/3nZYci89XedA9NMwVh3DO/jZU2eVtOIkaEvcld5Gwy7AYgrqoMomTStNEfYm
	 RpMaDGDz6hEsw==
Message-ID: <sashiko-outbox-249642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 RESEND 3/3] media: sun6i-csi: bridge: Remove
 duplicate mbus format entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arash Golgol" <arash.golgol@gmail.com>, linux-sunxi@lists.linux.dev
Cc: media-ci@linuxtv.org
In-Reply-To: <20261204105114.23758-4-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
 <20261204105114.23758-4-arash.golgol@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:55:06 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: sun6i-csi: missing Fixes trailer for duplicate mbus
  format fix
--

commit 850b1e10a5f40c70aa0ec931f64f3f8c9b5c9f03
Author: Arash Golgol <arash.golgol@gmail.com>

> media: sun6i-csi: bridge: Remove duplicate mbus format entries
>
> The driver reports MEDIA_BUS_FMT_UYVY8_2X8 and
> MEDIA_BUS_FMT_UYVY8_1X16 twice when enumerating supported media bus
> codes.
>
> Remove the duplicated entries from sun6i_csi_bridge_formats[].
>
> Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
> Reviewed-by: Paul Kocialkowski <paulk@sys-base.io>

[Severity: Low]
This fixes a bug where sun6i_csi_bridge_enum_mbus_code() reports
duplicate media bus codes to userspace.  Those duplicate entries were
originally added when the bridge subdev was introduced.  Should this
include:

  Fixes: 0d2b746b1bef ("media: sun6i-csi: Add bridge v4l2 subdev with port =
management")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204105114.2375=
8-1-arash.golgol@gmail.com?part=3D3

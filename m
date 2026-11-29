Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973896;
	b=LShsQqQriMX0VzGUTvqBFggOUFs+iNDvTUeYYfzF1sA4ymkHsy7ckSLOVqrx3QvTRU1+
	 pHBQng8D13NX4KKJCRmu0tkUm2lrgxPUpcRlWo/mhSVbJnZDhnVzIUPEiOW/coUF6HHH/
	 0fJ3IO27C8vY4yQzvYe8dVZ3kDyhzjEDgT1pRc4uM0BlHBsKFW0UkaP5H538aZ5rr1MsV
	 PxfQvifVuVAeX5qfO3yMGnwWenVs3gpLhXNC5lXK+6VgGkHXrgwCBjG6Z+YD6+RusHl0J
	 I2TkUV90ONhAG6g+T/hxNVPCdvAwZUy3SMjsgFUSQjBtrYYQXAdjdhl5hvdVr1BXh1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jhrxcGZsUZ3qCK9/4FJJRbtKLo4WFFIGSMg+JICoPgA=;
	b=HRAM2vuG+76IJ6cyhVR2f5aoA0oyw3j3jv5fWn/XLgr3Z9awJlEGTI67E3DwzNdPDz1A
	 x8p2SewvW80fcm6eVCP0tL968/kYJNekHsHYAL1sXg6sE9xP2N8YUuSgK7ZowqgKyJuBb
	 7zr/L3V6kvyaz/prBgDXczRGNj+NdBUt8qkm3s/kk3RuaWeHUj1JZATaQk2RTAUos7Uem
	 t1X+HhAhSlz52PJH/MQ10IwJSPGf094avggGdEKlkfmH+CbqPt6xbkUDQF6aAn+chZwBH
	 ChbusXIRHrEUOSN/lR5RDwryCuwuXFh2Z7nLKCzFlJ2x3zCamWL0z4oxvN93zMIxjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwMTlbgE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6533606A31C
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 17:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwMTlbgE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200F81F00899;
	Sun, 29 Nov 2026 17:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795973896;
	bh=jhrxcGZsUZ3qCK9/4FJJRbtKLo4WFFIGSMg+JICoPgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TwMTlbgEC8HjHlRyY7N+P+dylnRBInPDt1nUdYCCgcbtJGiyabe1anQuRYUEK/Iuv
	 3BKbWc+KqK46ep7Xql/jceklPdJfeyNJobXg82LKqtQIhrZlIfJIU8Yq8XRoOsNpcJ
	 EA5p5r4X0npOxPQpUkiWdQs5KPOKiuUuHzuKJS/DErI4L7y5jOEcFy6YiFd37TFqhD
	 AUykZVlnCsEKwtn/5e591T9q/8tmotmzhQuAknYM1qjyuHqzrcqvU8/xAw4GMeo1xZ
	 /NjZ91nOIoktzponf89VRFj4uumzRZjcPNaorFmkkXOI6gQPgskTOblSHGgaeb7Iio
	 aq7qNhoJcqJxw==
Message-ID: <sashiko-outbox-239839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 3/6] net: stmmac: Balance runtime PM when
 the probe fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261128-sun8i-emac-mux-uaf-v5-3-0869f2ccdb8b@gmail.com>
References: <20261128-sun8i-emac-mux-uaf-v5-0-0869f2ccdb8b@gmail.com>
 <20261128-sun8i-emac-mux-uaf-v5-3-0869f2ccdb8b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 17:38:15 +0000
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
- [Low] net: stmmac: missing Fixes trailer for probe runtime PM leak
--

commit 9963a18d007b0ecf56b480bb2ae8fd9c97719c3f
Author: Arun Iyengar <aiyengar1990@gmail.com>

> net: stmmac: Balance runtime PM when the probe fails
>
> __stmmac_dvr_probe() takes a usage count and, unless the bus already
> did, enables runtime PM before it registers the MDIO bus, but its error
> path undoes neither. After a failed or deferred probe the device never
> runtime-suspends.
>
> Drop the usage count, and disable runtime PM if the probe enabled it.
>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

[Severity: Low]
This fixes the probe runtime PM leak introduced in 5ec55823438e ("net:
stmmac: add clocks management for gmac driver").  Should it carry a Fixes:
tag:

  Fixes: 5ec55823438e ("net: stmmac: add clocks management for gmac driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-sun8i-emac=
-mux-uaf-v5-0-0869f2ccdb8b@gmail.com?part=3D3

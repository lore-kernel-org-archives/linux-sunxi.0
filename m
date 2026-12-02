Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224153;
	b=V6APn4es4+i4zdnf5u1FIUQ7bnLDPJ0iB/2V+D0zTyddgcWTTP5i8rV/Ajt21w5dLkHz
	 va7wMjZOTcxHbJ61yqSDJZIKsfI36h6LY2VCDu0FIcbYmUbl+UB8pYKZ6MiOKM/9Sz6/m
	 YVmUr/kxZ7pfbxzXX5/DNAi1uhkv/acTFXlyg5KULIIVrG4GhQ6p729yy1TBibdZpvlXC
	 tPO/C9xNjnh/r7yCeM3rYaPa/jQRqEw9EjrUoipvgla4Z6y2j2GdC3zXuX/UZwYbJNmTB
	 k7wShO+Hp3Ni0idhxK3okoSlv68bVJ3zPWBuixzRHQ3+eVnE15Mn1MIB8xFPO4aLNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224153;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=pW1TQ0du7AsMpuCUkEhySSqer5G2fK69q/6ZF5JzEWE=;
	b=2Re3FdGhfWALJBH+yD+wfE0c1emhWjocnECDGor5RgvE3Qb2T3MS4Q1DqWBYsI4iHEXP
	 zhFNWcDbeNFpSLHJDiaDQU1euVgWa2LuReAUxS79UPUM7PGF+fFB/ubT6/UJhlxmsFmcJ
	 a/d0ErPKWu5K67PPITucJj7GDycbX63Wu/bnoe5PTRSUrwAwSRw/e3QgWkD+vJD5wq1IB
	 /YhaqWCZr//qrsNB6hDKVaPSHCwHjYWfEWH5yq7K7fYTCmMlyKzRyLBOACwaxdPBL2Gn0
	 gn4NVc0ecfw+z+9IvVjXA6cJC4yKqHfXz3ho59jwvO45aTrJLmkZiilTfWcLcH+6qsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k22TcdAf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C45E606A322;
	Wed,  2 Dec 2026 15:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k22TcdAf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421B31F00896;
	Wed,  2 Dec 2026 15:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224152;
	bh=pW1TQ0du7AsMpuCUkEhySSqer5G2fK69q/6ZF5JzEWE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k22TcdAfEwxTyWKVIHVGi0w6VCqAUd9yxE6duaZvO9oP4d49Kbwfel7HBStiF6OLt
	 cD0lsd830yXc99SZ/3mbEYUSp5+ozqI37kzERW/7s0nLd2cQlUiSvuAaBIu40GXnJV
	 96mTljw9RDGxzMv2dyPOAplgRCrkUayIk/JJq5fKIKGd9doBdFNeY+Dg3pY2P2feeM
	 AQ6w/YJnJEUM98MRGsFsmpN3IoDN1LjG1eibhEin2T5vXz5Rzb1BygSMaftUNmAJ38
	 vJ680EYst7nyper1bS9i+/DnB1bdJfnnLaL7gO7d7DVZBzDTGjKNMIc/pDPzBsJxsJ
	 InPDov9sZjrxA==
Date: Wed, 2 Dec 2026 15:09:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Ban Tao <fengzheng923@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733
 compatible
Message-ID: <90876a6a-824d-4f21-beb3-3d77ccd47e63@sirena.org.uk>
References: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TOvRdbNimT/NI6wd"
Content-Disposition: inline
In-Reply-To: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
X-Cookie: Everything you know is wrong!


--TOvRdbNimT/NI6wd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 10:04:46PM +0700, Nguyen Minh Tien wrote:
> The A733 DMIC uses the register interface supported by the H6 driver.
> Add its compatible with the H6 fallback. The documented FIFO-status
> reset value differs from D1, but the H6 driver does not access that
> status register.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--TOvRdbNimT/NI6wd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQNJMACgkQJNaLcl1U
h9DEugf9H+CKVPB0i3We1sFJfclrWdEbS0OhNp1RPDbap+XuugfSN/TfoIfKexKp
Ov5NIpoUuziot5KrYqAime08NwkBX3rLSJb/SRtzy4pAHBiaar0f9MWSFB22BD2G
sRQpW9sy4tjbCI5DeTGdC3C4RjV5wnycqV8iHSGAZvApoI9fVCgNMiwcVTFtZl58
c/Mra+TmPstV7Xe+dN+ol5KJCSUzuTv6mVA570MLWifjwjEmoBwuoHLW4kdZ5U0e
enCFQmLJi0vUWuLcvTjhQTF9mJs6wthhFKhxwP1KM/4vDxSus9RxesL+R6y0bc6b
iikp0InVQF3XbCeKvBHzWratS1LMYw==
=QUt5
-----END PGP SIGNATURE-----

--TOvRdbNimT/NI6wd--

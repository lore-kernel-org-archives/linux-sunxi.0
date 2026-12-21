Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884156;
	b=lS2Gvb4NFOCPeA1AEHar5jS9+SAhNlUyG7tnK3NZkj0y4SvWI7OAZr7lpVkOTIntZrNZ
	 BW5QIpREFzoHOjP0YPaJcTm7ff7Jm11c8k5rgc6CPI0j+Hq+kBgJLpfHXj2mHwbTdAoyd
	 xi9ZXlqCTpsz3nYLgxvSboSyPMDMJzb2ky/eDENqhXpN36ZycJ+dG8+x+nHmIC03Zq8TS
	 q4MnXDbiNVr9dyZgOZN1qoNLPsh6+S0mRe18mM7jku/ESdk5NzP+aSzKiSDwErNhJKsqh
	 b9ROQPcsyR+HLmB3/uo8OGSZJ6Otz3SOz8gAUaoswLj+R2Ib09wURZ+qms0q80HUNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YbYCz/92FAxxl5ed/RrxT8eWsuSw7i+USXT9MtrB1LM=;
	b=G+OkNz8eZXAiXL9U8gHm1XMEvmUQlYUqWWugZCvApfY8uaOYYkxzHo0sfikUMK9QOvTx
	 B8ZDVkQz2zqdyIrF/Fey5oIYWLJDjazOt6SpEpeIx9bb9V3Z1ZJuCHD7dIOl45baKXAOV
	 ithS0KR+T+soNMv8K5Om1yncUnF2dhAIT2ffCzrk0FeMXEZv3+7cU3IwzmmycvilxsZeE
	 +w6G1KxltmHnAstvozlmtCcID4k5zUlgaOfLBoBtmh9GJnqLb+XGa4Q2lJDwDz7drnqol
	 wM5KWGqOOyANk7w1KQx5MRnFqoxsnAt0nWrGbaHsi7Y2E0xo2FHi7keNLaiEzSxIz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAVZIOAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2486606A31A;
	Mon, 21 Dec 2026 20:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAVZIOAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07AB11F000D9;
	Mon, 21 Dec 2026 20:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884155;
	bh=YbYCz/92FAxxl5ed/RrxT8eWsuSw7i+USXT9MtrB1LM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GAVZIOApZjEH6XSfOBUZyxIXqc+TtucP6X7U6n9XPs/ciSN9GoLxHq76AzxDBIPsT
	 I14WoYAu1BKrW8Tyjd6oytMwRTCVK9muND/OcjjazvZ1FbuSROKkdyBqodnFRsV72J
	 RBErH6APWsSNQPxUyCLX53lwCQ883lf10uv5bmlR1Jh18XQOXqG8ZZJvsOMyA9YVqr
	 DHtz8R2gy5krydGgCmP08/8P8dfpcBgNdgt5FxUwIimWFO24rg8f6mgVJSWV0aklIe
	 MCL5lXJhQamS8Xi3jRyZDX9MFj3ZFBOuPoqECxbnAn7ww0zNYDjFIB+P+Q+hcuEvCF
	 jX2dRkVmhcS2Q==
Date: Mon, 21 Dec 2026 20:15:50 +0000
From: Conor Dooley <conor@kernel.org>
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for
 WalnutPi
Message-ID: <20261221-detached-santa-a2c2e1a3a8e4@spud>
References: <cover.1797812116.git.iuncuim@gmail.com>
 <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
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
	protocol="application/pgp-signature"; boundary="/uBJC8eWSbSw62X1"
Content-Disposition: inline
In-Reply-To: <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>

--/uBJC8eWSbSw62X1
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 08:45:31AM +0800, Mikhail Kalashnikov wrote:
> WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
> Technology Co., Ltd. Another English name is Shenzhen Zero One
> Electronic Technology Co., Ltd. Add its vendor prefix so that board
> compatible strings can use it.
>=20
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash

These tags are nolonger used.

We do not add vendor prefixes for brands. If anything, it seems like
these people (based on their alibaba page) use "lingyi" as their
shorthand.

I looked at the walnutpi.com site, but nothing there seems to mention
lingyi. I did see mention of a 01studio though.

There's two company names in what you mention, I doubt the walnutpi
brand is owned by two companies?
The latter seems more plausible given the stuff on walnutpi's site.

> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93..f1d53eaf9f 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1887,6 +1887,8 @@ patternProperties:
>      description: VXT Ltd
>    "^wacom,.*":
>      description: Wacom
> +  "^walnutpi,.*":
> +    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
>    "^wanchanglong,.*":
>      description: Wanchanglong Electronics Technology=EF=BC=88SHENZHEN=EF=
=BC=89Co.=EF=BC=8CLtd.
>    "^wand,.*":
> --=20
> 2.56.1
>=20

--/uBJC8eWSbSw62X1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymI9gAKCRB4tDGHoIJi
0pH0AQCHkfyPBsaXl30O5Q6a9dJEG2c+nTLkp0lALoXVeG0ajAD/Uoil2hjwUaVT
1UjeJWFOGVG/Bt/JGzSOW/lXRiITegA=
=ZdLc
-----END PGP SIGNATURE-----

--/uBJC8eWSbSw62X1--

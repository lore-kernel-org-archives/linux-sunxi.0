Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800630;
	b=pTIYg3lWfWBjb6gWQUQe3MDd4NNYA9k/Jyb+qY8bULMwrQqm68n8BUWNUY0k6ZODVppF
	 K7GQ5Du4D41bbRFgPqad3KAZUSmE3GJ5c4zFpX64uD+UumuPhniOO5jjuFvjoXajNiY6G
	 xWXy6rB1LG5KzUeWtH2vh8Iakg6smhRoJqcr9JUY0Tsg1tkSb9tTiLVQDWMo8hMk7NmNs
	 4v+eh7mvfJEA2woJE7bYEM28i5CmE82q/rHTRc8Ch00fNjWAk3XFaPZT1RYZtUrI5SYRM
	 dKbo1FsR4e5Au/+BqdCgICpw/d23y7q0FDnurhTbb1PHGosRDEOl26X0BURirA9zNuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800630;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=NuXmbUDA0ZCpcQjgTKeVgOEPuu4B00/BBq/GtG4QVdg=;
	b=yEfLKEqTEd2cAZORC9zXjnR7OyhS4L//3KZR+pQMSnyyKjvvgx1Kn0aBdrbBCh4H0Ntm
	 WF3fAsoylTtGR/xXhATwD9F/oyJkLIWKKBn/V9nS6/sd+0Koe0GEz6lJsRtcGupk6C8xV
	 5y8NnCAkPNW0gFxqylmeirjc+xMBE0Cng0NjpPMkpsPYjEIlObs3rgoCbn/bcj85Ss0wp
	 cGiSLRdwAtF3IacrYe9O9JFwXjHBm504zGZJK3M8lHHysbnHVDQiccO5Y8pSpDdnMrjcV
	 XWMTB9OVPpbu9VB8qAwOchkWFxknG5GhvKxt21zaf8ecTxIw4w8lIQOLmaT3c4TzGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SU61maZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E66C606A31D;
	Wed,  9 Dec 2026 07:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SU61maZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0855B1F0092B;
	Wed,  9 Dec 2026 07:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800629;
	bh=NuXmbUDA0ZCpcQjgTKeVgOEPuu4B00/BBq/GtG4QVdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SU61maZR/+JCNCmAMK/d4IkbQLnYJhtXf9GBh7kwLfs7RAc9Io+AYPURNnZgCG7+g
	 TNVHRJXUghhCcv1SiD5CiEZuR/Nb/GWzeK1+g7jtWHacQQ5DWT25zaKtRteHDzk5s3
	 0iCD1EtuW23VKs/TqSzgKOshMNfcOxUv7rgVCH/7W0QlHCjSFYCchZnP4dHqCPujBL
	 K/7caRrMTbbQUIp2IMeC/CBf3NgAds1SgW7MlenARmxNnhySFq+loPolW56lq4Ayw7
	 /V/sr3tOCx4P16LANOAq+XuVWlsyBCR9K5m1+q13htYLNS3xgBwqBcOCWxCgWteugv
	 1KHG7Yy9gZY8Q==
Date: Wed, 9 Dec 2026 08:17:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "roberhu001@163.com" <roberhu001@163.com>
Cc: wens <wens@kernel.org>, "jernej.skrabec" <jernej.skrabec@gmail.com>, 
	samuel <samuel@sholland.org>, robh <robh@kernel.org>, krzk+dt <krzk+dt@kernel.org>, 
	conor+dt <conor+dt@kernel.org>, devicetree <devicetree@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, linux-sunxi <linux-sunxi@lists.linux.dev>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Message-ID: <20261209-neon-turtle-of-enhancement-db6fd1@quoll>
References: <20261206024158.31959-1-roberhu001@163.com>
 <20261206024746.6838-1-roberhu001@163.com>
 <179661770935.531324.15521577899827993978.b4-reply@b4>
 <202612072351403950840@163.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <202612072351403950840@163.com>

On Mon, Dec 07, 2026 at 11:51:40PM +0800, roberhu001@163.com wrote:
> Hi Krzysztof,
>=20
> Thanks for the review.
>=20
> "ailian" is Shenzhen Ailian Technology Co., Ltd. (=E6=B7=B1=E5=9C=B3=E5=
=B8=82=E8=89=BE=E9=93=BE=E7=A7=91=E6=8A=80=E6=9C=89=E9=99=90=E5=85=AC=E5=8F=
=B8),
> an ODM/OEM company based in Shenzhen, China. The MR-DHV3 board is one of
> their Allwinner V3s OEM designs; the PCB silkscreen is "MR-DHV3_V1.0".
>=20
> I will update the vendor-prefixes.yaml description in the next revision
> to use the full company name so it is easier to identify.
>=20
> Thanks,
> Zunyi Hu
>=20
>=20
> =C2=A0
>=20
>=20
>=20
> From:=C2=A0Krzysztof Kozlowski
>=20
>=20
>=20
> Date:=C2=A02026-12-07=C2=A012:28
>=20
>=20
>=20
> To:=C2=A0Zunyi Hu
>=20
>=20
>=20
> CC:=C2=A0Chen-Yu Tsai; Jernej Skrabec; Samuel Holland; Rob Herring; Krzys=
ztof Kozlowski; Conor Dooley; devicetree; linux-arm-kernel; linux-sunxi; li=
nux-kernel; Krzysztof Kozlowski
>=20
>=20
>=20
> Subject:=C2=A0Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-D=
HV3 board
>=20
>=20
>=20
> On 2026-12-06 10:47 +0800, Zunyi Hu wrote:
>=20
>=20
>=20
> > Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
>=20
>=20
>=20
> > compatible string.
>=20
>=20

I understand nothing from above. Completely corrupted email. Be sure to
read netiquette for mailing lists.

Best regards,
Krzysztof


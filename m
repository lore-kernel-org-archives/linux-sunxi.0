Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712826;
	b=zLGillu2zcAYP4fRffxxgLzLavW9NfjRrXr28B88YVcGOYygymc0chBPlouRfrhGv6hy
	 3DyRDMc0xShhjxPUu/0BiQrk+QjA207rKh2q3zE5cNytY2eVc2hBZvg6nvlDV1Ge0/AAx
	 mQwDpcVBQV2EA8zTRuOzIPtqJy39HY6Fy6nxonoWSzqSXcCildRQfo4VNf4Z/yQwlw9yu
	 /m2iKShA8ib/m5OtHE1XwUhz2SeeHF1Z68PQfHUl+a+hBF+WmdwiI0B95d9NbTbjcLDF4
	 mXsV028tAWMqUcUBYk6J3en48G66X9voUs7w8drj0U+E6NP7R6GAhlbIbqmXUJmLIRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PYvPhZNKDKL7OaIXxpsLdEws+AyFOiDb4NyuIVfvCiM=;
	b=CsxQufwWdiZYhrvevbHymmQwmJfzwip5Zh0E68MXPyWNuhKiNVJKyB0NxF4Gutgiqqmx
	 M3GLPOSiFa1MCGkG6vtxsTXWNVKyjP/UXZ0JToBX/QJGk/6FwkDmNvzMfbYJn4eicNmK5
	 Atrxl8gzb1QiVgR421XtvlupjGKAkP/I2yB32XV2ImY/MdHI/2lGsxHIhBgeRnYKVKwJq
	 LjouwJW4vwvalpopAMiVnMSOZtrsS3PEhMi2LpOOIChZQFv/vBXi4kTazhHjSXmUzL+TZ
	 NiZ2oCD5BwWDZuHn/iNRK6oPo3Crl5xAbcxVv8X1pD3rVDg3FgGX9JtedLezx4jlfFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CssXHzkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3303606A32F;
	Sat, 19 Dec 2026 20:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CssXHzkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53FE61F000D9;
	Sat, 19 Dec 2026 20:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712825;
	bh=PYvPhZNKDKL7OaIXxpsLdEws+AyFOiDb4NyuIVfvCiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CssXHzkG16zrzikN1TRmPflni75KoVM7Yrw+WqxoSivzhydR4moyjcP7jn/B0snPC
	 AokxGAcbmhiiBB2E5gI7F/5izrxxY3Pet8ZFWLgAM+xAXDYBRfHJEoy73dQzl1H4xP
	 uxi+uZKeqEc0KNR/eNqLxXnyFIHHbr2/IbIy+YoSZy4J8AfGbq957BN6hpXREDOIHD
	 1iP4sopRXTu6xz7K8ZVeHG5rm5Lh24gHu8IiLjaZEymCbJMZC4MZF+H8H8/W+Q9L6r
	 mcvcrUsmzPSxhb0PHCzf3CqwXZduyZWaRNZsf6Zf/ElywIF5KeOCd7qd6ylmfaBNiP
	 bTlEeS40miP1Q==
Message-ID: <sashiko-outbox-279822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Sverdlin" <alexander.sverdlin@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219203215.343285-5-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-5-alexander.sverdlin@gmail.com>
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
Date: Sat, 19 Dec 2026 20:40:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: allwinner: use generic audio-codec node name on
  sun50i-a100
--

commit 619e620de220371cc9c06c7055021b0d0e10499a
Author: Alexander Sverdlin <alex@sverdlin.org>

arm64: dts: allwinner: a100: Add audio codec node

This commit adds the audio codec node and a disabled simple-audio-card
node linking its FIFO and analog DAIs to the sun50i-a100 devicetree.

> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/=
boot/dts/allwinner/sun50i-a100.dtsi
> index ba6020989ce97..6e62f2e8981cf 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi

[ ... ]

> @@ -476,6 +490,21 @@ lradc: lradc@5070800 {
>  			status =3D "disabled";
>  		};
> =20
> +		codec: codec@5096000 {
> +			compatible =3D "allwinner,sun50i-a100-codec";

[Severity: Low]
Should this node use the generic audio-codec@5096000 name instead of
codec@5096000?  The Devicetree specification and DTS guidelines expect
generic node names such as audio-codec, and keeping the codec label
preserves all &codec phandle references.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219203215.3432=
85-1-alexander.sverdlin@gmail.com?part=3D4

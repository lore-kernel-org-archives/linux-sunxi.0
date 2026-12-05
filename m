Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468386;
	b=UaQ542glO9Cliefp9xC/mzpOUoAirRMdtBluQKb55HZWVrAM+NVYhPA/vZx0XiI/Ele0
	 qYGO5EJRi5lMgd8IcGg1q22ebkljMtzQVtiUDy8oLXTQoUqSeGCGTjvVk4dGTx5Fnpcg0
	 FTwVk9CsNKvBKzBSQ/TYmh/8LPOiTPoK/XhiGLh/88xIxBvjACZR9T4Cu/IuU2S+0ZIeI
	 Ovm7KPmlI+Gex0s8tzEVzLyFZI3gonzU8jCRTx4h7rMM8EYLYx7SdT+5kekqJbqrXc7H7
	 Pfvzsh1P3+Rfx6wUazgSSNom/Hs/P6wtLCJcHVPJQIzrXxO8kD5jP1R3NZ6UBkb4EMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468386;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=olegy/fCLvSzrmguKF5YRgoxpbY/gbAocgqC1cxe6Ow=;
	b=sn51IOj7V/nUA1oSUD++wfZMRmUZQ7+cUJVgVrBMilNIdEFZYKGybHYQD18h3fjxb71H
	 KNeyVboMqnKmxNd30iIT1AixTzMrOvWUu1wL6Tnqq2du0Hd6yjRuH+etNQVWhmrsJpU3d
	 7ZT0BzWvBl2adzZRcfQuxz9Y2wj1RKRXg9Hi4IHgM+b+XgWCuO+Ni5yIvtr796mPwjlxH
	 KhgrLUlb7Ym9yTM9m+uelkQ5jjB3naqDuhtQRVD5RJvKKGRX6QA2FLq5BhSc10MPBRnE+
	 pO7BL9iIaTauN5EOSkfbcrgR1OjS9hBtrJBy+rZavem7iWzQgk4CiEuGBeOvNEn+hOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy9kcJPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933A8606A322
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 10:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy9kcJPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DA31F00A15
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 10:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468386;
	bh=olegy/fCLvSzrmguKF5YRgoxpbY/gbAocgqC1cxe6Ow=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Iy9kcJPPgMYZMzH4tq6V7IbwbBImifDUjzEavHzTbps5CQcw4+zqCiirXMYDNHFFT
	 xdwJ6MxALeQjF3Ufdv+uI1z6o/+yjmzIdV1UKnUZZb6qre0v7bgsA3awcoealGLVW2
	 luNXLTBZsjI+NJwi+EDuasXexwwo783BtZI0Yc+yELTaVY4tloC/qpvXW5OozprcIt
	 pfmc7xuRmebFtIKYJ1WiOKIZYp3sljAt9eQaA/b+bypIg6dlHx+4/flGcjCETzsWQu
	 h0K0iTWzwx8xiWPJjONPLUMf59oG6QB+AMtwf4fMLMSTDei0fK3099pJu1AqpMpSaT
	 tTKZ2WhinFkGg==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ace304021eso17830361fa.2
        for <linux-sunxi@lists.linux.dev>; Sat, 05 Dec 2026 02:59:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFyndm1QaeNQFSXhcirQREK2yrnlyCt/6Sggk7vEaF1CcFRTlNBz5O+J+7ygnrqDjPN/su0LqA0YSnyvQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFOVI8qg9K9JnDz40r0G6Clr6moo6HyPiv138XQLmwXZ3l27+aK
	lDslX5v0QNPvUl1SYGGi8+xzZKeib6o9ikAnz5pDoyb1KGCQqGREwBhbFgVvVHcRf91DQXWD0cD
	vwlnjflwdkCZK5hUD1ffHJ8dguzoRCKM=
X-Received: by 2002:a2e:beab:0:b0:3ad:f2f4:3fb8 with SMTP id
 38308e7fff4ca-3b004481afbmr13638111fa.21.1796468384587; Sat, 05 Dec 2026
 02:59:44 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204171319.745792-1-wens@kernel.org> <20261204171319.745792-7-wens@kernel.org>
 <20261205115406.57dfeddd@ryzen.lan>
In-Reply-To: <20261205115406.57dfeddd@ryzen.lan>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sat, 5 Dec 2026 19:59:30 +0900
X-Gmail-Original-Message-ID: <CAGb2v673eqSqMVxTCnvXZJZCQMab6bMU4ZcvvZcXJqAc+MHrJw@mail.gmail.com>
X-Gm-Features: Aa3M54qrnmoBmkTnjkmduHUBreSm1muiq0BpKE-mMXxgk-TZI6uPkydL4xFqgws
Message-ID: <CAGb2v673eqSqMVxTCnvXZJZCQMab6bMU4ZcvvZcXJqAc+MHrJw@mail.gmail.com>
Subject: Re: [PATCH 6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply
 to all CPU cores
To: Andre Przywara <andre.przywara@arm.com>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	=?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 7:54=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> On Sat,  5 Dec 2026 01:12:56 +0800
> Chen-Yu Tsai <wens@kernel.org> wrote:
>
> Hi,
>
> > All four Cortex-A53 cores on the Allwinner H6 share the same VDD-CPU
> > supply (AXP805 DCDCA+DCDCB). Add cpu-supply to cpu1 through cpu3 in
> > sun50i-h6-orangepi.dtsi so every core describes its power supply.
> >
> > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > all four DTBs only add cpu-supply referencing dcdca on cpu1-cpu3.
> >
> > This patch and commit message were drafted by Antigravity (AI coding
> > assistant) based on the board schematics and user direction.
> >
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Btw: what was the story with just describing CPU0? I guess the kernel
> figured that there is only one voltage and power domain for all cores,
> but were we just lazy when just specifying the regulator for core0? Or
> was there more to it?

I think we were just being lazy, since all cores are tied together,
and the cpufreq driver knows about it.

But someone (I don't remember who or on which platform) mentioned that
if one boots with core0 disabled (masking it out using the cmdline option)
or disables core0 (can't remember which), then cpufreq gets confused.


ChenYu

> Cheers,
> Andre
>
>
> > ---
> >  .../arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/ar=
ch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > index fbf881ccaadc..f77a6c496a75 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > @@ -74,6 +74,18 @@ &cpu0 {
> >       cpu-supply =3D <&reg_dcdca>;
> >  };
> >
> > +&cpu1 {
> > +     cpu-supply =3D <&reg_dcdca>;
> > +};
> > +
> > +&cpu2 {
> > +     cpu-supply =3D <&reg_dcdca>;
> > +};
> > +
> > +&cpu3 {
> > +     cpu-supply =3D <&reg_dcdca>;
> > +};
> > +
> >  &de {
> >       status =3D "okay";
> >  };
>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834485;
	b=1UGshl1z2elToYq7mWLjtLUpk8WQj7QRq+04QBLTIOPlpIXNTyTltdD6qQ1FOVManog8
	 52DGFcWoZa9HSz0tE7GRrBHu06hObC72vBHvs7u70xy3gmyyoROwQoKpiWHg8fakJCmH9
	 Vqzsp+U43Lmgj+7qFg/3FEBal+/OAkb5U8kOmmi6x8RmmmP0rrQOPLS6TOaKPNck2MtLx
	 CKy89FuxvPJsiIjhE48nBcFnoBz6f37Mb7JIrPPNrh4yMIdDLJGvV2nW/94oQki/OeZK5
	 AqXaN4caQQkW38JCrJjwTiXRfbxm98OCdTAz40KDr2Ntq6fJPqhBPzGKqK4wm/ECkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834485;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CjU+CJL316zW8OYWqDEEZcKdnXAvNLS7VEKcpDgdg88=;
	b=mWhMgrlVR1koDngjAmzPUpaze+ofxev2YEqIHFxUP0BaE8Y8Pxfh92/uRZ2gu2mld9F0
	 0S3G3X1EboDpEtBQkH7saDBZic9pwUVYeW1g/PgHeUnbE7CTTYRlGNfNMxdkQUsox5FEI
	 BV1PWNGfDIxNrxC2XrK4aq4KmlMR78MNvR0viSOeadFsJzqKMtNQh0gI1aVcqWOfRvo7z
	 +m9dOT1g31Ucr/QzG73LwuMq7BWmR5oA0cp5sQqPxOn3rgIeKePWa8L/T/pV5uiZLul8Q
	 v2vvmb2COcy4qWGocPNEMzp1U1z8eBlE/c/n/h3OE8yO+4aZvEnhJk6M09GylVpBEug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tw/hnkdG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C0960A2636
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 16:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tw/hnkdG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2281F00ACE
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 16:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834485;
	bh=CjU+CJL316zW8OYWqDEEZcKdnXAvNLS7VEKcpDgdg88=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Tw/hnkdGAQ5uMOZvvBThSVJsQ/J+F1i0ssO3ddTMBSC7GiXNiHt6BnUKKmE59nBpm
	 907TqHJ3/Yhosg8KJoH9SiujqBlSAcH9/0NNDLuTm7apQo6x8exh0tYGVypM4/DVr4
	 /RoVV9EqTHoBavlIWyQzdRCBiAZmlqJshFVsYBVSwmHuGd7799BWxMbG1xPzxmE2kZ
	 WeX5XWEEkuoepPOpTvON72T3Skz0Yu7zSOXSkpGHtMKK+IcJ/GL2bmhWbZfW/aBL47
	 PiTc0Oy7xefnrA8Z1/U4fug7xWPOm3iMpg9AkfTwSYrEGD26ZlSNwXMuQ6R7mK0xsO
	 XoBNNF/wA4H+Q==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff917a861so9756051fa.2
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 08:41:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDY0VyZKGAbc1yqF8uCyYbZtBrX5eASEuC+xKpT2i0ebac//hP1q63pzrQBSmKnOBWRqaaahKUO6kytw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvgN7HXvFdVZgeFaD8wxstg/bqaRJmXkqK9G5jV3wrDWCvVHUr
	FOWTPhiopo1MSekor2UFR0crvmLRU+0aFnbtfz1Lyb8Aw02vmsULBMraiDVevHw3eXhGHe3Vj7w
	RukNYfux8TDoq85cXYqHxNuYdXUgw9HM=
X-Received: by 2002:a2e:be8f:0:b0:3af:af3d:51c3 with SMTP id
 38308e7fff4ca-3b04461b91dmr8377781fa.2.1796834483770; Wed, 09 Dec 2026
 08:41:23 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204171319.745792-1-wens@kernel.org> <20261204171319.745792-4-wens@kernel.org>
 <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
In-Reply-To: <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 00:41:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
X-Gm-Features: Aa3M54pqHrqpNSdwJoDE9FGUn3RuvfhWQ8xn46rVXwQ4sjd-gmIkNZAtMhHYhI4
Message-ID: <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
Subject: Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG
 supply in common dtsi
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	=?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:30=E2=80=AFAM Jernej =C5=A0krabec
<jernej.skrabec@gmail.com> wrote:
>
> Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=8D=
as je Chen-Yu Tsai napisal(a):
> > According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> > all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> > than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
> > vcc-wifi-io regulator.
> >
> > Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> > and One Plus configure Port G for the correct 1.8 V bias, and drop the
> > now redundant override from sun50i-h6-orangepi-3-lts.dts.
> >
> > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> > change pio vcc-pg-supply from aldo1 to bldo3.
> >
> > This patch and commit message were drafted by Antigravity (AI coding
> > assistant) based on the board schematics and user direction.
>
> AI attribution should be only in cover letter.

I'm getting slightly confused by the rules. generated-content.rst states:

    if a tool was used to find a problem addressed by
    a change, that should be noted in the changelog.

And changelog in this file and submitting-patches.rst seems to refer to
the commit message body, not the footer after "---".


ChenYu

> >
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>
> Patch is correct otherwise:
> Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
>
> Best regards,
> Jernej
>
> > ---
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
> >  2 files changed, 1 insertion(+), 5 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts=
 b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > index 06d872a78ee5..4c500ccc34ba 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > @@ -125,10 +125,6 @@ &mmc2 {
> >       status =3D "okay";
> >  };
> >
> > -&pio {
> > -     vcc-pg-supply =3D <&reg_bldo3>;
> > -};
> > -
> >  &r_pio {
> >       led_green_pin: led-green-pin {
> >               pins =3D "PL7";
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/ar=
ch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > index a6e9731b4e2b..0fe3e417f134 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > @@ -116,7 +116,7 @@ &ohci3 {
> >  &pio {
> >       vcc-pc-supply =3D <&reg_bldo2>;
> >       vcc-pd-supply =3D <&reg_cldo1>;
> > -     vcc-pg-supply =3D <&reg_aldo1>;
> > +     vcc-pg-supply =3D <&reg_bldo3>;
> >  };
> >
> >  &r_i2c {
> >
>
>
>
>
>

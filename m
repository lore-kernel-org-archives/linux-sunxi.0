Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838153;
	b=5UaNji83Ub7PEI/sx5ho71y4VnlQstqvbMzuheUITVd6Dczt87D0IQFm5MY5XxlQtQwv
	 FdqKTJNNmuWw8CLlnUr83/DtiRcp8FKu8ZwjCRxJjIEso5OiRtI8N4Lil9rHlzh1YBH+8
	 s8EbMXA0ahF+vofCb6VKZytMJ+CxG6FHR2YEHF89kEQZXi5U8NtGxipgxQKovPffR0/EI
	 JPMqD7+lNp7cysmdgJae14VWCpoloSUTos469yd0wj3mp5iPSvhcraErkO1Mx+WTFrPku
	 L01jWF8suothnWC1TNiB/SSnUCyu4kcFgWvcVFh56tmeYuhfHCLNTCrgK9WgxklWQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
	b=Zmbqhsw5/jeU2WP7LS5++E+BsJtw84tZJPQZ3p51HuN47++C6iEv8wEffbLk9qUbmYYs
	 78bE4jv3kXrol7Dmklc83AsypJoGPFw8G5c/HkUpwL34RL80IIimVqHqwgVpQ7mqD7UtD
	 QL55506l5wosFsdRSc9JhvbPZXkIXibkjLEJZSja0zw+47DvfMFSuggYA0rJMV3ENa1rn
	 eA5Gv4V50XUwlQYaYYavACs0KOROVUFMHEdsEpV9yxvG5U//v1OQJWf2ZI90F8cqyQQvm
	 MPxv4IZJ1PeUeA/fIgj6nFoGu0NwBPtwXgQWCNlTEG93czdix6nqYPCBXSImbpW2v2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVHSls8F;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38D2606A31D
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 17:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVHSls8F
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso8022315e9.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 09:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838151; x=1797442951; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
        b=tVHSls8FGViWblsxQxgaNh6wBAlgZ8g0+QuJlzFyGeFFXY9LElRiglr8wC7vSZw7cf
         n1tqyvu4ggFbGV6Y4n+3DOqU1XI6sE5C6ggOLgyH9qsHx8HQh0zBNif1SkEhLfvBekzA
         JZbefyIAiSnWrtJszlv2tjbwQ/+ccbdU4Y0RpI/NMZej9PhSW9hSnhadgC9NSS+VgwJL
         BHkA6s/WKagEq2toOwv8Yl4UlXEvPUyXjGCGbNwQGD3ebw/aZtBd3ChI4WcpqtmCfYdf
         EIfjYvG3nGLF/4bomxN1fXkMS+CKFt6WfWJw2OfrwfXsLKVcNpQsy8zko+cNn7wv2RhN
         S2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838151; x=1797442951;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
        b=gxrkLvAoRBdbVYNj3ElslbZjkHpzDCC6iFn9VkjNJY5RrHfAsGV+ScNBHlZYcW+ngS
         ZMCfzV3HyDqXLwXbQGPtizOttlnWfi6AZpOu6gcGAF+0D+KOXY5QvbP/V90k5xkloTaG
         2Y75/DomF89ozb0RxVViXcKBODjGH775EO+YbysNFYcUfw+VIYPJ8Dh6YWHTW9jeS8kM
         LumHiB5CgkrdZBrFHuylPzFPpXn+FfYz0uxTvPS7abCTG/oSEg3o31G3oVaGO1l8fpJR
         uOU8wSlO83q9W/2OK9jp2Mqa2n2i0fh4nhawvrmHEOsZ2JkUIJklso+BMC/MX+uNIgpO
         /XzA==
X-Forwarded-Encrypted: i=1; AL+hErFDhNdKmklFwXvFZBVQ6E+tnmINs0CTDRsEUdDRZDfZjFLoXggnX8hqzNWz/IXfMLgBrAiTYTVQA0pjVA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/N3Zm9H//rr3V4gCa2jQmWIb79CrIFqoOGylQaLlhKbYGs/WtF
	3LiDTmOXzRC1cf16io2JOjipjX0pKbRZsbRtPx7ULsgBn8NYsLjr7jzo
X-Gm-Gg: AZFdTZc7oNAkwPQNZ5w5BA6Tq95SSdOfmlmQCgVxCpMgExFuCAJGbpD0lhf0skICXxL
	fwRxCXmi+igd3Pq8WyVCsTrOfw9wf438Dx3io+X84qM8GZtGrgeqVnZUH7jaybGM9NYfBJth8pC
	PLa5PmxwmwFzqS0xAi/Hj7KR3dlryrKrCtZNn9UwmKnhVzy2CthlNc7QtDsbyaqqh9eLM3ktwd1
	EZsgxjeY+KGYc9mIOCoRhx8Sjvv9Cg2A2+PuGIUGOaouBJr0LwqczjdOoRRjSYzP/ellWCgSmLd
	4e6PcJ30v0EzMjkm6Ojrg0rB+97stVnDhcRP/Hvfnh6hZPFDIEeyDiH9PYD7IT54OUpRYE+9yoy
	610277+9QYqJ4WuIRbcbMgGsraEBY6n3n0npLT9M0hpv8dw6johDqCREI6fvq3+U18kVSecxpty
	XNDTYI4IgCExBGLkeEYgiYZE2q/cg0e3mHtyZBYWLnbp3uRmfD3OFmEadJf8r5QblvIJfkmDrj/
	b/hFxDesFe9ixBpZ6o/0kcBFTeqaKvTTbdJTvBSWSkvUrk1bWtxC/UbomGvZlJy8PKG2wIzW1Ic
	Gz03j9etihMz0yqDo/Kf3rnwcaU9qCui7n95AsiZnrVHou5NGF8lvkgxmpwP+vrdz4+xl/JCws1
	ZsmabYkpl5EXliJTElvHr5+6Wa5SOR2pCZZriPa3EHkocP8EhQQWvWTWT/I4pfK4VJlBkG/etvt
	zQIJwv5EqHKPITjVmHEZNjuy7DX37YtglY/UpY/XX4i5B0HdF8U2mJ3WM4L03s3duMwI72yC1e5
	+RD8XwaVMzhVfY/xKQQQ9OJ2BPY+1FgkE/75vVnPIpxKKkW3WKEZP73RLf2BiZBiw==
X-Received: by 2002:a05:600c:870c:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc19d9d881mr3728735e9.14.1796838151055;
        Wed, 09 Dec 2026 09:42:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e58esm2413235e9.14.2026.12.09.09.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:42:30 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: wens@kernel.org
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject:
 Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in
 common dtsi
Date: Wed, 09 Dec 2026 18:42:29 +0100
Message-ID: <2mk0OT7mQT2pOBzj9kgIkg@gmail.com>
In-Reply-To:
 <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
References:
 <20261204171319.745792-1-wens@kernel.org> <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
 <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne sreda, 9. december 2026 ob 17:41:10 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> On Thu, Dec 10, 2026 at 12:30=E2=80=AFAM Jernej =C5=A0krabec
> <jernej.skrabec@gmail.com> wrote:
> >
> > Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=
=8Das je Chen-Yu Tsai napisal(a):
> > > According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> > > all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> > > than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8=
 V
> > > vcc-wifi-io regulator.
> > >
> > > Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> > > and One Plus configure Port G for the correct 1.8 V bias, and drop the
> > > now redundant override from sun50i-h6-orangepi-3-lts.dts.
> > >
> > > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > > Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> > > change pio vcc-pg-supply from aldo1 to bldo3.
> > >
> > > This patch and commit message were drafted by Antigravity (AI coding
> > > assistant) based on the board schematics and user direction.
> >
> > AI attribution should be only in cover letter.
>=20
> I'm getting slightly confused by the rules. generated-content.rst states:
>=20
>     if a tool was used to find a problem addressed by
>     a change, that should be noted in the changelog.
>=20
> And changelog in this file and submitting-patches.rst seems to refer to
> the commit message body, not the footer after "---".

According to https://lwn.net/Articles/1099594/ I understand that
it should be mostly in cover letter.

However you decides, RB tag stands.

Best regards,
Jernej

>=20
>=20
> ChenYu
>=20
> > >
> > > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> >
> > Patch is correct otherwise:
> > Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> >
> > Best regards,
> > Jernej
> >
> > > ---
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
> > >  2 files changed, 1 insertion(+), 5 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.d=
ts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > index 06d872a78ee5..4c500ccc34ba 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > @@ -125,10 +125,6 @@ &mmc2 {
> > >       status =3D "okay";
> > >  };
> > >
> > > -&pio {
> > > -     vcc-pg-supply =3D <&reg_bldo3>;
> > > -};
> > > -
> > >  &r_pio {
> > >       led_green_pin: led-green-pin {
> > >               pins =3D "PL7";
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/=
arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > index a6e9731b4e2b..0fe3e417f134 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > @@ -116,7 +116,7 @@ &ohci3 {
> > >  &pio {
> > >       vcc-pc-supply =3D <&reg_bldo2>;
> > >       vcc-pd-supply =3D <&reg_cldo1>;
> > > -     vcc-pg-supply =3D <&reg_aldo1>;
> > > +     vcc-pg-supply =3D <&reg_bldo3>;
> > >  };
> > >
> > >  &r_i2c {
> > >
> >
> >
> >
> >
> >
>=20





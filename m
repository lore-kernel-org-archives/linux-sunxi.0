Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760686;
	b=l1afNow95N1Au+3NxaogZYuOSANzefxAH4UK2Am2vuyYd4oqofau4ZsBEsyFrSFbveTT
	 ocAEwxjzy/5d6I5hJQGGJ/JlLa3zLEhgiZHgYACfHiJNZomgW/m7rnmFVOc4iLTwaX4Rr
	 wnLvXU4BSAKG2NtmEY4srgUCjCM1BRqE+xvPJU5zNhueRfUk7g8LTevIK7zEEkzMnBa01
	 Dj0USb4GrOuv7vnz1A7ViJ2K4wLVV5X8EL6fpHkZA/jlu78xIW7JcKTvQt90n0yB1dZ1t
	 DuII08twVPyMoeGimvkare42XtiBoJ/9aFkM59j1Fccpssm6Xn3dsY7UrubozvlxNtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760686;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eIVlE75G5aAPJtEN+9tfDWbw0uZ6K13ABaY38Wh+jgA=;
	b=Ux6VqsYds6BTL5drGC5h5O26SRBCyy5WvNQr5qbIyuNL6CCCemmTHzCbDWl02eY3XHAA
	 cxvd0QAvRy9dybUIHfBL+VfwLOd2WgOhIgO/UBf9lN3PXRlNcvdo5I17TPvv0p1TMXX3t
	 g8n+7vzQ4qgdQoz90SBsjPykXOrOX82f41QrHFpFMBsT2GE647HSFCG8Jw2VuM0HEDsOZ
	 Y/qf1esHbifVwk2EXg2s35rt1zSqTEvAh/c0mnRRzKbG0rk/12vMv6vr6K1ZDsyp1XvTi
	 hA+O1f1pY6XXyRSo8Uixm6D22AVIBgyViPcdr1GSMtMh5RpGHDYWW5LXT0NiOyi7utA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M++w2Tmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EAB606A325
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 09:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M++w2Tmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6621F000DC
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 09:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760686;
	bh=eIVlE75G5aAPJtEN+9tfDWbw0uZ6K13ABaY38Wh+jgA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=M++w2TmtMdFclDBR6Kiw643o4ASrfech3rgec614+1WIYbXlhrR/SUzBIidhu35MX
	 1BmnuKP8NQq1peiraeVtcmQKvHkwTOdDpl6cZR2OlWGLLms01BZhPhgkGe+Cotp/mP
	 eGE1pKFWt0b/OUMf1dHwyhS9i5w5Ga0wXFiVL+2VntZSLJ0WvO8hjILn1xvkIFawUl
	 20LTbGHcmMgkXMj/B/niDfrIGqcARM+yw5XbNopGSIrC07qfpLa+BMfELX9oBd/eB7
	 vuA+1yxkpd4Y9PEO/6alP5vevr6qcjQM2hP/50sZRg5hKAU6fR2zJyFp7Kv1+tgadH
	 /HBEQdw8PnDdA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso19334941fa.1
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:58:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtauznATnNxatzcRbnk9DzaFGeDLoAKjkCEqhS6su3Vg3YVDfjy8hxcFoANnG/ev4NE+kk3TTOATvG6g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVDkdbDYTkV+L/cvzMXpPTskTKKbFzMrqF2lJD7pqtVLZKCae7
	iDIHnG6kr8Q3yxjHGFEKG70AXDFc2HM6qmk0GAcuoXlbrs8mBnUOqKoeJftxKtzoBINk4JR5uFR
	x7DZq+aLfMuChC1plQ5RAus0dnSG8/T8=
X-Received: by 2002:a2e:be0e:0:b0:3b0:2ea:3cf4 with SMTP id
 38308e7fff4ca-3be7cbaab94mr9001041fa.8.1797760684791; Sun, 20 Dec 2026
 01:58:04 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-1-6c4db198b44e@baylibre.com> <sashiko-outbox-276177@kernel.org>
In-Reply-To: <sashiko-outbox-276177@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 17:57:50 +0800
X-Gmail-Original-Message-ID: <CAGb2v66gBJy=nz1R+UN0-cZmyk8=b=tkKM9B7yXwCNeOt=yFew@mail.gmail.com>
X-Gm-Features: Aa3M54oNEY_TEVYav52H17QEAAcVbAx7tapveS1yelFQ7hfz_rU2Z7nyI78bskw
Message-ID: <CAGb2v66gBJy=nz1R+UN0-cZmyk8=b=tkKM9B7yXwCNeOt=yFew@mail.gmail.com>
Subject: Re: [PATCH 1/3] arm64: dts: allwinner: sun60i-a733: add dma support
To: sashiko-reviews@lists.linux.dev
Cc: Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:23=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: a733 dma-requests exceeds 6-bit DRQ max
>   in sun6i-dma
> --
>
> commit 15c5c7821aac3ae2cb9fe5007684c1c935f73b3f
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> arm64: dts: allwinner: sun60i-a733: add dma support
>
> This commit adds the main DMA controller node to the Allwinner A733
> devicetree and wires up the DMA request lines for the UART and I2C
> controllers.
>
> > diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun60i-a733.dtsi
> > index e2222379765c6..108eb31031095 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
>
> [ ... ]
>
> > @@ -546,6 +586,18 @@ mmc2: mmc@4022000 {
> >                       status =3D "disabled";
> >               };
> >
> > +             dma: dma-controller@4601000 {
> > +                     compatible =3D "allwinner,sun60i-a733-dma";
> > +                     reg =3D <0x04601000 0x2000>;
> > +                     interrupts =3D <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH 0=
>;
> > +                     clocks =3D <&ccu CLK_BUS_DMA0>, <&ccu CLK_MBUS_DM=
A0>;
> > +                     clock-names =3D "bus", "mbus";
> > +                     dma-channels =3D <16>;
> > +                     dma-requests =3D <64>;
> > +                     resets =3D <&ccu RST_BUS_DMA0>;
> > +                     #dma-cells =3D <1>;
> > +             };
>
> [Severity: Low]
> Should dma-requests be at most 63 rather than 64?

Technically the value given here is what matches the description in the com=
mon
DMA binding: "Number of DMA request signals supported by the controller".

But in the past we put the highest DRQ number in this property instead.
It allowed slightly more efficient memory usage.

Also the DRQs only go up to 63.

> drivers/dma/sun6i-dma.c treats dma-requests as the inclusive highest
> 0-based DRQ port ID: sun6i_dma_probe() stores it in sdc->max_request and
> allocates 2 * (max_request + 1) virtual channels, while
> sun6i_dma_of_xlate() checks port > sdev->max_request.
>
> Because sun6i_set_drq_h6() masks DRQs with DMA_CHAN_MAX_DRQ_H6 (0x3f),
> port 64 passes translation and is silently truncated to DRQ 0 (SRAM).
> It also allocates 2 extra virtual channels (130 instead of at most 128)
> that sun6i_dma_tasklet() scans on each DMA interrupt.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-a733-dma=
-spi-v1-0-6c4db198b44e@baylibre.com?part=3D1
>

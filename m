Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760777;
	b=jrJsck5Pbpfugvdyrss5pZ20Py389a7M6s8Q1XjYawdTEGPhkB90akhcjntlpphFbCU9
	 FXGTROMGqF/yd6F2dZy5dHTeVwfzBkYtmT28b9ZrJdcxhOntLVihFw9D4Z4ywAofxWMXu
	 r1fulvSU+3Z0Q5WwBBrdNan3P4lqVx/OWz73rHY3L+sT5LXcaSWZXAN9gAbCcFdpPlMcV
	 GRQT0P551ZogI8/dXytQSCtYmDhEmGEW/ZPuy0fvLEoudxOcQghRNQ2G1C3J3vxlQEhdJ
	 la57JPfvDDq1hvelIF7e1sPkwXnBOEELWVNhIKj9EZN2ZBEIXDlimeYACUI9ZYQHSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760777;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EdQ6T+rlDmSPsqxDfZYd0+WrxluH4z+JlHt+edqPjRA=;
	b=K6FZKbfqbVSBVsHf/+eY0VevJ3CqLVQyfwS0f9nH8z1LjPrKa1Fq6WPMglZolRTf9cEL
	 EDBeK6iI/Lwu3RFL+SvuJpHvp1d+PUbrnTfphihPBXl+gPQ7XxOUMMLBWuaTzsbVtin9f
	 mN7sn77Dgd18Kf54FOjdrjqhLVfS3ABZruiMdE28QFGcxpcEVrM7OU/G7Okl1bqQRMo6B
	 tpVUWT8XRCYp4yxiHDiX1zedgSaIRgnKGF6vzD9SRexcC7X0AZL3a4BkR8goLIZLkleTd
	 LswJS8AwT5HGQct/kdwZ+XXlMIhhjVezB14fthNMkyRH7ctqJk6diQmyC1B/nKWk9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpzM0AXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD97606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpzM0AXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84941F000E8
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760777;
	bh=EdQ6T+rlDmSPsqxDfZYd0+WrxluH4z+JlHt+edqPjRA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FpzM0AXR+3/a1QX0SvEuCsrcIpuzrVQ3+hfh8/xEpqM7s9ENq2GMN1hJhDx5uMACA
	 i0aS6UgBWudy3m+2WWabtih07fnMKsn7bdquCLUGl23BNrS/mt5rTq4L+lD6SoM3O/
	 WOjSqnzswWDeTNX6I80K2uAoYHCCYidlVRaTxlTwb+qFgR32oVPY8VaaKC89n8GqrP
	 wpXhjfPJhai+uiAzYsL46z3t96MBH+pMVjzPDzTADF1zymPbaNHzgWObXc3RWTkIA6
	 kl6qHCudD6owWUUg/2kqeK2MmAecYMri+j1qGFn0Mu1VAN6l/bIggi/r8gGhQHEA9p
	 g7UIrIMmrOuNw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso15443851fa.1
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:59:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLZsxTmnS8wUjP+n9zlaNZy3JxSe9pyCTAxkZaTkUM4ZOYsO+OY6c6u94TMqQJKplya42n9CMrmo1n4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLqyEOoCH60qnNl3eZit4RG5ih5ov1lO9PT4B7ust4S+vCeaHB
	BMHH7ELU1X5utV6M/YTnG0FyPrymTdccABvEA1vbgKZP28Cw9FU5s7vb7GxmfZIWJ3YSdqUjiaY
	lMe5PkB3Zl7l7gXXHsM5FzUJcDt+nB44=
X-Received: by 2002:a2e:bcc3:0:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3be71d1eab4mr7837031fa.4.1797760776036; Sun, 20 Dec 2026
 01:59:36 -0800 (PST)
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
 <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com> <sashiko-outbox-276156@kernel.org>
In-Reply-To: <sashiko-outbox-276156@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 17:59:23 +0800
X-Gmail-Original-Message-ID: <CAGb2v66PMhuQTu9_Ya+LKE1C_yMtD3GHxaPY0s7icHRmxRdnJg@mail.gmail.com>
X-Gm-Features: Aa3M54qfLl3Asi5liJoB4UOhEmDk6MjSfHp5rmophWo97UqCw3MVEW-Sk4ucmNw
Message-ID: <CAGb2v66PMhuQTu9_Ya+LKE1C_yMtD3GHxaPY0s7icHRmxRdnJg@mail.gmail.com>
Subject: Re: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR support
To: sashiko-reviews@lists.linux.dev
Cc: Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:19=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: deprecated #address-cells/#size-cells in
>   flash@0
> --
>
> commit 9bbc657612d5309e4e2f3c94047ddfa6122f4817
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> arm64: dts: allwinner: cubie a7a: add SPI-NOR support
>
> This commit enables spi0 and describes the connected SPI-NOR flash on the
> Radxa Cubie A7A board.
>
> > diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/=
arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> > index d3f2709d6de23..4584146f313ed 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> > @@ -372,6 +372,21 @@ &rtc {
> >       clock-names =3D "bus", "hosc", "ahb", "ext-osc32k";
> >  };
> >
> > +&spi0 {
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&spi0_pins>, <&spi0_cs0_pins>;
> > +     status =3D "okay";
> > +
> > +     flash@0 {
> > +             #address-cells =3D <1>;
> > +             #size-cells =3D <1>;
> > +             compatible =3D "jedec,spi-nor";
> > +             reg =3D <0>;
> > +             spi-max-frequency =3D <40000000>;
> > +             vcc-supply =3D <&reg_cldo5>;
> > +     };
>
> [Severity: Low]
> Can #address-cells and #size-cells be dropped from flash@0?

I'll drop both when applying.

> Documentation/devicetree/bindings/mtd/mtd.yaml (referenced by
> jedec,spi-nor.yaml) marks both properties as deprecated on MTD flash
> nodes, and flash@0 defines no child nodes anyway.  Keeping them triggers
> warnings under dtc/dtbs_check.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-a733-dma=
-spi-v1-0-6c4db198b44e@baylibre.com?part=3D3
>

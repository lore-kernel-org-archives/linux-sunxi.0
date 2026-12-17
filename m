Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540016;
	b=srjcTZJhIn3Cp5vJVlnD2p8hx5t5gwffXAKqydbrswbq4GJB2Y8viISYpnf8UtvPWg0c
	 USF1KSnwdMHH/5nrxK52ey8DsghL/9avzSF3ef2RBAADkQc8uh1SQ2vVW5YBYbbpRorrE
	 cbEuQypwu8GkvHfK6GSLIw+g16sPFI2lx0qiSA31e4pEb2nBL11plnMh3/1Xev7CBN8Ne
	 5NRIlzy0P4r/2g2hKCDSONwJFHk2Gvyw6G2IGkSymWJjj7NvwsNFQQxs19CkUsDvm5Y+k
	 x8NfsPFHuedmkNfWsYH5WynIKZ7ri2ogsl9XSH7dJxK7MPrTIU+wQQYPX3dwdYK3FCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
	b=G5TATizhkh+MAVIcnp3Cus4JwYzMuyxy9gWIGxkEaEAbCg/axE//zDE2J8jMdcA1oPI2
	 t/rJjTL9mR6IWeclaZkJ8bQe51y4RubsgJumexfGz3uYcC/2h8gNY+pQZpXVeyGlapagC
	 OuAvPOZNwsYXdgGKkZwERottsbvoX5SO+WnscwdefauOVOJMR+oYRJCCZNacJM3mhHHpn
	 xs6wzb/nOBJ1C0WPLy/pj8WZTpD2fapQGGoMyVWqmlu9SIZSB1KOOdQO0Bs3vz8hIhk4c
	 NE6WsJH/ZcvHpqhvNIXbQOD2ohLXRHOtcoHKaWlh2/ABPiGEEYnVOctQtUO6q4GOO1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXQ1COKV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB25606A33B
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 20:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB25606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXQ1COKV
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so390548e0c.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 12:40:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540015; cv=none;
        d=google.com; s=arc-20260327;
        b=kXEyHKw3qrY2NHi60uHGXETd0FXn+DHJko2UMNtusNwvRpphJGcrEBRIfwfW2SONQc
         6ovd6WSz2lUgLHljFmWhFgyNdDOkTo9nfBiYM4al1sr0zh6ghedV9K5ZqKU/xegcqy73
         8GkfmcNZQavUU2SXn9LFuoZUO8KrWqotOsPKHe6fCCT4EllzbpPEqk0ExAPO90BF94Sq
         uK4fqIuOgag8BXTrVxHZ3hGgg3OJWM/bVP3v99m+vSodi8CIqWRcyxPRpwxaiVguS0m/
         gPMdb4ACNHtWV/eC84VgXjQ/BanQGD9KJjAyydmh3gPDhUGoG/F2ZrmfzoqUkz4R15t+
         K/XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        fh=kI2mHvmlKm9ReTJqSrNRhlq5qb6YHET6g+eaU5k0AfM=;
        b=Laq0cNN7e9pziCWx2s734Avr1AQGWFHZS1hMUmwThQqX2th7tO3GEMlmSh6O7lNGWL
         m4Usib+9pT/+/eVqXCuXmTuf6aEwkuIVTZ2MwLoGC7xC0sPh1ArNpma9MBzGyxaMiNEa
         4mLmIxjJzefIrDxeahBu5PIREBWy/co4+var1nSMwL37YUf9OLqXyOSm8qsvA2SwdSw1
         PlvBC51i64sx81sCI80IT7vud/2/B2FvVd/nZKhRyAaU9A+lQtxKYB68XJn4rUKaKyuH
         IHN92UCh6g/0E593YJikvDxa8xe89u3glH+Rc0QARXNT506hNgQoMfwQ+F/lcxm8w5sP
         hOHQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540015; x=1798144815; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=LXQ1COKV25UejqnJM0I9ZRuBvroZBqivlfNsS3vuG05xFihOCmC7oGrLkWhvdc8ilU
         1U97X2Ut/akyLatcc52ZUl3vbc3qFh2xdTodKPZBCdvpNaPGvGbn3VOAdVFHrZI1sVVR
         ufliPMhCQszPiexXSmN61SWXcopue7f7h5OTPzTgS5z3c2zY/Mwslv18l2Q11nGAXpwm
         7Y6/D9/a/uAK7UhaHryotDEYIIlOWhGqas6SQhNteLVIvfsVuKy/oZEwwK0oVWDzQfby
         Q4i9kSWY7l77T11CL8ObVdVOMMy7EW8+C4Nhf3e+V5Y7+Q4CpgMJYVdbih6WpgEaZeE1
         3T3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540015; x=1798144815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2kuu0C61k59pRCtI0i4jVLDjosgChY1JBnVz6x2Vc24=;
        b=nZTsnVTN9OxiePG+t6f3RZLhvxltlHOhnnaK3Di11m+oKzFhFXxgsBbnVJx8ob0ioF
         8eg6sfY0IKlNMDW+aFVom95mRXGnfipAEJI8Vx9R0Ro+44/sTPrrqOEGdNm4biOyCrrp
         +3c2jNz8NlwZaa6p3Ehealv0aVawDyIusPFHQ/tNJp5rNx7zBtA/UgAD5xvNpol+60g1
         ldBGglvRWZuI6Q08mRaVlE2m4CtdXjuX7WyGhlGGRcaRDP1/31FHkxrkSayAFjkz2z50
         iyrWz1oM17Zxl3aiOm9xCw7FyxAPMkPJ7plfiek6lzTZ9vn/TDXTfYGjEnDjCVdy5QIR
         1+Sw==
X-Forwarded-Encrypted: i=1; AL+hErGquNmhTpIHZydFKGQ4uXtIER6YQ5tt2HiqIM5igONpsSVhubWDZyqEktCRiMDeE7VPv5IbBMUG7LNT/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHSzs7r2QlgGHJR/EXau55eGi3I7mXXysZgYfPu7gIGito30l2Q
	vIAlatEdaIG9Lgg0YzCwHcsJV/Fgo8CalB0GI7XcChCpcorQTYL7PRZS9eCA9IXrm/HjpzR6lSE
	Jt8xCOTPep8udlY1iO4cFx5mvVmj9KuU=
X-Gm-Gg: AZFdTZeJbXyITnlM+T7rxi4oszqQU8Kgbfo2Th0Cn226zVgFJOu8NTBaw/n0pHpRfi5
	ZWuPfJlpx2a6nFTY055fPt3IhajkKrKXv+uENjWkgK83phe4m5tZnBHxYD1LDKDRAehCmRP9dvm
	xFmfuOdzFOlzL72y7orj/BW36t8cggSChMmhrujf9ard3mxWfNsJTHkxXLIjcyjmfMB6DAjLAMZ
	NR/x95pjpZEmDK2TcPyEEgJyDc1VsPvdfP3K9nEzWS/7BkZfx5H5bG0EGCi+wngHGqI741OVzQH
	u1YcUvk6Mob6pff+HSYoIC9pA5M2s5IKM2Oc2BhEHEIZZRXuReXJ12ZgBkQCwYVMNuq6lgmEzKS
	1QNyr0psoR2g8mH5dFwIQGj1c+FpaJdtIGwWR2DH9rvRC1DZbK6gV28EbcIAY8JbL2Kr0AFlN41
	8psukOk9laZ/i4OOo9PjVPHcv+4H2X70SoxyAYjkO5mRjEEYLW5VjcEvAhDlGxtbA4/mTLEUR6i
	bYIllBmtIbfFQXqNrgf4JXx4LPBXYD+b29bU+KgirtYryL7ehHJ
X-Received: by 2002:a05:6122:ec6:b0:5f0:3a96:d156 with SMTP id
 71dfb90a1353d-5f1bfb65087mr1768925e0c.7.1797540015202; Thu, 17 Dec 2026
 12:40:15 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com> <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
In-Reply-To: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 13:40:04 -0700
X-Gm-Features: Aa3M54phfNFWBdfQhZ4X7ymQM-5pPDc6gHV4E4AexVKvKHhanjjp4myNbJTHT_g
Message-ID: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: wens@kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWa=
re
> > component parameter register does not report the FIFO depth. Its option=
al
> > register layout also differs from the generic DesignWare integration.
>
> I had my coding agent go through all the datasheets I have and also did
> some testing on the boards I have. It seems that the H6's and H616's
> UARTs are the same. So this generation should start with H6:
>
>
>   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
>
>   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-=
uart"
>
> I mostly mapped out the basics for all the SoCs for sunxi using the
> datasheets. I'd prefer if we have a bit more time to do all the SoCs
> together, and not have to have awkward ordering (in terms of the history
> of sunxi SoCs).

I was keeping most separate just to avoid too much churn when
working on this series, looks like it's merged now so I can try and
prepare a followup adding the rest of the SoCs.

Should the driver itself have SoC specific matches for all compatibles
or just ones that need different compatibles due to needing different
size FIFO's for SoC's without FCC based FIFO sizes?

>
> Here's what the diff would look like based on the current information I
> have:
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml
> b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -51,6 +51,30 @@ properties:
>    compatible:
>      oneOf:
>        - items:
> +          - const: allwinner,sun5i-a13-uart
> +          - const: allwinner,sun4i-a10-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - enum:
> +              - allwinner,sun7i-a20-uart
> +              - allwinner,sun8i-a23-uart
> +              - allwinner,sun8i-a83t-uart
> +              - allwinner,sun8i-h3-uart
> +              - allwinner,sun8i-r40-uart
> +              - allwinner,sun8i-v3s-uart
> +              - allwinner,sun9i-a80-uart
> +              - allwinner,sun50i-a64-uart
> +          - const: allwinner,sun6i-a31-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun50i-h616-uart
> +          - const: allwinner,sun50i-h6-uart
> +          - const: snps,dw-apb-uart
> +      - items:
> +          - const: allwinner,sun60i-a733-uart
> +          - const: allwinner,sun55i-a523-uart
> +          - const: snps,dw-apb-uart
> +      - items:
>            - const: renesas,r9a06g032-uart
>            - const: renesas,rzn1-uart
>            - const: snps,dw-apb-uart
> @@ -59,6 +83,13 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,suniv-f1c100s-uart
> +              - allwinner,sun4i-a10-uart
> +              - allwinner,sun6i-a31-uart
> +              - allwinner,sun20i-d1-uart
> +              - allwinner,sun50i-a100-uart
> +              - allwinner,sun50i-h6-uart
> +              - allwinner,sun55i-a523-uart
>                - allwinner,sun60i-a733-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
> <------- cut ------>
>
>
>
> > Add a specific compatible to identify this fixed configuration, retaini=
ng
> > snps,dw-apb-uart as a fallback.
> >
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > index f380cb0237a9..35555f3bd309 100644
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -59,6 +59,7 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,sun50i-h616-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> >                - brcm,bcm11351-dw-apb-uart
> >
> > --
> > 2.53.0
> >
> >

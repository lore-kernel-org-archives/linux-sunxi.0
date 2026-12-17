Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498250;
	b=IJ3DuNxdkvWUma43Iu5zwTjuEfKz0WQo55OcC2AWC3GMOHFiL4Sg1UmFdW9+gXIbvl1h
	 ZuQxe2j9ge640VPpP/S9hSXEE2PP6byyC4y5VRQ+F5EjqTrulAD0LBzpRijw9AcnGPLNu
	 oY7HlOsbp7CJFrk8GkH5EvDpuYDtRIdsn3otmiXjD9BdmuqGHh3ZaxrjzF9Uph0VUptDO
	 V7M9B1cn/IBYzoHVWUHm095ZhmoxJE6AEAhoba51YLRSIckDopiHPoSjVkIfvZhbJ4O6e
	 ET6K4YC6Aed5al0KJ9Qy/Ou1/s7tZK3kZ7xXru3taZsk6L9KxBIToTy+jSlz+IxrQpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
	b=VkhgRzMo7J3KMyLDY9tmgZjaef3kqzwWM1NDuyk/FhRwi41kyKbaNOb0u7Jo72hJcw2e
	 P62IdUPw/ar0rXYFZvacjy9rAoIklwrUG+hssB1wGhuWRP3qmejp0htr5YDGlFDkCFdLR
	 1kQ+GlfJgGBy0tlRpNYHybkIwIIvztCGTHA0SFqQXWX5HdPbOJ8sR0O3VmyrV0w184sQn
	 SUkr5Np6LXL/AoNLJnavQhLE9uhqdYCT+if6bg18YMvIyVKfhxxUS9ljw8udeUJ7WMNKo
	 LdM/Hx0YU621LQzrhnorL/2xT5DBIVG7UyTWRHbs0sOIpaJljB3BwbLvx4/NuGJhV+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMyKKDDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D65C606A683
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 09:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D65C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMyKKDDv
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a1861ba29dso324071241.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498249; cv=none;
        d=google.com; s=arc-20260327;
        b=Ph1ssYWnxtidwhwhU8H8FY5MEOPSMiMXRASdacZ+DiF123T/FBRvdm+2JOL7LLXMYx
         MXQ5kCKmOxd6xR8vmx7DOdKPoSCZqc/k/h2I2AyOgBBN7uENAVgOAMX86TdGkrZhbbEd
         6SeDDyFwHvmXd71iGhVRnyuG399C4VSFzmOrbsO/2Ovop0suWpk6X6P27xk0XH5PEVBp
         cmpt2DHyAj0hHXP3P1gwifYEuvNWkIG37hAk5d0sUwEqtom2Lxnp8X2u2eoofHKO7A1y
         tJj8KWNmiN6bP9DBUk4rR1jhFPvaGuDLu9b2Kqvt/JaFDfGFihrQfqmO6Wf6JPwyXhiY
         1rsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        fh=eUXGgSB7dOlUJIm2+2jRGZ+FUajhK7pqQTZFT31XafI=;
        b=Ebbmx9IZxLI7kk66SUidnj9XugDMEBwegwrBCBVByZ/A/++NAjnhk4Kzgd/2Ui/DhQ
         x5iT6iX8BEdcZpn7HF7VKhyaaxK3T7VuC8VVlvuPPUWw5or3WvxUWG966W/j8cvdeAWO
         yXbO1ZFbCxk3fpESh+jhmbTYf4EzqwJSGYSYm47UiOTb3kR4slWQuQPmaeA9bzDXiBEj
         nM2cvwfbkXBuziH009M7lYsRkh7/Vut/b+Hk2HzBptztDxPLNh1pX9ZCEPVm+KbqfQZe
         G4KZi1NOR9wHxKk02nuN2vUv8wWpy+KgXOUmjzk5d432Motq8AzMLqrEhJqz3DPck4mc
         3FwA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498249; x=1798103049; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=wMyKKDDvsCK3uVP7unswWb5gkCpTKWwV9051DjfWjICCAeKQlsrDPs6t08IMfuKBrE
         5Lg5wZju3puWJ6vzEJWQg+jq37i/Ov4rERqt7a9+fh57pY6T5kCL/6yXKmZPgoi4Vm4Q
         lJqEmRLTHa28p3067IYXQFetfnu0++WtsLegRnGMkDiSy0xzB0tM86/rYsgTEmAHaTJf
         7Dhwq/nJJGP9vhj0jveu8r8NiNHEE+F+gM8FILHRz2ihftJohKFDlnbEUdusRdR/vH6e
         Go+tPE4fZZ1O9gs+3xDyq3WwlExx3xcqIeveiJoYZaZNSsZmcF4fM2g35pIsGdysGzbS
         TIKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498249; x=1798103049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=yJ0mMZspMO1nCvQY9jhWQYI2LDRt7PJA0u3Hgog1Gc8xM2WrlH+SJvXYNPoOz3fWPl
         ycWZixmFgbwxAdf73QHbv5PCCf3vJFVKqRzth/QqHNcjgZAFSr9CkQ0VcYEwPdRiN84G
         rIQc0fVRPSFzANDiXp34QTq52AMNyYFhLP0X7HAXTKkJJiTvUa2BtMeyR4LKV8Cjb4y6
         NPO61k40ILXn8Eh5vrUzNcbk6DnWU2BNTb0bIa10qgO5Ft2G/+p4Y21/gclutWyZxvdY
         qq5gHzpVJqSHQobA7sog6QenhlFDUwl14Ec/D/tjcX0xQ8BIa5N1Oc6zpSkf67itfHQM
         m0Hw==
X-Forwarded-Encrypted: i=1; AL+hErHWmyAGNS1lyJjm5sjKavAJe3/g6X9gvLumva9i94Ab0D5mRMfsSKuJgzlVeMaHaTNsDzEW4oz79y/urw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHYqyClKJwnE8kUr+/6q9dqABqPQQ3Gf31s7DUp+zy7Z1nsbezd
	XKzUzrj1Cp0oEp1MNzlWiOlDmuW7hAvveegEJxtg2Wf6YQO8buikYVucFFiuQPuK7IXIGiyGWc2
	eTqbGzB9LlQhqvkmMBXpnLmgjT3CTBtc=
X-Gm-Gg: AZFdTZe4L3pFANMrcLa3y5N0ueia8sZ52zMWy2fmvwcZmXBVmxaL99Px24OHN8Kv2vH
	9ZYS7zhRERR9vMAp7kzaXpwXPgvq9C+ykSRcqjVlKNH+3+9MaG043R+bnkHV0AWzS8M353mZBR4
	BHJ7hMb750tqL60k7i3amJc/yKAHFh82vNwUvVR9uF/WudF7fQ0sr5MGHyatUkiL2o45njgsqlM
	zWuqm1msCAsKXgVXpTR/joWpD1l2F7eAAFa57yELxG8Ah3GhSAtqK/lcOH3aAsnJ8r91wLcMOCc
	kCj4bD3Rc9LFslVnD+7xp0ki/7r3OWnm0Smaj0XnLNzY4o4QM1X2xw2gPx/VNGs+1kpiJRMyF5T
	UsTSt3DZog5PZKV2vdDxx9vfBySNRo0iRq7ph2euMYfOUsFRm2/VjIXKvAH/XmvgfVxEmxwNjbx
	Pu0m8wY8es/OlQ+ppFSrAcV+YCUqAi7ZA3fOMKLUCHyJRyXoSSZ3Yw49TwVLfVYSDkNzJKLbI9M
	In3hiY2wJ+NrwQUIxrthuyQn/DeXXl68O87KiwomZGrnMhJk1Z4
X-Received: by 2002:a05:6102:3747:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7dd6bed8a48mr194683137.1.1797498249219; Thu, 17 Dec 2026
 01:04:09 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:03:58 -0700
X-Gm-Features: Aa3M54q_tB1UXvTN-tb4cMDQM2OvQG8qEL_VAF00MnD6NYJxOx3YPnvT7mgE5no
Message-ID: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:43=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
> register, so the FIFO size and the features can't be read from the
> hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
> UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
> fallback.

This seems like it might overlap with what this series of mine does?:
https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b2=
15cfdb@gmail.com/T/

>
> The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.
>
> With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
> auto flow control and DMA.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>                 };
>
>                 uart0: serial@2500000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -334,7 +334,7 @@ uart0: serial@2500000 {
>                 };
>
>                 uart1: serial@2500400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -347,7 +347,7 @@ uart1: serial@2500400 {
>                 };
>
>                 uart2: serial@2500800 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500800 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -360,7 +360,7 @@ uart2: serial@2500800 {
>                 };
>
>                 uart3: serial@2500c00 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500c00 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -373,7 +373,7 @@ uart3: serial@2500c00 {
>                 };
>
>                 uart4: serial@2501000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -386,7 +386,7 @@ uart4: serial@2501000 {
>                 };
>
>                 uart5: serial@2501400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> --
> 2.53.0
>
>

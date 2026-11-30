Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997851;
	b=XIM/R9tOlBAx96BAtxrsCij+blUJRYLPlsy5DtykJy4Gh/0GAhQX/VBcPNi+6hQ/Gk2G
	 Ew/rdCeoUj5xojdMyy4iQuCn73ECe5W/4teN0RY9oFKu/u4CbyJCPkiS1MkYycX3F1OvV
	 JJ1XXFDyqftYhnuwf5rnVca5d7PfOVkvNg7QtOZXrGJi4/vIFQK0dAfqizRrsF8890o1a
	 hY27AiVj5kShG/QcZ6S4SVWF5pWskKBMSgsCaSrXUEKxGVfpN8TFM6LlbpfCdle93lrCK
	 /e20W4ZhT2pTn6igeHsqxC9lpSFcR3KYV9kJiDoibzjP9kOCh+6Ln/ymo9m3TNHDCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997851;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	b=nej7mN94o+PvsZlITIMIrS4fx6W1rhe4Ptlld8sRfF5AqwmbDeWAh5H+//1PNdSYmRQu
	 3r4oTRiFnWJAd5JcQsP3ic1zBeq/KlQv9WwGr6Gm9d0w/j2vnHIpaFXPmIPJzJg5VVGzl
	 qbbxQ0webNwgCZ8vkWJEUSBhmoYE8D8soqmEqX+KoSi6S4ttp2vlP/3OMT6PBsUabYr3L
	 LpKMlXcdsZdz7LqmQU1d0AXXqPuJcdS5Xzw4jH3cEiKwyXSSY1kyGdw5Tts087YIq5AUF
	 a41csCtGWGgodj2xopORGkl3OzovlyxGr8PWczw+kpzI4qlqD2Vut9EdW85i8IuIlFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1763606A31C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEBF1F00897
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997851;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jl8tbzdFyyjoqVHxWbXP6hGlaJkBip61xSjvGVZnQNrugk/B3heVYVKHxo/sxom2K
	 cmwKIqSQDBi8MNKw1izlpYBrKBZOZGWqxhRP/0I74k1uIj3mUQiRUcyVIJrv3KCo8m
	 qPmtp6UJw/UnE/htJiqDNeReakKXTqogpunad9xU2fhRzvSC6h+0SgtfaTroFzrfZe
	 wUANfUX+pUuRt/dCKv8cr5Vh96j6AXCM5QIc9GDd6yIVdRR9utlGXmu+ldOfSQ0RL2
	 +knzKxACxcgDR5qrlssb+77Dz+/nTKCYqlBe4wPTMfd15xv/h+YTfaYkhXAGD+FZgW
	 aprTFrD8aIn9A==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c1479be604so7684796e87.1
        for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 16:17:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDSnJLbrFRS7IK0lV1l1lVrkADOjyhAmA8unoYSOWSL7L3JMKkx2tUdbVN0hmuzIWhnxxONQMGEFRUnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8FOGOS3FmZT32FrS7qDERehmJRFDTFCO2JyAtTVCPYXkj5FYHq
	7Wnr0VKxYspZtzdOQt4u7rLkfOEqaBJu+7ffc3b2zl95yjk2aGDbomx5rG8hVZkvcrvGsUS1srx
	ZztqyFj8nBbjQX2gBQpSg/7VBxZDktE4=
X-Received: by 2002:a05:6512:3c9d:b0:5c3:4a64:9864 with SMTP id
 2adb3069b0e04-5c34a649b6cmr1221479e87.8.1795997850293; Sun, 29 Nov 2026
 16:17:30 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:17:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
X-Gm-Features: Aa3M54qxcFNXIu09vtW8laKry6A9sxWDBvEBneedTVYeC43PWCD0afhUSELBQqw
Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>, Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yang,

thanks for your patch!

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> +       if (!np)
> +               return 0;

This is good.

>         snprintf(supply, sizeof(supply), "vcc-p%c", 'a' + bank);
> -       reg =3D regulator_get(pctl->dev, supply);
> -       if (IS_ERR(reg))
> +       /*
> +        * Use the OF-only lookup: regulator_get_optional() also falls ba=
ck to
> +        * a global regulator-name lookup and could bind a same-named
> +        * regulator that is not the supply of this bank.
> +        */

Is that a real problem or a theoretical one?

> +       reg =3D of_regulator_get_optional(pctl->dev, np, supply);
> +       if (IS_ERR(reg)) {
> +               if (PTR_ERR(reg) =3D=3D -ENODEV)
> +                       return 0;
> +
>                 return dev_err_probe(pctl->dev, PTR_ERR(reg),
>                                      "Couldn't get bank P%c regulator\n",
>                                      'A' + bank);
> +       }

I think Mark Brown want to look at this.

Yours,
Linus Walleij

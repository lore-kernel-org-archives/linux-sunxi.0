Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310314;
	b=cNf+e9HQ8tyju3eDzqaZLMPpHClHD+A9NNzg7ajmXmIvM+a7BWl4o7g9vjVYI5pBlPYJ
	 H3X8Nvi3RQdJDT+IXZubBmgHd/yUH/SuwZOF9vh9SJrCxUeRNgOCIDQ2krW2WOeu2iI6y
	 ogatWEFd2en6l6z4PCgfi8uXg57ZG20s65PPgH3OjHLeg5edVm5Ffu/FtBtpwuPQcILCE
	 xhc/eFD4dSrGHnNWuPAFebsLmHA5WJ6gZ5SpnfK//rJ/a8kCObN4QnFuzJcl3Ydg1dM9F
	 jyBOOMAB+Q/STyq3NHxH/xmpMKu7tZIKaamhllk8/Ar9AjKzZfANG/Vck82Eq3VUbnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310314;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+QCFVQwai9xr/Qv15FcN7lCnqWHNFkMgiuoRKKVb19M=;
	b=ZPE70BWCT0ATGpKiRixzprsyjLU2bBEPLxYmuY16Szb3+ArXUc4CaN/ZOWg8C1QKW2v2
	 oBdjElpj2I/yHDbrbDsK2dnMqJmRTxXz5qaFODUJHIX9g+Uwa2aQlxwmNZEWXxJUJ7BxJ
	 3/tpemqOHSjikcz5NJJ9ETPW+xcAPHWdmNmViPH8HYHLLVv4V6MW4tcO271i8KHtK4qTP
	 mqfityDzAbbLpoK69GG/8up1kvmD/5JwZeeuFT5zVxrRbzGX7+5vOe3Hg/ZeyLMXxhGav
	 vKFkOnMi1fFFSrJjGfhsPK+P+bBJyUSg/24xKp0+PCi9Ti7IkzZWPQMagbqa5wJ+Asw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj8AVtKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80252606A33E
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj8AVtKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E5D1F00926
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310314;
	bh=+QCFVQwai9xr/Qv15FcN7lCnqWHNFkMgiuoRKKVb19M=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Qj8AVtKQLMNbjUPfis8nuUnuZImtmUwEp52u/R14XnpGhsUqJX+eYC3QDu3GqoOQg
	 wfM5cDMQC+E5CxH8wUgWp9VSjTWvc9Pg3YwUinzHfYiomm1iimNZ1UumowMP7h7PR1
	 M+aLzHS57rpkZBabwHZnhYi+0ZHNISg+SB0NP2cG+rfXtVk4+A39bcM00a79gk6pVA
	 p1e/B+Rdm+/sdHl1jbeT1WkTe0RJ/xSxHRpe+iCgi+g/92iqVZsXDL1vhvCn6/GhsX
	 L+tDLlfDuamLRdFzda6SF/ja8hnPAycRgMzKQUCJTpdABkq2bH7Tmt7mWs2h09RwCs
	 NedyJNSqrLwwg==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3afeb9b1549so14842891fa.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 07:05:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4ZOIQfZRA8cWv8T9ZndWCU2xxlFxlolFYAG4V7etfRALeJPxqclgM2zOhl/XVMJ2/sjKqdR5thCe3PA==@lists.linux.dev
X-Gm-Message-State: APuU4Z94VCZDzmRgBjJr4IdrZWPEhRSmw2nUSk9oZOrnBvzEzCG+zTJi
	IiPPh4VRy/AV9Rs/PFd+N92OzAzAsNLxjo8JNUj3IqD+GSLaxmqpFnD+tv7E4JlF0vZlSub4TDS
	JjtjtTgKl8GPkSKaO2aQsmCjgOz2kjBk=
X-Received: by 2002:a2e:b8c3:0:b0:3ab:2d6a:1a18 with SMTP id
 38308e7fff4ca-3ae7f9d94a8mr137708871fa.10.1796310312540; Thu, 03 Dec 2026
 07:05:12 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:05:00 +0900
X-Gmail-Original-Message-ID: <CAGb2v66mvbLmBFpHZuF+nU=DG4TSAXVKBuvqE2o0Jikun7ZARw@mail.gmail.com>
X-Gm-Features: Aa3M54r-EkLlAMZHFf4_5BUqKNZd9XkA8Ha0QR9Ky2u71_heuvogdtMyULdGjd0
Message-ID: <CAGb2v66mvbLmBFpHZuF+nU=DG4TSAXVKBuvqE2o0Jikun7ZARw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:36=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
>
> From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
>
> Add the device tree for the Radxa Cubie A7Z, an Allwinner A733
> board with LPDDR4, a microSD slot and a 40-pin header.
>
> Enable the UART0 console, AXP318W PMIC on R-I2C0, MMC0, RTC and
> green user LED, and describe the board regulators and pin bank supplies.
>
> The device tree is based on Enzo Adriano's Cubie A7S board description
> and has been tested on A7Z v1.11 hardware.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> [enzo: use regulator-ps-output to satisfy the DT schema unit-suffix check=
]
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since the DT series v5:
> - Bring in the standalone Cubie A7Z v2 patch. Rename the PS supply
>   node to regulator-ps-output because the -ps suffix is matched as
>   a picosecond unit by the DT schema. The regulator properties and
>   connections are unchanged. The hardware report is in the cover.
>
> Link: https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.p=
edrosa@gmail.com
>
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 349 ++++++++++++++++++
>  2 files changed, 350 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.d=
ts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index 9d1e740ff19e..62fab1d727d0 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -70,3 +70,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> new file mode 100644
> index 000000000000..049e6b67c23a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> @@ -0,0 +1,349 @@

Some comments from my review agent.

[...]

> +       /*
> +        * Discrete SY8089 step-down regulator, present on v1.11; v1.10
> +        * feeds BLDOIN from SWOUT2 and CLDOIN from PS instead. The schem=
atic
> +        * names this rail LDO2V5-INPUT, but it is set to 2.4 V.
> +        */
> +       reg_ldo_input: regulator-ldo2v5-input {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ldo2v5-input";
> +               regulator-min-microvolt =3D <2400000>;
> +               regulator-max-microvolt =3D <2400000>;

> +               regulator-always-on;

Apparently we do not need regulator-always-on on uncontrolled fixed
regulators. The OS should just notice. Linux does. So please drop it.

> +               vin-supply =3D <&reg_ps>;
> +       };
> +
> +       /* PMIC PS output, fed from the DCIN pins. 5 V is nominal. */
> +       reg_ps: regulator-ps-output {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ps";
> +               regulator-min-microvolt =3D <5000000>;
> +               regulator-max-microvolt =3D <5000000>;
> +               regulator-always-on;

Same here.


ChenYu

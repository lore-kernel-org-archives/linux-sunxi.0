Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310845;
	b=rwMJfPDTyFIAXq/ay+gJMqP65mV9NuiVLqhD6lFgolm/0xAgLXamwzVVOPJBbOz/xBUQ
	 G3Ju4uVbNFXDDeVZS2eZpf2XBkP/LNMvXIwEUDH6FiUJKxWg8AFD5brRfPt5nOeJQkSZr
	 dZ31iWJXA+CDX/XGXeBUJx2iK7zjEK/j9xNHtV2VQcYRs/EsVp8tPkhcKRO6aDBWBgOBq
	 bAIpRB0+Ycp2B2bt9nx3AiRdWl+tmkE/FOvXdhE4OgjMGjk7GlzIGQYM6erNaaMCuKNG5
	 VtBye8P2T8I+krziVl7p3JekwPRzIjE7PMSzDzh8bpm1sM+ycDV76KvloTpIvCXEQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310845;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	b=hktxFelik2TLAtmHhUb9LgjZhL5lDjIGyFNFnvo01a7Iemt3i/6tOIBQXIqaBCJhvapN
	 V0KDD2COfmm2ZiyEmI4btuGElNTSirkAjrpwdJAmYqQ3ns9j0XU8l5l5Odio3OFXxkVal
	 Ll5VR2jY5unoGs8iaROyLdOUWTsq6ldiLdr5OPMcLPzodUd/wFVQA/jmIhG6X8CTmv4BS
	 XRcnl8+NXUGOqjForinYvv+Kf4RoSNBsKcYHWqUCixH4XfRO5wnovuonhF9RbmfGDtWRl
	 eJYPXM/ME7iFi9sCkYGHgTUyFT0GIrvkBEn8AZeYHC8+/7ua7pQU5sK1sFCRUWiAw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuzNxooQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CE8606A32D
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuzNxooQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8D51F0089A
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310844;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=iuzNxooQdMmGxriUM4sRUzrEdfQ+zixM7gx4ciHmyDw7lAsd1oQpyq0HeZkZ8xkOG
	 gCJtTGBSEeUZr77CHBuMyAlYiGqvL9B9uEbyesseQcCEThzw15SfjGSn4j0gW+ObBu
	 RblPkqBgpYt1DwSa2vlRFMmfAUnFAthSsWeJT9XLPQvBOkpKXzxpa4EAX6oZzzFy+Q
	 Io+kfYqDRsWF4iN5WEkWV9hLP3ENdjcl4PmiRFnNsObdQ8yIa414m+IK+08zQy1syj
	 v3IT0AEdZXNY4UEAu0ljHtEaaSmRDc8VikY9PCgm6/0d4OwVzybQWjM5obwaX511wp
	 dctdv8XG5Tj4w==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso142968001fa.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 07:14:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhTvtofttct0t+SI+wDNbQLpSAGI1c/cQMLj6unFIcO7dQ7vew4n0Ja/BkUhaxY5ZvLUy/9No/gBnwiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9eeNjA0WMULk2jv+i+uiXl424hrFK911BfTjJLSWCkkZpKAtsf
	ddigkA0FVWDS42kClPdjYQYhbS9tlkAMZFfXqRXLmMCyVwYIPqP++OnKBCVmqLHKpDv+DJ6s5E9
	uC39DTDg4oRlAVQTjXVIY7y+W3qU+6tY=
X-Received: by 2002:a05:651c:2214:b0:3ac:4854:9701 with SMTP id
 38308e7fff4ca-3ae7f9da09dmr123673631fa.13.1796310843414; Thu, 03 Dec 2026
 07:14:03 -0800 (PST)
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
Date: Fri, 4 Dec 2026 00:13:49 +0900
X-Gmail-Original-Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
X-Gm-Features: Aa3M54qet7BYshPoCHeXQPd0203JW05TY8e3c57X4jfHbztj1QRGp-ZJjgZPosk
Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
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

A couple more.

> +&mmc0 {
> +       bus-width =3D <4>;
> +       cap-mmc-highspeed;
> +       cap-sd-highspeed;
> +       /* v1.11 has an external 10k pull-up on PF6, v1.10 does not. */
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>;

Add /* PF6 */ comment after this for easy reading.

> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};

[...]

> +                       reg_bldo4: bldo4 {
> +                               regulator-name =3D "vcc18-codec";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };

This is unused. vcc18-codec leads nowhere. Drop all the properties
andthe label and just keep an empty node here.
> +                       };
> +
> +                       reg_bldo5: bldo5 {
> +                               regulator-name =3D "vcc-pg";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };
> +
> +                       reg_cldo1: cldo1 {

If there is no reference to it, drop the label. Generally don't add
unused labels.


ChenYu

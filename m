Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761746;
	b=0I4aSLy7r1jL2CkQEa0AR+KLQXxcMQD8PxcChqUEC94s71X8AftwPQR6l+fpRZRbWt2Z
	 qmfDTp7DyBiOgb/oDsTWQEtHzOKg2qMagiNuyWENBpKdWkPekjU8Rx8UlC3INHLnaicf1
	 U1bOARYpNP1r+Dp7UfaLAEc9QsdltSDHChqeToGiW1yflJVlnicoE0xM3BOaI76bOSj12
	 d2Jgteo7HUk8McX6AzuHIiO9AuXgIjlgP+B9VBsqRNCXR1XYbsoaVKm/Z2f+XOZD4vdCI
	 6lJUykAvrlRd3V/O88fzq5qw0MhgBQml+eEUdhAvZo0/EmPq5pBkW0QyVMWJkP73KxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761746;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0hHXhKx9EC8Is/lFWjwNz2KCkQdO7f6Yn93DyYgVhpk=;
	b=esu+SCHBNC2MY/KMHwBKGx3NSb8apaZbeQAZV6mo945NcWr/3NHWRmEISgALQwgCPyek
	 N1Mve/x929r0AW9eps0DMjM1O/6nkfm8vOlC4K5/U4DC0dZttilOqa8pNCVb/cvN9C7+E
	 aTFJFqCTk81mJLLXx4xk8wimM8KkDgYTRcunMNn0Tam5Cvwp3GJFvzxvJ8GIHk0ju1Ob2
	 ncu9862Axg5Uiyk7H78LFTCbBrQnw69wHSpJFL+bA5i7KFGbutJPciRM0BxTM997IVu1G
	 k7kGbxrx3XVqAkx39EO0wjK2oCuObxPrQy9ew/toQWdHjjgQYhx8Mnx5wbP8c2yl44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdl686cN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B169606A336
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdl686cN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7D81F000DE
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761746;
	bh=0hHXhKx9EC8Is/lFWjwNz2KCkQdO7f6Yn93DyYgVhpk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Wdl686cNpeLPvvPklHKF0wB5xuf0TtlVZE3dZbbnKVShAPK5yqXnLT5q4Gdu197sK
	 ezk/eVZYrvNEDcW0CLTxy4LHD0wcbZjUYhvkoxeOBeab62TBhUNIW64JukXXphohUV
	 rKjl0ojxK8Lm6rHO54q2uzZ3665LdgPJmHFpTax6EvBXUVrKV+N0ugRfnQTXuxWtv4
	 02e7l1ReG6J9K47V18DBZ4OI0A6lBD3nMR4HW6SI9gSItFN76WjN4/l7pOEB+PLaIu
	 GVo4P4cIk2X4bL1R2P5Js+n245pupPcmqdJxaW+u42VAah0Y/lBGQ+rEJJfkj7N/Qs
	 hchFTeNmSeJSQ==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso21810461fa.3
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:15:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEU/zy91yMvJvKQ9Qklj/Bp+lBmTCv/NFrqQSHgezHO4aYGJ18/Ml+FOF0apEUQ5k8vjGPCXTH7Ja/p9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE4qxO1gX/K/Hzg9QVh0UEBL9LK/WC8Rfcpo+2Jafl6EcJKxSFW
	mvOQUtS9fL76mgXKnLbbwlqmsVg7K7B55DCzFxKs3DxxNNY0tgEJ23D6R0JMNVXjiZLtMA/BhbG
	PHnqWLRjHD2UbK2x6A0qK9RX42p7omMg=
X-Received: by 2002:a05:6512:3095:b0:5c1:5b6d:af59 with SMTP id
 2adb3069b0e04-5c580a90b16mr807947e87.66.1797761744520; Sun, 20 Dec 2026
 02:15:44 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com> <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:15:31 +0800
X-Gmail-Original-Message-ID: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
X-Gm-Features: Aa3M54ovqMqZiUBnLIy4E2XeqJzKDs2bwDGnndUaQZmu81UZY4t56CQFPqbnrMw
Message-ID: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:12=E2=80=AFAM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> The A733 has five SPI controllers with the same IP as the A523.
> Like the A523, one of them (spi1) also supports DBI mode.
>
> Add device nodes for them, and the spi0 pin groups on port C.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 92 ++++++++++++++++++++=
++++++
>  1 file changed, 92 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index 108eb3103109..d1988d7930bc 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -197,6 +197,22 @@ mmc2_pins: mmc2-pins {
>                                 allwinner,pinmux =3D <3>;
>                         };
>
> +                       /omit-if-no-ref/
> +                       spi0_pins: spi0-pins {
> +                               pins =3D "PC12", "PC2", "PC4";
> +                               function =3D "spi0";
> +                               allwinner,pinmux =3D <5>;

This property comes after the common ones, so after drive-strength.

> +                               drive-strength =3D <20>;

Maybe the drive strength should be left to the board to set? Let me know
what you think.

> +                       };
> +
> +                       /omit-if-no-ref/
> +                       spi0_cs0_pins: spi0-cs0-pins {
> +                               pins =3D "PC3";
> +                               function =3D "spi0";
> +                               allwinner,pinmux =3D <5>;
> +                               drive-strength =3D <20>;
> +                       };
> +
>                         uart0_pb_pins: uart0-pb-pins {
>                                 pins =3D "PB9", "PB10";
>                                 function =3D "uart0";
> @@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
>                         status =3D "disabled";
>                 };
>
> +               spi0: spi@2540000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02540000 0x1000>;
> +                       interrupts =3D <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 23>, <&dma 23>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI0>;
> +                       status =3D "disabled";

"status" is always the last property within the same node. (I know it's a
bit weird since technically the two *-cells properties apply to child nodes=
.)


The ordering issues are fixed when applying.


> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
> +               spi1: spi@2541000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi-dbi",
> +                                    "allwinner,sun55i-a523-spi-dbi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02541000 0x1000>;
> +                       interrupts =3D <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 24>, <&dma 24>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI1>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
> +               spi2: spi@2542000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02542000 0x1000>;
> +                       interrupts =3D <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 25>, <&dma 25>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI2>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
> +               spi3: spi@2543000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02543000 0x1000>;
> +                       interrupts =3D <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 26>, <&dma 26>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI3>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
>                 gic: interrupt-controller@3400000 {
>                         compatible =3D "arm,gic-v3";
>                         reg =3D <0x03400000 0x10000>, <0x03460000 0x10000=
0>;
> @@ -736,5 +813,20 @@ rtc: rtc@7090000 {
>                         clock-names =3D "bus", "hosc", "ahb";
>                         #clock-cells =3D <1>;
>                 };
> +
> +               r_spi: spi@7092000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x07092000 0x1000>;
> +                       interrupts =3D <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_=
SPI>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 53>, <&dma 53>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&r_ccu RST_BUS_R_SPI>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
>         };
>  };
>
> --
> 2.53.0
>

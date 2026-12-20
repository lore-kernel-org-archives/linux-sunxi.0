Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761861;
	b=YIeEWKtf7utzXI90hCPGlHQW1adwe0hkewYnGPW9Qo+2l7pchOUV9Gy8xBhh6BQ8/A+B
	 WOLQbDAXGFiA6vovqrcqqMm+5D9YCo/KfOVDJeUVgjktf8eesJET9mn8u0HHM21MU3fYw
	 /qzyxeZYkoB6r8NdvlmRQMO80u4PnPkbhfs7edLt4sXG3f5hpYlAYMtzK2h9BT+ogyvSf
	 vMFDiloxha6jrEaNGUHA8gGW+XFSGMIMFqrNqwNbWnhnDFuUp3ccqxbkXrEZudqFFWfCn
	 uyM3OhlPtJUzvAJYrewFOXn+sa55apkQp8sroFjAZ8Ff9xRwrwymcE+G9Ck9eSZMRIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761861;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0nC2KIsYqS4hSvhytXXqSzu4eE0Yx6v9cpgo5fdQ/A=;
	b=tpF+wnpU5NW7UhZJa+Qy+EspTsucTJsWmZoGnOEIawglIxY0zxwzcWUVcTONYXIHN42U
	 p+WEIv/ouJIvUqMbZs2yrAixLuwGebUjaJxpBAj/FbbH4D7hD0VXZZ128w4OAy/NWkns3
	 LZMU1PwJ91QoS/iZvFi4Q26yjSpHjjov28h4RUiK0lvKeo95kyu4fsJwQcSzvK86w+pyp
	 yN+ul9Ndu8Eg0CiJnXqI4y61mp9xEKD9C/uiTNyId2BV5GCPQb3SjfnLcUuN9qYQKZ2pb
	 /FHnPn0NnxlzO4UvhihZ/Bzk1bHqjYolJ4EvYsQ5riXIXWfa20X9783/OlNXYNie4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8fO53Th;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0AF606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8fO53Th
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897F11F000DE
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761861;
	bh=+0nC2KIsYqS4hSvhytXXqSzu4eE0Yx6v9cpgo5fdQ/A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=d8fO53ThheDGKivQT460WJWkSUZ2sBrebLRrfVCkK9YF5q51qmZ2S/0JE1wvsP3uZ
	 8gNmgve2k97PpOfBN0zghi8WyZDo+OvP6G5Uz7XI5ITyTv9uJgSqfH97IrX8Pjapm3
	 HWjK3Q8CM5hsSY/7ktVBxAyvk456Zsf2HiWDGPh5D3F+m3l5M84HUjspoAvNpXSa2W
	 3T2a8i4+YNrSmGJCbNQ+nOQgtwdWUdw2XuhtDCAqLQ315PIeWJE87cMuhA4rD/fFQx
	 MlB57EDxHO7o0Cfu3Y/kLBe1zhyQuepWdVLFvB+bWpnPrwFLdpr3OPikDCF/TKjMmP
	 lHG4jMQVkhLQQ==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so7083141fa.0
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:17:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHmYknrRNbo0KtpqkiclTAFBTmkQ7XMEztuzEGUcosPnPnokAs7B67JjYC3rkQBQ/Zdtczu960P1dZQzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHNP0a4LdgY8LSgprZBqmt09ILk6vrI5j13HnQM3wjXG9t5c1P
	Opu5s06CwDYzoXnQGfwpIPlwAXDq+dvIXAChki/8YdspMFl23xiq9JxUUE2vjVXDSvvnQj/9+fo
	wnnJu4CD7eTA5M5QeFy/I30J9h3d5kcM=
X-Received: by 2002:a05:6512:a83:b0:5c5:7512:5857 with SMTP id
 2adb3069b0e04-5c580a46ac3mr702893e87.39.1797761859927; Sun, 20 Dec 2026
 02:17:39 -0800 (PST)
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
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:17:27 +0800
X-Gmail-Original-Message-ID: <CAGb2v67FPtp3BrtBcZb6R-ESV07fkj7Qx1S1x+gdRuX-hC9EcQ@mail.gmail.com>
X-Gm-Features: Aa3M54po9YUzviC9IEUot3_8yKVV8OvX_Ga77nBuLG9QsXCOdTXg4Yml2FfhDXY
Message-ID: <CAGb2v67FPtp3BrtBcZb6R-ESV07fkj7Qx1S1x+gdRuX-hC9EcQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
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
> This series adds the DMA controller and the SPI controllers to the A733
> dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.
>
> The DMA controller is part of this series because the SPI controllers
> use it. The request lines of the UART and I2C controllers are described
> as well.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> Jerome Brunet (3):
>       arm64: dts: allwinner: sun60i-a733: add dma support
>       arm64: dts: allwinner: sun60i-a733: add spi support
>       arm64: dts: allwinner: cubie a7a: add SPI-NOR support

Applied (with some tweaks) to sunxi/dt-for-7.6. This branch _will_ be
rebased after v7.6-rc1 is released.

>
>  .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++=
++++++
>  2 files changed, 169 insertions(+)
> ---
> base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git =
sunxi/for-next
> change-id: 20261217-a733-dma-spi-ae52efab4a23
>
> Best regards,
> --
> Jerome
>

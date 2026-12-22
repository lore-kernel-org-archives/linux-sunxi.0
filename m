Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948003;
	b=q4i6Wf0B0wwL5uO107JbWcDKUNc25bCqClBD4b1jbJH9YbVC1jHRd1FsVAOR7numFr+I
	 PZSuXpmzWBlZG++is6AjtOusCz1ynk7PpjrckRw8jSC7t64+VzhOuwzrIRM2CdEglueFX
	 FIX0m7KJGAMXF96KNrF4SOwHCInxe7duv5lgdhN2juA9bg4cuEAJ3GXmdhH+nEVoGH2FX
	 IF3CHJkXOgewe3HwRwtfU3XaFpdv+wNx+IlycWTk/NK+yQql4/SM6vCB7nUtrnHwEc7F2
	 l0DJypihzHqpHZqYmDdIuqk3Q1HOGaDww2lWkhKwSctJ1oDHSqA8g5mRaJapvZ3ZI0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948003;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kCY+7fL0ICkfVtf7bqtq+w7Ojog8oHDL03rZ3b1CLqA=;
	b=1SYRAduVecfFOIOEcC3ExOEPXgC6qWGbG6kN18pzmL/4NNZd3Volm5ZYqK8WskNb3wmz
	 gAC5J3HacbM0rnvB4791T3+HQwSJ86sOaM2JG89f3tMQwxBJTmRPgHsrreFllf9EqDPtx
	 m+n3Mm8gXJjiwBw3NCW68smiX7bK/ZpwpUuK37ilm+uHBYlf+GudMN7HqaQvuf3sa8iSF
	 HcCiDBv4Z0TBrAL08ueVTS8v5g6ZFClrcPNF0vSzx5jkbm59fs7FaOxMVXib42b8Loj6S
	 uv5ro5J1k7MhMZpItQc67oBgSP/Pnd7N8aL1xWxkfpC9VuXvEfGB9bZ9w0iXqMWT7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtcYlByO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E838606A333
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 14:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtcYlByO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E8531F000E4
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 14:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948003;
	bh=kCY+7fL0ICkfVtf7bqtq+w7Ojog8oHDL03rZ3b1CLqA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=YtcYlByOL6+iCFSNr6QjRT8w56nBLKDqKvt86h2gHI8/MKm0uV0pvBGJJYuIr4Kjz
	 MNGC/Tdp7szo45whApQ06QdSuqJJCU0yZZ6Kmv/HIUdvUruO1Z4X1vi4x53nBvpOz2
	 oVA1IZAhJEG3gA/Bh65OpmC9nsOpZtQ/EXOaS1R1Wn1zluleQGusY5Z4bv7hGo3oZ0
	 zOwrMb0udUpkd+y66EYH93yLU/pZAp7nD7/serNHFw/6c3k0o1a1hE3M1esZeSBI2Y
	 9jaJGDIBoXdgeT/KUZQwZrhQNln70c7N1MV2zcDYrmh1g8aJmeeyZEmyqoPSj6LiBP
	 wcu5GJBMcqXoQ==
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1d313e901so269091e0c.3
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 06:00:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGjCuJq8DlRETIFbzKvu9St/gbmdV5/KSN8JUj9yaN4HH5Yv0AQBqz7mOytsnFSNhMnOGyjtheHtLz9sA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEEKsj0lcZxSWeeT5SGFJI8LBNKaJc/BTQm3G+Bxj0omtVEGfve
	UGN/aTMnufBXWlJr+dIcsLRsvXgE2myPHFkYA/wU2/mMbgkRco88WyM2tuflCvaEzQcgTrknBlo
	FbYUQzWmIUy3/kgJLwUDaZX5E51xnyck=
X-Received: by 2002:a05:6123:4212:10b0:5f1:d4b9:a513 with SMTP id
 71dfb90a1353d-5f1f4c033dcmr394576e0c.22.1797948001791; Tue, 22 Dec 2026
 06:00:01 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-4-alexander.sverdlin@gmail.com> <20261221014344.46f40090@ryzen.lan>
In-Reply-To: <20261221014344.46f40090@ryzen.lan>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 22 Dec 2026 21:59:49 +0800
X-Gmail-Original-Message-ID: <CAGb2v67-WacDDpqQ2danxnXR68VWZGTzcmX89QAxHM_rATEgJQ@mail.gmail.com>
X-Gm-Features: Aa3M54o0szeVoT1uZbsNb_273ibNyj6ydzj3Bkig-lwW9-sHb9kgt4Q2xQVunr0
Message-ID: <CAGb2v67-WacDDpqQ2danxnXR68VWZGTzcmX89QAxHM_rATEgJQ@mail.gmail.com>
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
To: Andre Przywara <andre.przywara@arm.com>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 8:44=E2=80=AFAM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> On Sat, 19 Dec 2026 21:32:06 +0100
> Alexander Sverdlin <alexander.sverdlin@gmail.com> wrote:
>
> Hi Alexander,
>
> > Add a driver for the audio codec embedded in the Allwinner A100 and A13=
3
>
> Why is this *adding* a new driver? A somewhat shallow look make the
> A133 and the H616 appear to be pretty similar, if not identical, at
> least for the DAC part? So shall we not add support for the A133 to the
> existing sun4i-codec.c driver? There are SoCs with ADC supported, so it
> might just be a matter of declaring the new SoC? Maybe adding the new
> register mapping for the ADC registers, similar to how the H616 added
> new addresses to the DAC part?

Agreed.  If you could wait a bit while I get around to preparing my
patches for A523 audio codec [1], you could see how it can be cleanly
supported.


[1] https://git.kernel.org/pub/scm/linux/kernel/git/wens/linux.git/commit/?=
h=3Dsunxi-wip&id=3D26aaaa5549cb3eb3943ab92ffdfbe36a8eacda2e


> Cheers,
> Andre
>
> > SoCs. It registers a single component with two DAIs: the FIFO interface
> > backed by the generic dmaengine PCM, and the analog codec with DACs, AD=
Cs,
> > headphone amplifier, line output and two microphone inputs.
> >
> > Playback supports 8 kHz to 192 kHz and capture 8 kHz to 48 kHz, in S16_=
LE
> > and S32_LE, mono or stereo. The initial analog settings come from the
> > Allwinner BSP driver. The line output mode is configured by the
> > allwinner,lineout-differential property.
> >
> > Current limitations:
> > - Playback and capture must use the same rate family (48 kHz or 44.1 kH=
z),
> >   as both module clocks are derived from the audio PLL.
> > - Headphone jack detection is not supported, the interrupt is unused.
> > - The DRC block is not supported.
> >
> > Runtime PM support:
> > - Gate the bus clock, hold the codec in reset and disable the avcc supp=
ly
> >   while the codec is idle, and use the same callbacks for system sleep.
> > - Cache the registers, seeded with their reset values, so that controls=
 and
> >   DAPM keep working while the codec is suspended and the configuration =
is
> >   restored on resume.
> >
> > High-pass filters:
> > - DAC and ADC paths contain a high-pass filter with a cutoff below 1 Hz=
,
> >   mainly useful to remove the DC offset from recordings.
> > - Their coefficients reset to the values used by the Allwinner BSP driv=
er.
> > - Expose the filters as switches, off by default as in the BSP driver.
> >
> > Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> > ---
> >  sound/soc/sunxi/Kconfig             |  12 +
> >  sound/soc/sunxi/Makefile            |   1 +
> >  sound/soc/sunxi/sun50i-a100-codec.c | 816 ++++++++++++++++++++++++++++
> >  3 files changed, 829 insertions(+)
> >  create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c
> >
> > diff --git a/sound/soc/sunxi/Kconfig b/sound/soc/sunxi/Kconfig
> > index c8a626396e9a4..daae19f92a21b 100644
> > --- a/sound/soc/sunxi/Kconfig
> > +++ b/sound/soc/sunxi/Kconfig
> > @@ -38,6 +38,18 @@ config SND_SUN50I_CODEC_ANALOG
> >         Say Y or M if you want to add support for the analog controls f=
or
> >         the codec embedded in Allwinner A64 SoC.
> >
> > +config SND_SUN50I_A100_CODEC
> > +     tristate "Allwinner A100 Codec Support"
> > +     depends on (ARM64 && ARCH_SUNXI) || COMPILE_TEST
> > +     depends on COMMON_CLK
> > +     select SND_SOC_GENERIC_DMAENGINE_PCM
> > +     select REGMAP_MMIO
> > +     help
> > +       Say Y or M to add support for the audio codec embedded in the
> > +       Allwinner A100 and A133 SoCs. The codec provides the playback a=
nd
> > +       capture FIFOs together with the DACs, ADCs, headphone amplifier=
,
> > +       line output and microphone inputs.
> > +
> >  config SND_SUN4I_I2S
> >       tristate "Allwinner A10 I2S Support"
> >       select SND_SOC_GENERIC_DMAENGINE_PCM
> > diff --git a/sound/soc/sunxi/Makefile b/sound/soc/sunxi/Makefile
> > index 4483fe9c94ef5..88a33a002f9ef 100644
> > --- a/sound/soc/sunxi/Makefile
> > +++ b/sound/soc/sunxi/Makefile
> > @@ -4,6 +4,7 @@ obj-$(CONFIG_SND_SUN4I_I2S) +=3D sun4i-i2s.o
> >  obj-$(CONFIG_SND_SUN4I_SPDIF) +=3D sun4i-spdif.o
> >  obj-$(CONFIG_SND_SUN8I_CODEC_ANALOG) +=3D sun8i-codec-analog.o
> >  obj-$(CONFIG_SND_SUN50I_CODEC_ANALOG) +=3D sun50i-codec-analog.o
> > +obj-$(CONFIG_SND_SUN50I_A100_CODEC) +=3D sun50i-a100-codec.o
> >  obj-$(CONFIG_SND_SUN8I_CODEC) +=3D sun8i-codec.o
> >  obj-$(CONFIG_SND_SUN8I_ADDA_PR_REGMAP) +=3D sun8i-adda-pr-regmap.o
> >  obj-$(CONFIG_SND_SUN50I_DMIC) +=3D sun50i-dmic.o
> > diff --git a/sound/soc/sunxi/sun50i-a100-codec.c b/sound/soc/sunxi/sun5=
0i-a100-codec.c
> > new file mode 100644
> > index 0000000000000..f9c8220caccfe
> > --- /dev/null
> > +++ b/sound/soc/sunxi/sun50i-a100-codec.c
> > @@ -0,0 +1,816 @@
> > +// SPDX-License-Identifier: GPL-2.0-or-later
> > +/*
> > + * Allwinner A100/A133 audio codec driver
> > + *
> > + * Copyright (C) 2026 Alexander Sverdlin <alexander.sverdlin@gmail.com=
>
> > + *
> > + * Based on the Allwinner BSP driver:
> > + * Copyright (C) 2020 - 2023 Allwinner Technology Co., Ltd.
> > + * Copyright (C) 2022 Dby <dby@allwinnertech.com>
> > + */
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/clk.h>
> > +#include <linux/delay.h>
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/module.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/pm_runtime.h>
> > +#include <linux/property.h>
> > +#include <linux/regmap.h>
> > +#include <linux/regulator/consumer.h>
> > +#include <linux/reset.h>
> > +
> > +#include <sound/dmaengine_pcm.h>
> > +#include <sound/pcm_params.h>
> > +#include <sound/soc.h>
> > +#include <sound/tlv.h>
> > +
> > +#define SUN50I_A100_CODEC_DAC_DPC            0x000
> > +#define SUN50I_A100_CODEC_DAC_DPC_EN_DA                      31
> > +
> > +#define SUN50I_A100_CODEC_DAC_VOL_CTRL               0x004
> > +#define SUN50I_A100_CODEC_DAC_VOL_CTRL_SEL           BIT(16)
> > +#define SUN50I_A100_CODEC_DAC_VOL_CTRL_L             8
> > +#define SUN50I_A100_CODEC_DAC_VOL_CTRL_R             0
> > +
> > +#define SUN50I_A100_CODEC_DAC_FIFOC          0x010
> > +#define SUN50I_A100_CODEC_DAC_FIFOC_FS                       GENMASK(3=
1, 29)
> > +#define SUN50I_A100_CODEC_DAC_FIFOC_FIFO_MODE                GENMASK(2=
5, 24)
> > +#define SUN50I_A100_CODEC_DAC_FIFOC_MONO_EN          BIT(6)
> > +#define SUN50I_A100_CODEC_DAC_FIFOC_SAMPLE_BITS              BIT(5)
> > +#define SUN50I_A100_CODEC_DAC_FIFOC_DRQ_EN           BIT(4)
> > +#define SUN50I_A100_CODEC_DAC_FIFOC_FLUSH            BIT(0)
> > +
> > +#define SUN50I_A100_CODEC_DAC_FIFOS          0x014
> > +#define SUN50I_A100_CODEC_DAC_FIFOS_INT_MASK         GENMASK(3, 1)
> > +
> > +#define SUN50I_A100_CODEC_DAC_TXDATA         0x020
> > +#define SUN50I_A100_CODEC_DAC_CNT            0x024
> > +
> > +#define SUN50I_A100_CODEC_ADC_FIFOC          0x030
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_FS                       GENMASK(3=
1, 29)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_EN_AD            28
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_FDT                      GENMASK(2=
7, 26)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_DFEN             BIT(25)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_FIFO_MODE                BIT(24)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_VOL_SEL          BIT(17)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_SAMPLE_BITS              BIT(16)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_ADCR_EN          BIT(13)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_ADCL_EN          BIT(12)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_DRQ_EN           BIT(3)
> > +#define SUN50I_A100_CODEC_ADC_FIFOC_FLUSH            BIT(0)
> > +
> > +#define SUN50I_A100_CODEC_ADC_VOL_CTRL               0x034
> > +#define SUN50I_A100_CODEC_ADC_VOL_CTRL_L             8
> > +#define SUN50I_A100_CODEC_ADC_VOL_CTRL_R             0
> > +
> > +#define SUN50I_A100_CODEC_ADC_FIFOS          0x038
> > +#define SUN50I_A100_CODEC_ADC_FIFOS_INT_MASK         (BIT(3) | BIT(1))
> > +
> > +#define SUN50I_A100_CODEC_ADC_RXDATA         0x040
> > +#define SUN50I_A100_CODEC_ADC_CNT            0x044
> > +
> > +#define SUN50I_A100_CODEC_DAC_DAP_CTL                0x0f0
> > +#define SUN50I_A100_CODEC_ADC_DAP_CTL                0x0f8
> > +#define SUN50I_A100_CODEC_DAP_CTL_EN                 BIT(31)
> > +#define SUN50I_A100_CODEC_DAP_CTL_HPF_EN             28
> > +
> > +#define SUN50I_A100_CODEC_ADCL_REG           0x300
> > +#define SUN50I_A100_CODEC_ADCR_REG           0x304
> > +#define SUN50I_A100_CODEC_ADCX_REG_EN                        31
> > +#define SUN50I_A100_CODEC_ADCX_REG_PGA_GAIN          8
> > +
> > +#define SUN50I_A100_CODEC_DAC_REG            0x310
> > +#define SUN50I_A100_CODEC_DAC_REG_HP_GAIN            28
> > +#define SUN50I_A100_CODEC_DAC_REG_DACL_EN            15
> > +#define SUN50I_A100_CODEC_DAC_REG_DACR_EN            14
> > +#define SUN50I_A100_CODEC_DAC_REG_LINEOUTL_EN                13
> > +#define SUN50I_A100_CODEC_DAC_REG_LMUTE                      12
> > +#define SUN50I_A100_CODEC_DAC_REG_LINEOUTL_DIFF              6
> > +#define SUN50I_A100_CODEC_DAC_REG_LINEOUT_VOL                0
> > +
> > +#define SUN50I_A100_CODEC_MICBIAS_REG                0x318
> > +#define SUN50I_A100_CODEC_MICBIAS_REG_HMICBIAS_EN    15
> > +#define SUN50I_A100_CODEC_MICBIAS_REG_MMICBIAS_EN    7
> > +
> > +#define SUN50I_A100_CODEC_HP_REG             0x324
> > +#define SUN50I_A100_CODEC_HP_REG_HPPA_EN             15
> > +#define SUN50I_A100_CODEC_HP_REG_HPPA_DEL            GENMASK(9, 8)
> > +#define SUN50I_A100_CODEC_HP_REG_CP_CLKS             GENMASK(7, 6)
> > +#define SUN50I_A100_CODEC_HP_REG_HPCALIFIRST         BIT(3)
> > +
> > +#define SUN50I_A100_CODEC_HMIC_STS           0x32c
> > +
> > +#define SUN50I_A100_CODEC_DMA_MAX_BURST              8
> > +
> > +struct sun50i_a100_codec {
> > +     struct regmap *regmap;
> > +     struct clk *clk_bus;
> > +     struct clk *clk_dac;
> > +     struct clk *clk_adc;
> > +     struct reset_control *rst;
> > +     struct regulator *avcc;
> > +     struct snd_dmaengine_dai_dma_data playback_dma_data;
> > +     struct snd_dmaengine_dai_dma_data capture_dma_data;
> > +     /* Module clock rate per stream direction, 0 when not configured =
*/
> > +     unsigned long clk_rate[2];
> > +     bool lineout_differential;
> > +};
> > +
> > +static int sun50i_a100_codec_get_hw_rate(unsigned int rate)
> > +{
> > +     switch (rate) {
> > +     case 48000:
> > +     case 44100:
> > +             return 0;
> > +     case 32000:
> > +             return 1;
> > +     case 24000:
> > +     case 22050:
> > +             return 2;
> > +     case 16000:
> > +             return 3;
> > +     case 12000:
> > +     case 11025:
> > +             return 4;
> > +     case 8000:
> > +             return 5;
> > +     case 192000:
> > +             return 6;
> > +     case 96000:
> > +             return 7;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +}
> > +
> > +static unsigned long sun50i_a100_codec_clk_rate(unsigned int rate)
> > +{
> > +     /* 44.1 kHz family rates are not multiples of 4 kHz */
> > +     return rate % 4000 ? 22579200 : 24576000;
> > +}
> > +
> > +static int sun50i_a100_codec_hw_params_playback(struct sun50i_a100_cod=
ec *codec,
> > +                                             struct snd_pcm_hw_params =
*params,
> > +                                             unsigned int hw_rate)
> > +{
> > +     u32 val =3D FIELD_PREP(SUN50I_A100_CODEC_DAC_FIFOC_FS, hw_rate);
> > +
> > +     if (params_channels(params) =3D=3D 1)
> > +             val |=3D SUN50I_A100_CODEC_DAC_FIFOC_MONO_EN;
> > +
> > +     switch (params_format(params)) {
> > +     case SNDRV_PCM_FORMAT_S16_LE:
> > +             /* Take the sample from TXDATA[15:0] */
> > +             val |=3D FIELD_PREP(SUN50I_A100_CODEC_DAC_FIFOC_FIFO_MODE=
, 3);
> > +             codec->playback_dma_data.addr_width =3D DMA_SLAVE_BUSWIDT=
H_2_BYTES;
> > +             break;
> > +     case SNDRV_PCM_FORMAT_S32_LE:
> > +             val |=3D SUN50I_A100_CODEC_DAC_FIFOC_SAMPLE_BITS;
> > +             codec->playback_dma_data.addr_width =3D DMA_SLAVE_BUSWIDT=
H_4_BYTES;
> > +             break;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +
> > +     return regmap_update_bits(codec->regmap, SUN50I_A100_CODEC_DAC_FI=
FOC,
> > +                               SUN50I_A100_CODEC_DAC_FIFOC_FS |
> > +                               SUN50I_A100_CODEC_DAC_FIFOC_FIFO_MODE |
> > +                               SUN50I_A100_CODEC_DAC_FIFOC_MONO_EN |
> > +                               SUN50I_A100_CODEC_DAC_FIFOC_SAMPLE_BITS=
, val);
> > +}
> > +
> > +static int sun50i_a100_codec_hw_params_capture(struct sun50i_a100_code=
c *codec,
> > +                                            struct snd_pcm_hw_params *=
params,
> > +                                            unsigned int hw_rate)
> > +{
> > +     u32 val =3D FIELD_PREP(SUN50I_A100_CODEC_ADC_FIFOC_FS, hw_rate) |
> > +               SUN50I_A100_CODEC_ADC_FIFOC_ADCL_EN;
> > +
> > +     if (params_channels(params) =3D=3D 2)
> > +             val |=3D SUN50I_A100_CODEC_ADC_FIFOC_ADCR_EN;
> > +
> > +     switch (params_format(params)) {
> > +     case SNDRV_PCM_FORMAT_S16_LE:
> > +             /* Put the sign-extended sample into RXDATA[15:0] */
> > +             val |=3D SUN50I_A100_CODEC_ADC_FIFOC_FIFO_MODE;
> > +             codec->capture_dma_data.addr_width =3D DMA_SLAVE_BUSWIDTH=
_2_BYTES;
> > +             break;
> > +     case SNDRV_PCM_FORMAT_S32_LE:
> > +             val |=3D SUN50I_A100_CODEC_ADC_FIFOC_SAMPLE_BITS;
> > +             codec->capture_dma_data.addr_width =3D DMA_SLAVE_BUSWIDTH=
_4_BYTES;
> > +             break;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +
> > +     return regmap_update_bits(codec->regmap, SUN50I_A100_CODEC_ADC_FI=
FOC,
> > +                               SUN50I_A100_CODEC_ADC_FIFOC_FS |
> > +                               SUN50I_A100_CODEC_ADC_FIFOC_FIFO_MODE |
> > +                               SUN50I_A100_CODEC_ADC_FIFOC_SAMPLE_BITS=
 |
> > +                               SUN50I_A100_CODEC_ADC_FIFOC_ADCR_EN |
> > +                               SUN50I_A100_CODEC_ADC_FIFOC_ADCL_EN, va=
l);
> > +}
> > +
> > +static int sun50i_a100_codec_hw_params(struct snd_pcm_substream *subst=
ream,
> > +                                    struct snd_pcm_hw_params *params,
> > +                                    struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +     int stream =3D substream->stream;
> > +     unsigned int rate =3D params_rate(params);
> > +     unsigned long clk_rate, other_rate;
> > +     int hw_rate, ret;
> > +
> > +     hw_rate =3D sun50i_a100_codec_get_hw_rate(rate);
> > +     if (hw_rate < 0)
> > +             return hw_rate;
> > +
> > +     clk_rate =3D sun50i_a100_codec_clk_rate(rate);
> > +     other_rate =3D READ_ONCE(codec->clk_rate[!stream]);
> > +     if (other_rate && other_rate !=3D clk_rate)
> > +             return -EBUSY;
> > +
> > +     if (stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> > +             ret =3D clk_set_rate(codec->clk_dac, clk_rate);
> > +             if (ret)
> > +                     return ret;
> > +
> > +             ret =3D sun50i_a100_codec_hw_params_playback(codec, param=
s, hw_rate);
> > +     } else {
> > +             ret =3D clk_set_rate(codec->clk_adc, clk_rate);
> > +             if (ret)
> > +                     return ret;
> > +
> > +             ret =3D sun50i_a100_codec_hw_params_capture(codec, params=
, hw_rate);
> > +     }
> > +     if (ret)
> > +             return ret;
> > +
> > +     WRITE_ONCE(codec->clk_rate[stream], clk_rate);
> > +
> > +     return 0;
> > +}
> > +
> > +static int sun50i_a100_codec_hw_free(struct snd_pcm_substream *substre=
am,
> > +                                  struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +
> > +     WRITE_ONCE(codec->clk_rate[substream->stream], 0);
> > +
> > +     return 0;
> > +}
> > +
> > +static const unsigned int sun50i_a100_codec_rates_48k[] =3D {
> > +     8000, 12000, 16000, 24000, 32000, 48000, 96000, 192000,
> > +};
> > +
> > +static const unsigned int sun50i_a100_codec_rates_44k1[] =3D {
> > +     11025, 22050, 44100,
> > +};
> > +
> > +/* DAC and ADC module clocks share the audio PLL, keep both on one rat=
e family */
> > +static int sun50i_a100_codec_rate_rule(struct snd_pcm_hw_params *param=
s,
> > +                                    struct snd_pcm_hw_rule *rule)
> > +{
> > +     unsigned long other_rate =3D READ_ONCE(*(unsigned long *)rule->pr=
ivate);
> > +     struct snd_interval *rate =3D hw_param_interval(params,
> > +                                                   SNDRV_PCM_HW_PARAM_=
RATE);
> > +
> > +     if (!other_rate)
> > +             return 0;
> > +
> > +     if (other_rate =3D=3D sun50i_a100_codec_clk_rate(48000))
> > +             return snd_interval_list(rate, ARRAY_SIZE(sun50i_a100_cod=
ec_rates_48k),
> > +                                      sun50i_a100_codec_rates_48k, 0);
> > +
> > +     return snd_interval_list(rate, ARRAY_SIZE(sun50i_a100_codec_rates=
_44k1),
> > +                              sun50i_a100_codec_rates_44k1, 0);
> > +}
> > +
> > +static int sun50i_a100_codec_startup(struct snd_pcm_substream *substre=
am,
> > +                                  struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +     int stream =3D substream->stream;
> > +     int ret;
> > +
> > +     ret =3D snd_pcm_hw_rule_add(substream->runtime, 0, SNDRV_PCM_HW_P=
ARAM_RATE,
> > +                               sun50i_a100_codec_rate_rule,
> > +                               &codec->clk_rate[!stream],
> > +                               SNDRV_PCM_HW_PARAM_RATE, -1);
> > +     if (ret)
> > +             return ret;
> > +
> > +     if (stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
> > +             return clk_prepare_enable(codec->clk_dac);
> > +
> > +     return clk_prepare_enable(codec->clk_adc);
> > +}
> > +
> > +static void sun50i_a100_codec_shutdown(struct snd_pcm_substream *subst=
ream,
> > +                                    struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +
> > +     if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
> > +             clk_disable_unprepare(codec->clk_dac);
> > +     else
> > +             clk_disable_unprepare(codec->clk_adc);
> > +}
> > +
> > +static int sun50i_a100_codec_prepare(struct snd_pcm_substream *substre=
am,
> > +                                  struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +     struct regmap *regmap =3D codec->regmap;
> > +
> > +     if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> > +             regmap_set_bits(regmap, SUN50I_A100_CODEC_DAC_FIFOC,
> > +                             SUN50I_A100_CODEC_DAC_FIFOC_FLUSH);
> > +             /* FLUSH self-clears, drop it from the cache so it is not=
 written again */
> > +             regmap_clear_bits(regmap, SUN50I_A100_CODEC_DAC_FIFOC,
> > +                               SUN50I_A100_CODEC_DAC_FIFOC_FLUSH);
> > +             regmap_write(regmap, SUN50I_A100_CODEC_DAC_FIFOS,
> > +                          SUN50I_A100_CODEC_DAC_FIFOS_INT_MASK);
> > +             regmap_write(regmap, SUN50I_A100_CODEC_DAC_CNT, 0);
> > +     } else {
> > +             regmap_set_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> > +                             SUN50I_A100_CODEC_ADC_FIFOC_FLUSH);
> > +             regmap_clear_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> > +                               SUN50I_A100_CODEC_ADC_FIFOC_FLUSH);
> > +             regmap_write(regmap, SUN50I_A100_CODEC_ADC_FIFOS,
> > +                          SUN50I_A100_CODEC_ADC_FIFOS_INT_MASK);
> > +             regmap_write(regmap, SUN50I_A100_CODEC_ADC_CNT, 0);
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static int sun50i_a100_codec_trigger(struct snd_pcm_substream *substre=
am,
> > +                                  int cmd, struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +     unsigned int reg, drq;
> > +
> > +     if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK) {
> > +             reg =3D SUN50I_A100_CODEC_DAC_FIFOC;
> > +             drq =3D SUN50I_A100_CODEC_DAC_FIFOC_DRQ_EN;
> > +     } else {
> > +             reg =3D SUN50I_A100_CODEC_ADC_FIFOC;
> > +             drq =3D SUN50I_A100_CODEC_ADC_FIFOC_DRQ_EN;
> > +     }
> > +
> > +     switch (cmd) {
> > +     case SNDRV_PCM_TRIGGER_START:
> > +     case SNDRV_PCM_TRIGGER_RESUME:
> > +     case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> > +             return regmap_set_bits(codec->regmap, reg, drq);
> > +     case SNDRV_PCM_TRIGGER_STOP:
> > +     case SNDRV_PCM_TRIGGER_SUSPEND:
> > +     case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
> > +             return regmap_clear_bits(codec->regmap, reg, drq);
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +}
> > +
> > +static int sun50i_a100_codec_dai_probe(struct snd_soc_dai *dai)
> > +{
> > +     struct sun50i_a100_codec *codec =3D snd_soc_dai_get_drvdata(dai);
> > +
> > +     snd_soc_dai_init_dma_data(dai, &codec->playback_dma_data,
> > +                               &codec->capture_dma_data);
> > +
> > +     return 0;
> > +}
> > +
> > +static const struct snd_soc_dai_ops sun50i_a100_codec_fifo_dai_ops =3D=
 {
> > +     .probe          =3D sun50i_a100_codec_dai_probe,
> > +     .startup        =3D sun50i_a100_codec_startup,
> > +     .shutdown       =3D sun50i_a100_codec_shutdown,
> > +     .hw_params      =3D sun50i_a100_codec_hw_params,
> > +     .hw_free        =3D sun50i_a100_codec_hw_free,
> > +     .prepare        =3D sun50i_a100_codec_prepare,
> > +     .trigger        =3D sun50i_a100_codec_trigger,
> > +};
> > +
> > +#define SUN50I_A100_CODEC_PLAYBACK_RATES     (SNDRV_PCM_RATE_8000_4800=
0 | \
> > +                                              SNDRV_PCM_RATE_12000 | \
> > +                                              SNDRV_PCM_RATE_24000 | \
> > +                                              SNDRV_PCM_RATE_96000 | \
> > +                                              SNDRV_PCM_RATE_192000)
> > +
> > +#define SUN50I_A100_CODEC_CAPTURE_RATES              (SNDRV_PCM_RATE_8=
000_48000 | \
> > +                                              SNDRV_PCM_RATE_12000 | \
> > +                                              SNDRV_PCM_RATE_24000)
> > +
> > +#define SUN50I_A100_CODEC_FORMATS            (SNDRV_PCM_FMTBIT_S16_LE =
| \
> > +                                              SNDRV_PCM_FMTBIT_S32_LE)
> > +
> > +static struct snd_soc_dai_driver sun50i_a100_codec_dais[] =3D {
> > +     {
> > +             .name   =3D "sun50i-a100-codec-fifo",
> > +             .ops    =3D &sun50i_a100_codec_fifo_dai_ops,
> > +             .playback =3D {
> > +                     .stream_name    =3D "FIFO Playback",
> > +                     .channels_min   =3D 1,
> > +                     .channels_max   =3D 2,
> > +                     .rates          =3D SUN50I_A100_CODEC_PLAYBACK_RA=
TES,
> > +                     .formats        =3D SUN50I_A100_CODEC_FORMATS,
> > +             },
> > +             .capture =3D {
> > +                     .stream_name    =3D "FIFO Capture",
> > +                     .channels_min   =3D 1,
> > +                     .channels_max   =3D 2,
> > +                     .rates          =3D SUN50I_A100_CODEC_CAPTURE_RAT=
ES,
> > +                     .formats        =3D SUN50I_A100_CODEC_FORMATS,
> > +             },
> > +     },
> > +     {
> > +             .name   =3D "sun50i-a100-codec",
> > +             .playback =3D {
> > +                     .stream_name    =3D "Codec Playback",
> > +                     .channels_min   =3D 1,
> > +                     .channels_max   =3D 2,
> > +                     .rates          =3D SUN50I_A100_CODEC_PLAYBACK_RA=
TES,
> > +                     .formats        =3D SUN50I_A100_CODEC_FORMATS,
> > +             },
> > +             .capture =3D {
> > +                     .stream_name    =3D "Codec Capture",
> > +                     .channels_min   =3D 1,
> > +                     .channels_max   =3D 2,
> > +                     .rates          =3D SUN50I_A100_CODEC_CAPTURE_RAT=
ES,
> > +                     .formats        =3D SUN50I_A100_CODEC_FORMATS,
> > +             },
> > +     },
> > +};
> > +
> > +static const DECLARE_TLV_DB_SCALE(sun50i_a100_codec_vol_scale, -12000,=
 75, 1);
> > +static const DECLARE_TLV_DB_SCALE(sun50i_a100_codec_hp_vol_scale, -420=
0, 600, 0);
> > +
> > +static const DECLARE_TLV_DB_RANGE(sun50i_a100_codec_lineout_vol_scale,
> > +     0, 1, TLV_DB_SCALE_ITEM(TLV_DB_GAIN_MUTE, 0, 1),
> > +     2, 31, TLV_DB_SCALE_ITEM(-4350, 150, 0),
> > +);
> > +
> > +static const DECLARE_TLV_DB_RANGE(sun50i_a100_codec_mic_gain_scale,
> > +     0, 0, TLV_DB_SCALE_ITEM(0, 0, 0),
> > +     1, 3, TLV_DB_SCALE_ITEM(600, 0, 0),
> > +     4, 31, TLV_DB_SCALE_ITEM(900, 100, 0),
> > +);
> > +
> > +static const struct snd_kcontrol_new sun50i_a100_codec_controls[] =3D =
{
> > +     /* Limit to 0xa0 (0 dB), digital gain above it only clips */
> > +     SOC_DOUBLE_TLV("DAC Playback Volume", SUN50I_A100_CODEC_DAC_VOL_C=
TRL,
> > +                    SUN50I_A100_CODEC_DAC_VOL_CTRL_L,
> > +                    SUN50I_A100_CODEC_DAC_VOL_CTRL_R, 0xa0, 0,
> > +                    sun50i_a100_codec_vol_scale),
> > +     SOC_DOUBLE_TLV("ADC Capture Volume", SUN50I_A100_CODEC_ADC_VOL_CT=
RL,
> > +                    SUN50I_A100_CODEC_ADC_VOL_CTRL_L,
> > +                    SUN50I_A100_CODEC_ADC_VOL_CTRL_R, 0xff, 0,
> > +                    sun50i_a100_codec_vol_scale),
> > +     SOC_SINGLE_TLV("Headphone Playback Volume", SUN50I_A100_CODEC_DAC=
_REG,
> > +                    SUN50I_A100_CODEC_DAC_REG_HP_GAIN, 0x7, 1,
> > +                    sun50i_a100_codec_hp_vol_scale),
> > +     SOC_SINGLE_TLV("Line Out Playback Volume", SUN50I_A100_CODEC_DAC_=
REG,
> > +                    SUN50I_A100_CODEC_DAC_REG_LINEOUT_VOL, 0x1f, 0,
> > +                    sun50i_a100_codec_lineout_vol_scale),
> > +     SOC_SINGLE("Line Out Playback Switch", SUN50I_A100_CODEC_DAC_REG,
> > +                SUN50I_A100_CODEC_DAC_REG_LMUTE, 1, 0),
> > +     SOC_SINGLE("DAC High Pass Filter Playback Switch", SUN50I_A100_CO=
DEC_DAC_DAP_CTL,
> > +                SUN50I_A100_CODEC_DAP_CTL_HPF_EN, 1, 0),
> > +     SOC_SINGLE("ADC High Pass Filter Capture Switch", SUN50I_A100_COD=
EC_ADC_DAP_CTL,
> > +                SUN50I_A100_CODEC_DAP_CTL_HPF_EN, 1, 0),
> > +     SOC_SINGLE_TLV("Mic1 Boost Capture Volume", SUN50I_A100_CODEC_ADC=
L_REG,
> > +                    SUN50I_A100_CODEC_ADCX_REG_PGA_GAIN, 0x1f, 0,
> > +                    sun50i_a100_codec_mic_gain_scale),
> > +     SOC_SINGLE_TLV("Mic2 Boost Capture Volume", SUN50I_A100_CODEC_ADC=
R_REG,
> > +                    SUN50I_A100_CODEC_ADCX_REG_PGA_GAIN, 0x1f, 0,
> > +                    sun50i_a100_codec_mic_gain_scale),
> > +};
> > +
> > +static int sun50i_a100_codec_dac_event(struct snd_soc_dapm_widget *w,
> > +                                    struct snd_kcontrol *kcontrol, int=
 event)
> > +{
> > +     /* Let the digital part settle before the analog DACs are enabled=
 */
> > +     fsleep(10 * USEC_PER_MSEC);
> > +
> > +     return 0;
> > +}
> > +
> > +static const struct snd_soc_dapm_widget sun50i_a100_codec_widgets[] =
=3D {
> > +     SND_SOC_DAPM_REGULATOR_SUPPLY("cpvin", 0, 0),
> > +
> > +     /* Playback */
> > +     SND_SOC_DAPM_SUPPLY("DAC Enable", SUN50I_A100_CODEC_DAC_DPC,
> > +                         SUN50I_A100_CODEC_DAC_DPC_EN_DA, 0,
> > +                         sun50i_a100_codec_dac_event, SND_SOC_DAPM_POS=
T_PMU),
> > +     SND_SOC_DAPM_DAC("Left DAC", "Codec Playback", SUN50I_A100_CODEC_=
DAC_REG,
> > +                      SUN50I_A100_CODEC_DAC_REG_DACL_EN, 0),
> > +     SND_SOC_DAPM_DAC("Right DAC", "Codec Playback", SUN50I_A100_CODEC=
_DAC_REG,
> > +                      SUN50I_A100_CODEC_DAC_REG_DACR_EN, 0),
> > +
> > +     SND_SOC_DAPM_OUT_DRV("Headphone Amp", SUN50I_A100_CODEC_HP_REG,
> > +                          SUN50I_A100_CODEC_HP_REG_HPPA_EN, 0, NULL, 0=
),
> > +     SND_SOC_DAPM_OUTPUT("HPOUTL"),
> > +     SND_SOC_DAPM_OUTPUT("HPOUTR"),
> > +
> > +     SND_SOC_DAPM_OUT_DRV("Line Out Amp", SUN50I_A100_CODEC_DAC_REG,
> > +                          SUN50I_A100_CODEC_DAC_REG_LINEOUTL_EN, 0, NU=
LL, 0),
> > +     SND_SOC_DAPM_OUTPUT("LINEOUT"),
> > +
> > +     /* Capture */
> > +     SND_SOC_DAPM_SUPPLY("MBIAS", SUN50I_A100_CODEC_MICBIAS_REG,
> > +                         SUN50I_A100_CODEC_MICBIAS_REG_MMICBIAS_EN, 0,=
 NULL, 0),
> > +     SND_SOC_DAPM_SUPPLY("HBIAS", SUN50I_A100_CODEC_MICBIAS_REG,
> > +                         SUN50I_A100_CODEC_MICBIAS_REG_HMICBIAS_EN, 0,=
 NULL, 0),
> > +     SND_SOC_DAPM_INPUT("MIC1"),
> > +     SND_SOC_DAPM_INPUT("MIC2"),
> > +
> > +     SND_SOC_DAPM_SUPPLY("ADC Enable", SUN50I_A100_CODEC_ADC_FIFOC,
> > +                         SUN50I_A100_CODEC_ADC_FIFOC_EN_AD, 0, NULL, 0=
),
> > +     /* Each enable bit also powers the corresponding microphone ampli=
fier */
> > +     SND_SOC_DAPM_ADC("Left ADC", "Codec Capture", SUN50I_A100_CODEC_A=
DCL_REG,
> > +                      SUN50I_A100_CODEC_ADCX_REG_EN, 0),
> > +     SND_SOC_DAPM_ADC("Right ADC", "Codec Capture", SUN50I_A100_CODEC_=
ADCR_REG,
> > +                      SUN50I_A100_CODEC_ADCX_REG_EN, 0),
> > +};
> > +
> > +static const struct snd_soc_dapm_route sun50i_a100_codec_routes[] =3D =
{
> > +     { "Left DAC", NULL, "DAC Enable" },
> > +     { "Right DAC", NULL, "DAC Enable" },
> > +
> > +     { "Headphone Amp", NULL, "Left DAC" },
> > +     { "Headphone Amp", NULL, "Right DAC" },
> > +     { "Headphone Amp", NULL, "cpvin" },
> > +     { "HPOUTL", NULL, "Headphone Amp" },
> > +     { "HPOUTR", NULL, "Headphone Amp" },
> > +
> > +     { "Line Out Amp", NULL, "Left DAC" },
> > +     { "LINEOUT", NULL, "Line Out Amp" },
> > +
> > +     { "Left ADC", NULL, "ADC Enable" },
> > +     { "Right ADC", NULL, "ADC Enable" },
> > +     { "Left ADC", NULL, "MIC1" },
> > +     { "Right ADC", NULL, "MIC2" },
> > +};
> > +
> > +static const struct snd_soc_component_driver sun50i_a100_codec_compone=
nt =3D {
> > +     .name                   =3D "sun50i-a100-codec",
> > +     .controls               =3D sun50i_a100_codec_controls,
> > +     .num_controls           =3D ARRAY_SIZE(sun50i_a100_codec_controls=
),
> > +     .dapm_widgets           =3D sun50i_a100_codec_widgets,
> > +     .num_dapm_widgets       =3D ARRAY_SIZE(sun50i_a100_codec_widgets)=
,
> > +     .dapm_routes            =3D sun50i_a100_codec_routes,
> > +     .num_dapm_routes        =3D ARRAY_SIZE(sun50i_a100_codec_routes),
> > +     .use_pmdown_time        =3D 1,
> > +     .endianness             =3D 1,
> > +};
> > +
> > +static bool sun50i_a100_codec_volatile_reg(struct device *dev, unsigne=
d int reg)
> > +{
> > +     switch (reg) {
> > +     case SUN50I_A100_CODEC_DAC_FIFOS:
> > +     case SUN50I_A100_CODEC_DAC_TXDATA:
> > +     case SUN50I_A100_CODEC_DAC_CNT:
> > +     case SUN50I_A100_CODEC_ADC_FIFOS:
> > +     case SUN50I_A100_CODEC_ADC_RXDATA:
> > +     case SUN50I_A100_CODEC_ADC_CNT:
> > +     case SUN50I_A100_CODEC_HMIC_STS:
> > +             return true;
> > +     default:
> > +             return false;
> > +     }
> > +}
> > +
> > +static const struct reg_default sun50i_a100_codec_reg_defaults[] =3D {
> > +     { SUN50I_A100_CODEC_DAC_DPC,            0x00000000 },
> > +     { SUN50I_A100_CODEC_DAC_VOL_CTRL,       0x0000a0a0 },
> > +     { SUN50I_A100_CODEC_DAC_FIFOC,          0x00004000 },
> > +     { SUN50I_A100_CODEC_ADC_FIFOC,          0x00000400 },
> > +     { SUN50I_A100_CODEC_ADC_VOL_CTRL,       0x0000a0a0 },
> > +     { SUN50I_A100_CODEC_DAC_DAP_CTL,        0x00000000 },
> > +     { SUN50I_A100_CODEC_ADC_DAP_CTL,        0x00000000 },
> > +     { SUN50I_A100_CODEC_ADCL_REG,           0x000c0055 },
> > +     { SUN50I_A100_CODEC_ADCR_REG,           0x000c0055 },
> > +     { SUN50I_A100_CODEC_DAC_REG,            0x00150000 },
> > +     { SUN50I_A100_CODEC_MICBIAS_REG,        0x40003030 },
> > +     { SUN50I_A100_CODEC_HP_REG,             0x80800c44 },
> > +};
> > +
> > +static const struct regmap_config sun50i_a100_codec_regmap_config =3D =
{
> > +     .reg_bits               =3D 32,
> > +     .reg_stride             =3D 4,
> > +     .val_bits               =3D 32,
> > +     .max_register           =3D SUN50I_A100_CODEC_HMIC_STS,
> > +     .volatile_reg           =3D sun50i_a100_codec_volatile_reg,
> > +     .reg_defaults           =3D sun50i_a100_codec_reg_defaults,
> > +     .num_reg_defaults       =3D ARRAY_SIZE(sun50i_a100_codec_reg_defa=
ults),
> > +     .cache_type             =3D REGCACHE_MAPLE,
> > +};
> > +
> > +static void sun50i_a100_codec_init(struct sun50i_a100_codec *codec)
> > +{
> > +     struct regmap *regmap =3D codec->regmap;
> > +
> > +     regmap_assign_bits(regmap, SUN50I_A100_CODEC_DAC_REG,
> > +                        BIT(SUN50I_A100_CODEC_DAC_REG_LINEOUTL_DIFF),
> > +                        codec->lineout_differential);
> > +
> > +     /* Use the per-channel volume registers */
> > +     regmap_set_bits(regmap, SUN50I_A100_CODEC_DAC_VOL_CTRL,
> > +                     SUN50I_A100_CODEC_DAC_VOL_CTRL_SEL);
> > +     regmap_set_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> > +                     SUN50I_A100_CODEC_ADC_FIFOC_VOL_SEL);
> > +
> > +     /* The DAP passes audio through unless one of its filters is enab=
led */
> > +     regmap_set_bits(regmap, SUN50I_A100_CODEC_DAC_DAP_CTL,
> > +                     SUN50I_A100_CODEC_DAP_CTL_EN);
> > +     regmap_set_bits(regmap, SUN50I_A100_CODEC_ADC_DAP_CTL,
> > +                     SUN50I_A100_CODEC_DAP_CTL_EN);
> > +
> > +     /* Hold off ADC FIFO writes for 20 ms after enabling the ADC to a=
void pops */
> > +     regmap_update_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> > +                        SUN50I_A100_CODEC_ADC_FIFOC_FDT |
> > +                        SUN50I_A100_CODEC_ADC_FIFOC_DFEN,
> > +                        FIELD_PREP(SUN50I_A100_CODEC_ADC_FIFOC_FDT, 2)=
 |
> > +                        SUN50I_A100_CODEC_ADC_FIFOC_DFEN);
> > +
> > +     /* Headphone amplifier pop reduction and charge pump clock from t=
he BSP */
> > +     regmap_update_bits(regmap, SUN50I_A100_CODEC_HP_REG,
> > +                        SUN50I_A100_CODEC_HP_REG_HPPA_DEL |
> > +                        SUN50I_A100_CODEC_HP_REG_CP_CLKS |
> > +                        SUN50I_A100_CODEC_HP_REG_HPCALIFIRST,
> > +                        FIELD_PREP(SUN50I_A100_CODEC_HP_REG_HPPA_DEL, =
3) |
> > +                        FIELD_PREP(SUN50I_A100_CODEC_HP_REG_CP_CLKS, 2=
) |
> > +                        SUN50I_A100_CODEC_HP_REG_HPCALIFIRST);
> > +}
> > +
> > +static int sun50i_a100_codec_runtime_suspend(struct device *dev)
> > +{
> > +     struct sun50i_a100_codec *codec =3D dev_get_drvdata(dev);
> > +
> > +     regcache_cache_only(codec->regmap, true);
> > +     reset_control_assert(codec->rst);
> > +     clk_disable_unprepare(codec->clk_bus);
> > +     regulator_disable(codec->avcc);
> > +
> > +     return 0;
> > +}
> > +
> > +static int sun50i_a100_codec_runtime_resume(struct device *dev)
> > +{
> > +     struct sun50i_a100_codec *codec =3D dev_get_drvdata(dev);
> > +     int ret;
> > +
> > +     ret =3D regulator_enable(codec->avcc);
> > +     if (ret)
> > +             return ret;
> > +
> > +     ret =3D clk_prepare_enable(codec->clk_bus);
> > +     if (ret)
> > +             goto err_disable_avcc;
> > +
> > +     ret =3D reset_control_deassert(codec->rst);
> > +     if (ret)
> > +             goto err_disable_clk;
> > +
> > +     regcache_cache_only(codec->regmap, false);
> > +     regcache_mark_dirty(codec->regmap);
> > +     ret =3D regcache_sync(codec->regmap);
> > +     if (ret)
> > +             goto err_assert_reset;
> > +
> > +     return 0;
> > +
> > +err_assert_reset:
> > +     regcache_cache_only(codec->regmap, true);
> > +     reset_control_assert(codec->rst);
> > +err_disable_clk:
> > +     clk_disable_unprepare(codec->clk_bus);
> > +err_disable_avcc:
> > +     regulator_disable(codec->avcc);
> > +
> > +     return ret;
> > +}
> > +
> > +static void sun50i_a100_codec_pm_disable(void *data)
> > +{
> > +     struct device *dev =3D data;
> > +
> > +     pm_runtime_disable(dev);
> > +     if (!pm_runtime_status_suspended(dev))
> > +             sun50i_a100_codec_runtime_suspend(dev);
> > +}
> > +
> > +static int sun50i_a100_codec_probe(struct platform_device *pdev)
> > +{
> > +     struct device *dev =3D &pdev->dev;
> > +     struct sun50i_a100_codec *codec;
> > +     struct resource *res;
> > +     void __iomem *base;
> > +     int ret;
> > +
> > +     codec =3D devm_kzalloc_obj(dev, *codec);
> > +     if (!codec)
> > +             return -ENOMEM;
> > +
> > +     platform_set_drvdata(pdev, codec);
> > +
> > +     codec->lineout_differential =3D
> > +             device_property_read_bool(dev, "allwinner,lineout-differe=
ntial");
> > +
> > +     base =3D devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> > +     if (IS_ERR(base))
> > +             return PTR_ERR(base);
> > +
> > +     codec->regmap =3D devm_regmap_init_mmio(dev, base,
> > +                                           &sun50i_a100_codec_regmap_c=
onfig);
> > +     if (IS_ERR(codec->regmap))
> > +             return dev_err_probe(dev, PTR_ERR(codec->regmap),
> > +                                  "failed to create regmap\n");
> > +
> > +     codec->clk_bus =3D devm_clk_get(dev, "bus");
> > +     if (IS_ERR(codec->clk_bus))
> > +             return dev_err_probe(dev, PTR_ERR(codec->clk_bus),
> > +                                  "failed to get bus clock\n");
> > +
> > +     codec->clk_dac =3D devm_clk_get(dev, "dac");
> > +     if (IS_ERR(codec->clk_dac))
> > +             return dev_err_probe(dev, PTR_ERR(codec->clk_dac),
> > +                                  "failed to get DAC clock\n");
> > +
> > +     codec->clk_adc =3D devm_clk_get(dev, "adc");
> > +     if (IS_ERR(codec->clk_adc))
> > +             return dev_err_probe(dev, PTR_ERR(codec->clk_adc),
> > +                                  "failed to get ADC clock\n");
> > +
> > +     codec->rst =3D devm_reset_control_get_exclusive(dev, NULL);
> > +     if (IS_ERR(codec->rst))
> > +             return dev_err_probe(dev, PTR_ERR(codec->rst),
> > +                                  "failed to get reset control\n");
> > +
> > +     codec->avcc =3D devm_regulator_get(dev, "avcc");
> > +     if (IS_ERR(codec->avcc))
> > +             return dev_err_probe(dev, PTR_ERR(codec->avcc),
> > +                                  "failed to get avcc supply\n");
> > +
> > +     /* The hardware is off until the first runtime resume syncs the c=
ache */
> > +     regcache_cache_only(codec->regmap, true);
> > +     sun50i_a100_codec_init(codec);
> > +
> > +     pm_runtime_enable(dev);
> > +     if (!pm_runtime_enabled(dev)) {
> > +             ret =3D sun50i_a100_codec_runtime_resume(dev);
> > +             if (ret)
> > +                     return ret;
> > +     }
> > +
> > +     ret =3D devm_add_action_or_reset(dev, sun50i_a100_codec_pm_disabl=
e, dev);
> > +     if (ret)
> > +             return ret;
> > +
> > +     codec->playback_dma_data.addr =3D res->start + SUN50I_A100_CODEC_=
DAC_TXDATA;
> > +     codec->playback_dma_data.maxburst =3D SUN50I_A100_CODEC_DMA_MAX_B=
URST;
> > +     codec->capture_dma_data.addr =3D res->start + SUN50I_A100_CODEC_A=
DC_RXDATA;
> > +     codec->capture_dma_data.maxburst =3D SUN50I_A100_CODEC_DMA_MAX_BU=
RST;
> > +
> > +     ret =3D devm_snd_soc_register_component(dev, &sun50i_a100_codec_c=
omponent,
> > +                                           sun50i_a100_codec_dais,
> > +                                           ARRAY_SIZE(sun50i_a100_code=
c_dais));
> > +     if (ret)
> > +             return dev_err_probe(dev, ret, "failed to register compon=
ent\n");
> > +
> > +     ret =3D devm_snd_dmaengine_pcm_register(dev, NULL, 0);
> > +     if (ret)
> > +             return dev_err_probe(dev, ret, "failed to register PCM\n"=
);
> > +
> > +     return 0;
> > +}
> > +
> > +static const struct of_device_id sun50i_a100_codec_of_match[] =3D {
> > +     { .compatible =3D "allwinner,sun50i-a100-codec" },
> > +     { }
> > +};
> > +MODULE_DEVICE_TABLE(of, sun50i_a100_codec_of_match);
> > +
> > +static DEFINE_RUNTIME_DEV_PM_OPS(sun50i_a100_codec_pm_ops,
> > +                              sun50i_a100_codec_runtime_suspend,
> > +                              sun50i_a100_codec_runtime_resume, NULL);
> > +
> > +static struct platform_driver sun50i_a100_codec_driver =3D {
> > +     .driver =3D {
> > +             .name           =3D "sun50i-a100-codec",
> > +             .of_match_table =3D sun50i_a100_codec_of_match,
> > +             .pm             =3D pm_ptr(&sun50i_a100_codec_pm_ops),
> > +     },
> > +     .probe =3D sun50i_a100_codec_probe,
> > +};
> > +module_platform_driver(sun50i_a100_codec_driver);
> > +
> > +MODULE_DESCRIPTION("Allwinner A100 audio codec driver");
> > +MODULE_AUTHOR("Alexander Sverdlin <alexander.sverdlin@gmail.com>");
> > +MODULE_LICENSE("GPL");
>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813861;
	b=AMes2DfoOBDdmD0DCd5fz+94ryT/KrN1gYaqX7zee/wYDUVwfbRI0K1MGodyUVS2fstT
	 NaQ4EOxaL14ZlkALRW3XhRTEH4CPdcKAzy3Zx1Dlf2dBv1LEeedVsl3sfJonYF64Et+/X
	 xM1WIt1eh82vgq8TI2zb5Gw1UscoK6id78ASSK4HCTgEc5/4eE/ta55echw3z+8rAqJA0
	 OBBgl457LNpA96L3w0SffiqeNFO+nSWmIHQ5zn6YVI0RurkLrQqQcHI+eZiBvqDq+3Off
	 /HJ5HgJtVJ0dV8KZaKbh+C1ZNMEm/kmZKHBWZ2qjAjH6+8WPnx2rHAJiieaanIkT0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813861;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JVE3coePr1vlnFIxoRZQZ2fTUzczPJG4v+aRRxvtUhg=;
	b=xuH8gOzeOupkkrf8y4n7Q32eOJyUXW5UlzX7D3wOKrtRApZyS5F0cPHfJ7JDyLk8nmEL
	 vy80/Ckv8PwCSb5+PiXEw7Lhuibz0W16Y5zN87WWDp3Uel6z9SaYThptRTgXb/nn04XTv
	 XDy7mcSP6VNesJDWwtzoPpd63+cJT7H9B5esW7ulF5y2RyF35W2ViyB76+F4rFr+zVuG7
	 xdtGg1a0yZuuSNvrc5RJYVUg4lsNFoOc/U5ltcmikhJOnnn5+QTTi7818DGejn69oBSgZ
	 9GuZoIDo5Zw0MDrM+erI1AponMmeX6yuosA9KEgl2MyBZw9BRGFCtCUk4CAXgvxLwpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d372zp92;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CB18606A32F
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB18606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d372zp92
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E3FF2150C;
	Sun, 20 Dec 2026 16:44:15 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0E17F3F85F;
	Sun, 20 Dec 2026 16:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797813858; bh=4x7SnrUGCQ5oDK9Uvy83himgMEswFHw2sDeKtmAj0Lk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=d372zp92ysNA4QnTZVyTUtffu09ntqF8S3mCvt/erHHgjJj+jvUuC6oDdrf2HBu+u
	 U4K0egbSwXE5eKrpgSrQHgwDf838l0ZIY3agNyu+35/wl9wqlZr8zwN7aY0iDThjvt
	 J385ZPFAyFOiSV79As4kkrPHjiC4FHVqsUR8hkjY=
Date: Mon, 21 Dec 2026 01:43:44 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Chen-Yu
 Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel
 Holland <samuel@sholland.org>, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
Message-ID: <20261221014344.46f40090@ryzen.lan>
In-Reply-To: <20261219203215.343285-4-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	<20261219203215.343285-4-alexander.sverdlin@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 21:32:06 +0100
Alexander Sverdlin <alexander.sverdlin@gmail.com> wrote:

Hi Alexander,

> Add a driver for the audio codec embedded in the Allwinner A100 and A133

Why is this *adding* a new driver? A somewhat shallow look make the
A133 and the H616 appear to be pretty similar, if not identical, at
least for the DAC part? So shall we not add support for the A133 to the
existing sun4i-codec.c driver? There are SoCs with ADC supported, so it
might just be a matter of declaring the new SoC? Maybe adding the new
register mapping for the ADC registers, similar to how the H616 added
new addresses to the DAC part?

Cheers,
Andre

> SoCs. It registers a single component with two DAIs: the FIFO interface
> backed by the generic dmaengine PCM, and the analog codec with DACs, ADCs,
> headphone amplifier, line output and two microphone inputs.
> 
> Playback supports 8 kHz to 192 kHz and capture 8 kHz to 48 kHz, in S16_LE
> and S32_LE, mono or stereo. The initial analog settings come from the
> Allwinner BSP driver. The line output mode is configured by the
> allwinner,lineout-differential property.
> 
> Current limitations:
> - Playback and capture must use the same rate family (48 kHz or 44.1 kHz),
>   as both module clocks are derived from the audio PLL.
> - Headphone jack detection is not supported, the interrupt is unused.
> - The DRC block is not supported.
> 
> Runtime PM support:
> - Gate the bus clock, hold the codec in reset and disable the avcc supply
>   while the codec is idle, and use the same callbacks for system sleep.
> - Cache the registers, seeded with their reset values, so that controls and
>   DAPM keep working while the codec is suspended and the configuration is
>   restored on resume.
> 
> High-pass filters:
> - DAC and ADC paths contain a high-pass filter with a cutoff below 1 Hz,
>   mainly useful to remove the DC offset from recordings.
> - Their coefficients reset to the values used by the Allwinner BSP driver.
> - Expose the filters as switches, off by default as in the BSP driver.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> ---
>  sound/soc/sunxi/Kconfig             |  12 +
>  sound/soc/sunxi/Makefile            |   1 +
>  sound/soc/sunxi/sun50i-a100-codec.c | 816 ++++++++++++++++++++++++++++
>  3 files changed, 829 insertions(+)
>  create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c
> 
> diff --git a/sound/soc/sunxi/Kconfig b/sound/soc/sunxi/Kconfig
> index c8a626396e9a4..daae19f92a21b 100644
> --- a/sound/soc/sunxi/Kconfig
> +++ b/sound/soc/sunxi/Kconfig
> @@ -38,6 +38,18 @@ config SND_SUN50I_CODEC_ANALOG
>  	  Say Y or M if you want to add support for the analog controls for
>  	  the codec embedded in Allwinner A64 SoC.
>  
> +config SND_SUN50I_A100_CODEC
> +	tristate "Allwinner A100 Codec Support"
> +	depends on (ARM64 && ARCH_SUNXI) || COMPILE_TEST
> +	depends on COMMON_CLK
> +	select SND_SOC_GENERIC_DMAENGINE_PCM
> +	select REGMAP_MMIO
> +	help
> +	  Say Y or M to add support for the audio codec embedded in the
> +	  Allwinner A100 and A133 SoCs. The codec provides the playback and
> +	  capture FIFOs together with the DACs, ADCs, headphone amplifier,
> +	  line output and microphone inputs.
> +
>  config SND_SUN4I_I2S
>  	tristate "Allwinner A10 I2S Support"
>  	select SND_SOC_GENERIC_DMAENGINE_PCM
> diff --git a/sound/soc/sunxi/Makefile b/sound/soc/sunxi/Makefile
> index 4483fe9c94ef5..88a33a002f9ef 100644
> --- a/sound/soc/sunxi/Makefile
> +++ b/sound/soc/sunxi/Makefile
> @@ -4,6 +4,7 @@ obj-$(CONFIG_SND_SUN4I_I2S) += sun4i-i2s.o
>  obj-$(CONFIG_SND_SUN4I_SPDIF) += sun4i-spdif.o
>  obj-$(CONFIG_SND_SUN8I_CODEC_ANALOG) += sun8i-codec-analog.o
>  obj-$(CONFIG_SND_SUN50I_CODEC_ANALOG) += sun50i-codec-analog.o
> +obj-$(CONFIG_SND_SUN50I_A100_CODEC) += sun50i-a100-codec.o
>  obj-$(CONFIG_SND_SUN8I_CODEC) += sun8i-codec.o
>  obj-$(CONFIG_SND_SUN8I_ADDA_PR_REGMAP) += sun8i-adda-pr-regmap.o
>  obj-$(CONFIG_SND_SUN50I_DMIC) += sun50i-dmic.o
> diff --git a/sound/soc/sunxi/sun50i-a100-codec.c b/sound/soc/sunxi/sun50i-a100-codec.c
> new file mode 100644
> index 0000000000000..f9c8220caccfe
> --- /dev/null
> +++ b/sound/soc/sunxi/sun50i-a100-codec.c
> @@ -0,0 +1,816 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Allwinner A100/A133 audio codec driver
> + *
> + * Copyright (C) 2026 Alexander Sverdlin <alexander.sverdlin@gmail.com>
> + *
> + * Based on the Allwinner BSP driver:
> + * Copyright (C) 2020 - 2023 Allwinner Technology Co., Ltd.
> + * Copyright (C) 2022 Dby <dby@allwinnertech.com>
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk.h>
> +#include <linux/delay.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/reset.h>
> +
> +#include <sound/dmaengine_pcm.h>
> +#include <sound/pcm_params.h>
> +#include <sound/soc.h>
> +#include <sound/tlv.h>
> +
> +#define SUN50I_A100_CODEC_DAC_DPC		0x000
> +#define SUN50I_A100_CODEC_DAC_DPC_EN_DA			31
> +
> +#define SUN50I_A100_CODEC_DAC_VOL_CTRL		0x004
> +#define SUN50I_A100_CODEC_DAC_VOL_CTRL_SEL		BIT(16)
> +#define SUN50I_A100_CODEC_DAC_VOL_CTRL_L		8
> +#define SUN50I_A100_CODEC_DAC_VOL_CTRL_R		0
> +
> +#define SUN50I_A100_CODEC_DAC_FIFOC		0x010
> +#define SUN50I_A100_CODEC_DAC_FIFOC_FS			GENMASK(31, 29)
> +#define SUN50I_A100_CODEC_DAC_FIFOC_FIFO_MODE		GENMASK(25, 24)
> +#define SUN50I_A100_CODEC_DAC_FIFOC_MONO_EN		BIT(6)
> +#define SUN50I_A100_CODEC_DAC_FIFOC_SAMPLE_BITS		BIT(5)
> +#define SUN50I_A100_CODEC_DAC_FIFOC_DRQ_EN		BIT(4)
> +#define SUN50I_A100_CODEC_DAC_FIFOC_FLUSH		BIT(0)
> +
> +#define SUN50I_A100_CODEC_DAC_FIFOS		0x014
> +#define SUN50I_A100_CODEC_DAC_FIFOS_INT_MASK		GENMASK(3, 1)
> +
> +#define SUN50I_A100_CODEC_DAC_TXDATA		0x020
> +#define SUN50I_A100_CODEC_DAC_CNT		0x024
> +
> +#define SUN50I_A100_CODEC_ADC_FIFOC		0x030
> +#define SUN50I_A100_CODEC_ADC_FIFOC_FS			GENMASK(31, 29)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_EN_AD		28
> +#define SUN50I_A100_CODEC_ADC_FIFOC_FDT			GENMASK(27, 26)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_DFEN		BIT(25)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_FIFO_MODE		BIT(24)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_VOL_SEL		BIT(17)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_SAMPLE_BITS		BIT(16)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_ADCR_EN		BIT(13)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_ADCL_EN		BIT(12)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_DRQ_EN		BIT(3)
> +#define SUN50I_A100_CODEC_ADC_FIFOC_FLUSH		BIT(0)
> +
> +#define SUN50I_A100_CODEC_ADC_VOL_CTRL		0x034
> +#define SUN50I_A100_CODEC_ADC_VOL_CTRL_L		8
> +#define SUN50I_A100_CODEC_ADC_VOL_CTRL_R		0
> +
> +#define SUN50I_A100_CODEC_ADC_FIFOS		0x038
> +#define SUN50I_A100_CODEC_ADC_FIFOS_INT_MASK		(BIT(3) | BIT(1))
> +
> +#define SUN50I_A100_CODEC_ADC_RXDATA		0x040
> +#define SUN50I_A100_CODEC_ADC_CNT		0x044
> +
> +#define SUN50I_A100_CODEC_DAC_DAP_CTL		0x0f0
> +#define SUN50I_A100_CODEC_ADC_DAP_CTL		0x0f8
> +#define SUN50I_A100_CODEC_DAP_CTL_EN			BIT(31)
> +#define SUN50I_A100_CODEC_DAP_CTL_HPF_EN		28
> +
> +#define SUN50I_A100_CODEC_ADCL_REG		0x300
> +#define SUN50I_A100_CODEC_ADCR_REG		0x304
> +#define SUN50I_A100_CODEC_ADCX_REG_EN			31
> +#define SUN50I_A100_CODEC_ADCX_REG_PGA_GAIN		8
> +
> +#define SUN50I_A100_CODEC_DAC_REG		0x310
> +#define SUN50I_A100_CODEC_DAC_REG_HP_GAIN		28
> +#define SUN50I_A100_CODEC_DAC_REG_DACL_EN		15
> +#define SUN50I_A100_CODEC_DAC_REG_DACR_EN		14
> +#define SUN50I_A100_CODEC_DAC_REG_LINEOUTL_EN		13
> +#define SUN50I_A100_CODEC_DAC_REG_LMUTE			12
> +#define SUN50I_A100_CODEC_DAC_REG_LINEOUTL_DIFF		6
> +#define SUN50I_A100_CODEC_DAC_REG_LINEOUT_VOL		0
> +
> +#define SUN50I_A100_CODEC_MICBIAS_REG		0x318
> +#define SUN50I_A100_CODEC_MICBIAS_REG_HMICBIAS_EN	15
> +#define SUN50I_A100_CODEC_MICBIAS_REG_MMICBIAS_EN	7
> +
> +#define SUN50I_A100_CODEC_HP_REG		0x324
> +#define SUN50I_A100_CODEC_HP_REG_HPPA_EN		15
> +#define SUN50I_A100_CODEC_HP_REG_HPPA_DEL		GENMASK(9, 8)
> +#define SUN50I_A100_CODEC_HP_REG_CP_CLKS		GENMASK(7, 6)
> +#define SUN50I_A100_CODEC_HP_REG_HPCALIFIRST		BIT(3)
> +
> +#define SUN50I_A100_CODEC_HMIC_STS		0x32c
> +
> +#define SUN50I_A100_CODEC_DMA_MAX_BURST		8
> +
> +struct sun50i_a100_codec {
> +	struct regmap *regmap;
> +	struct clk *clk_bus;
> +	struct clk *clk_dac;
> +	struct clk *clk_adc;
> +	struct reset_control *rst;
> +	struct regulator *avcc;
> +	struct snd_dmaengine_dai_dma_data playback_dma_data;
> +	struct snd_dmaengine_dai_dma_data capture_dma_data;
> +	/* Module clock rate per stream direction, 0 when not configured */
> +	unsigned long clk_rate[2];
> +	bool lineout_differential;
> +};
> +
> +static int sun50i_a100_codec_get_hw_rate(unsigned int rate)
> +{
> +	switch (rate) {
> +	case 48000:
> +	case 44100:
> +		return 0;
> +	case 32000:
> +		return 1;
> +	case 24000:
> +	case 22050:
> +		return 2;
> +	case 16000:
> +		return 3;
> +	case 12000:
> +	case 11025:
> +		return 4;
> +	case 8000:
> +		return 5;
> +	case 192000:
> +		return 6;
> +	case 96000:
> +		return 7;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static unsigned long sun50i_a100_codec_clk_rate(unsigned int rate)
> +{
> +	/* 44.1 kHz family rates are not multiples of 4 kHz */
> +	return rate % 4000 ? 22579200 : 24576000;
> +}
> +
> +static int sun50i_a100_codec_hw_params_playback(struct sun50i_a100_codec *codec,
> +						struct snd_pcm_hw_params *params,
> +						unsigned int hw_rate)
> +{
> +	u32 val = FIELD_PREP(SUN50I_A100_CODEC_DAC_FIFOC_FS, hw_rate);
> +
> +	if (params_channels(params) == 1)
> +		val |= SUN50I_A100_CODEC_DAC_FIFOC_MONO_EN;
> +
> +	switch (params_format(params)) {
> +	case SNDRV_PCM_FORMAT_S16_LE:
> +		/* Take the sample from TXDATA[15:0] */
> +		val |= FIELD_PREP(SUN50I_A100_CODEC_DAC_FIFOC_FIFO_MODE, 3);
> +		codec->playback_dma_data.addr_width = DMA_SLAVE_BUSWIDTH_2_BYTES;
> +		break;
> +	case SNDRV_PCM_FORMAT_S32_LE:
> +		val |= SUN50I_A100_CODEC_DAC_FIFOC_SAMPLE_BITS;
> +		codec->playback_dma_data.addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return regmap_update_bits(codec->regmap, SUN50I_A100_CODEC_DAC_FIFOC,
> +				  SUN50I_A100_CODEC_DAC_FIFOC_FS |
> +				  SUN50I_A100_CODEC_DAC_FIFOC_FIFO_MODE |
> +				  SUN50I_A100_CODEC_DAC_FIFOC_MONO_EN |
> +				  SUN50I_A100_CODEC_DAC_FIFOC_SAMPLE_BITS, val);
> +}
> +
> +static int sun50i_a100_codec_hw_params_capture(struct sun50i_a100_codec *codec,
> +					       struct snd_pcm_hw_params *params,
> +					       unsigned int hw_rate)
> +{
> +	u32 val = FIELD_PREP(SUN50I_A100_CODEC_ADC_FIFOC_FS, hw_rate) |
> +		  SUN50I_A100_CODEC_ADC_FIFOC_ADCL_EN;
> +
> +	if (params_channels(params) == 2)
> +		val |= SUN50I_A100_CODEC_ADC_FIFOC_ADCR_EN;
> +
> +	switch (params_format(params)) {
> +	case SNDRV_PCM_FORMAT_S16_LE:
> +		/* Put the sign-extended sample into RXDATA[15:0] */
> +		val |= SUN50I_A100_CODEC_ADC_FIFOC_FIFO_MODE;
> +		codec->capture_dma_data.addr_width = DMA_SLAVE_BUSWIDTH_2_BYTES;
> +		break;
> +	case SNDRV_PCM_FORMAT_S32_LE:
> +		val |= SUN50I_A100_CODEC_ADC_FIFOC_SAMPLE_BITS;
> +		codec->capture_dma_data.addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return regmap_update_bits(codec->regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> +				  SUN50I_A100_CODEC_ADC_FIFOC_FS |
> +				  SUN50I_A100_CODEC_ADC_FIFOC_FIFO_MODE |
> +				  SUN50I_A100_CODEC_ADC_FIFOC_SAMPLE_BITS |
> +				  SUN50I_A100_CODEC_ADC_FIFOC_ADCR_EN |
> +				  SUN50I_A100_CODEC_ADC_FIFOC_ADCL_EN, val);
> +}
> +
> +static int sun50i_a100_codec_hw_params(struct snd_pcm_substream *substream,
> +				       struct snd_pcm_hw_params *params,
> +				       struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +	int stream = substream->stream;
> +	unsigned int rate = params_rate(params);
> +	unsigned long clk_rate, other_rate;
> +	int hw_rate, ret;
> +
> +	hw_rate = sun50i_a100_codec_get_hw_rate(rate);
> +	if (hw_rate < 0)
> +		return hw_rate;
> +
> +	clk_rate = sun50i_a100_codec_clk_rate(rate);
> +	other_rate = READ_ONCE(codec->clk_rate[!stream]);
> +	if (other_rate && other_rate != clk_rate)
> +		return -EBUSY;
> +
> +	if (stream == SNDRV_PCM_STREAM_PLAYBACK) {
> +		ret = clk_set_rate(codec->clk_dac, clk_rate);
> +		if (ret)
> +			return ret;
> +
> +		ret = sun50i_a100_codec_hw_params_playback(codec, params, hw_rate);
> +	} else {
> +		ret = clk_set_rate(codec->clk_adc, clk_rate);
> +		if (ret)
> +			return ret;
> +
> +		ret = sun50i_a100_codec_hw_params_capture(codec, params, hw_rate);
> +	}
> +	if (ret)
> +		return ret;
> +
> +	WRITE_ONCE(codec->clk_rate[stream], clk_rate);
> +
> +	return 0;
> +}
> +
> +static int sun50i_a100_codec_hw_free(struct snd_pcm_substream *substream,
> +				     struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +
> +	WRITE_ONCE(codec->clk_rate[substream->stream], 0);
> +
> +	return 0;
> +}
> +
> +static const unsigned int sun50i_a100_codec_rates_48k[] = {
> +	8000, 12000, 16000, 24000, 32000, 48000, 96000, 192000,
> +};
> +
> +static const unsigned int sun50i_a100_codec_rates_44k1[] = {
> +	11025, 22050, 44100,
> +};
> +
> +/* DAC and ADC module clocks share the audio PLL, keep both on one rate family */
> +static int sun50i_a100_codec_rate_rule(struct snd_pcm_hw_params *params,
> +				       struct snd_pcm_hw_rule *rule)
> +{
> +	unsigned long other_rate = READ_ONCE(*(unsigned long *)rule->private);
> +	struct snd_interval *rate = hw_param_interval(params,
> +						      SNDRV_PCM_HW_PARAM_RATE);
> +
> +	if (!other_rate)
> +		return 0;
> +
> +	if (other_rate == sun50i_a100_codec_clk_rate(48000))
> +		return snd_interval_list(rate, ARRAY_SIZE(sun50i_a100_codec_rates_48k),
> +					 sun50i_a100_codec_rates_48k, 0);
> +
> +	return snd_interval_list(rate, ARRAY_SIZE(sun50i_a100_codec_rates_44k1),
> +				 sun50i_a100_codec_rates_44k1, 0);
> +}
> +
> +static int sun50i_a100_codec_startup(struct snd_pcm_substream *substream,
> +				     struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +	int stream = substream->stream;
> +	int ret;
> +
> +	ret = snd_pcm_hw_rule_add(substream->runtime, 0, SNDRV_PCM_HW_PARAM_RATE,
> +				  sun50i_a100_codec_rate_rule,
> +				  &codec->clk_rate[!stream],
> +				  SNDRV_PCM_HW_PARAM_RATE, -1);
> +	if (ret)
> +		return ret;
> +
> +	if (stream == SNDRV_PCM_STREAM_PLAYBACK)
> +		return clk_prepare_enable(codec->clk_dac);
> +
> +	return clk_prepare_enable(codec->clk_adc);
> +}
> +
> +static void sun50i_a100_codec_shutdown(struct snd_pcm_substream *substream,
> +				       struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +
> +	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
> +		clk_disable_unprepare(codec->clk_dac);
> +	else
> +		clk_disable_unprepare(codec->clk_adc);
> +}
> +
> +static int sun50i_a100_codec_prepare(struct snd_pcm_substream *substream,
> +				     struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +	struct regmap *regmap = codec->regmap;
> +
> +	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
> +		regmap_set_bits(regmap, SUN50I_A100_CODEC_DAC_FIFOC,
> +				SUN50I_A100_CODEC_DAC_FIFOC_FLUSH);
> +		/* FLUSH self-clears, drop it from the cache so it is not written again */
> +		regmap_clear_bits(regmap, SUN50I_A100_CODEC_DAC_FIFOC,
> +				  SUN50I_A100_CODEC_DAC_FIFOC_FLUSH);
> +		regmap_write(regmap, SUN50I_A100_CODEC_DAC_FIFOS,
> +			     SUN50I_A100_CODEC_DAC_FIFOS_INT_MASK);
> +		regmap_write(regmap, SUN50I_A100_CODEC_DAC_CNT, 0);
> +	} else {
> +		regmap_set_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> +				SUN50I_A100_CODEC_ADC_FIFOC_FLUSH);
> +		regmap_clear_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> +				  SUN50I_A100_CODEC_ADC_FIFOC_FLUSH);
> +		regmap_write(regmap, SUN50I_A100_CODEC_ADC_FIFOS,
> +			     SUN50I_A100_CODEC_ADC_FIFOS_INT_MASK);
> +		regmap_write(regmap, SUN50I_A100_CODEC_ADC_CNT, 0);
> +	}
> +
> +	return 0;
> +}
> +
> +static int sun50i_a100_codec_trigger(struct snd_pcm_substream *substream,
> +				     int cmd, struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +	unsigned int reg, drq;
> +
> +	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
> +		reg = SUN50I_A100_CODEC_DAC_FIFOC;
> +		drq = SUN50I_A100_CODEC_DAC_FIFOC_DRQ_EN;
> +	} else {
> +		reg = SUN50I_A100_CODEC_ADC_FIFOC;
> +		drq = SUN50I_A100_CODEC_ADC_FIFOC_DRQ_EN;
> +	}
> +
> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +	case SNDRV_PCM_TRIGGER_RESUME:
> +	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +		return regmap_set_bits(codec->regmap, reg, drq);
> +	case SNDRV_PCM_TRIGGER_STOP:
> +	case SNDRV_PCM_TRIGGER_SUSPEND:
> +	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
> +		return regmap_clear_bits(codec->regmap, reg, drq);
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int sun50i_a100_codec_dai_probe(struct snd_soc_dai *dai)
> +{
> +	struct sun50i_a100_codec *codec = snd_soc_dai_get_drvdata(dai);
> +
> +	snd_soc_dai_init_dma_data(dai, &codec->playback_dma_data,
> +				  &codec->capture_dma_data);
> +
> +	return 0;
> +}
> +
> +static const struct snd_soc_dai_ops sun50i_a100_codec_fifo_dai_ops = {
> +	.probe		= sun50i_a100_codec_dai_probe,
> +	.startup	= sun50i_a100_codec_startup,
> +	.shutdown	= sun50i_a100_codec_shutdown,
> +	.hw_params	= sun50i_a100_codec_hw_params,
> +	.hw_free	= sun50i_a100_codec_hw_free,
> +	.prepare	= sun50i_a100_codec_prepare,
> +	.trigger	= sun50i_a100_codec_trigger,
> +};
> +
> +#define SUN50I_A100_CODEC_PLAYBACK_RATES	(SNDRV_PCM_RATE_8000_48000 | \
> +						 SNDRV_PCM_RATE_12000 | \
> +						 SNDRV_PCM_RATE_24000 | \
> +						 SNDRV_PCM_RATE_96000 | \
> +						 SNDRV_PCM_RATE_192000)
> +
> +#define SUN50I_A100_CODEC_CAPTURE_RATES		(SNDRV_PCM_RATE_8000_48000 | \
> +						 SNDRV_PCM_RATE_12000 | \
> +						 SNDRV_PCM_RATE_24000)
> +
> +#define SUN50I_A100_CODEC_FORMATS		(SNDRV_PCM_FMTBIT_S16_LE | \
> +						 SNDRV_PCM_FMTBIT_S32_LE)
> +
> +static struct snd_soc_dai_driver sun50i_a100_codec_dais[] = {
> +	{
> +		.name	= "sun50i-a100-codec-fifo",
> +		.ops	= &sun50i_a100_codec_fifo_dai_ops,
> +		.playback = {
> +			.stream_name	= "FIFO Playback",
> +			.channels_min	= 1,
> +			.channels_max	= 2,
> +			.rates		= SUN50I_A100_CODEC_PLAYBACK_RATES,
> +			.formats	= SUN50I_A100_CODEC_FORMATS,
> +		},
> +		.capture = {
> +			.stream_name	= "FIFO Capture",
> +			.channels_min	= 1,
> +			.channels_max	= 2,
> +			.rates		= SUN50I_A100_CODEC_CAPTURE_RATES,
> +			.formats	= SUN50I_A100_CODEC_FORMATS,
> +		},
> +	},
> +	{
> +		.name	= "sun50i-a100-codec",
> +		.playback = {
> +			.stream_name	= "Codec Playback",
> +			.channels_min	= 1,
> +			.channels_max	= 2,
> +			.rates		= SUN50I_A100_CODEC_PLAYBACK_RATES,
> +			.formats	= SUN50I_A100_CODEC_FORMATS,
> +		},
> +		.capture = {
> +			.stream_name	= "Codec Capture",
> +			.channels_min	= 1,
> +			.channels_max	= 2,
> +			.rates		= SUN50I_A100_CODEC_CAPTURE_RATES,
> +			.formats	= SUN50I_A100_CODEC_FORMATS,
> +		},
> +	},
> +};
> +
> +static const DECLARE_TLV_DB_SCALE(sun50i_a100_codec_vol_scale, -12000, 75, 1);
> +static const DECLARE_TLV_DB_SCALE(sun50i_a100_codec_hp_vol_scale, -4200, 600, 0);
> +
> +static const DECLARE_TLV_DB_RANGE(sun50i_a100_codec_lineout_vol_scale,
> +	0, 1, TLV_DB_SCALE_ITEM(TLV_DB_GAIN_MUTE, 0, 1),
> +	2, 31, TLV_DB_SCALE_ITEM(-4350, 150, 0),
> +);
> +
> +static const DECLARE_TLV_DB_RANGE(sun50i_a100_codec_mic_gain_scale,
> +	0, 0, TLV_DB_SCALE_ITEM(0, 0, 0),
> +	1, 3, TLV_DB_SCALE_ITEM(600, 0, 0),
> +	4, 31, TLV_DB_SCALE_ITEM(900, 100, 0),
> +);
> +
> +static const struct snd_kcontrol_new sun50i_a100_codec_controls[] = {
> +	/* Limit to 0xa0 (0 dB), digital gain above it only clips */
> +	SOC_DOUBLE_TLV("DAC Playback Volume", SUN50I_A100_CODEC_DAC_VOL_CTRL,
> +		       SUN50I_A100_CODEC_DAC_VOL_CTRL_L,
> +		       SUN50I_A100_CODEC_DAC_VOL_CTRL_R, 0xa0, 0,
> +		       sun50i_a100_codec_vol_scale),
> +	SOC_DOUBLE_TLV("ADC Capture Volume", SUN50I_A100_CODEC_ADC_VOL_CTRL,
> +		       SUN50I_A100_CODEC_ADC_VOL_CTRL_L,
> +		       SUN50I_A100_CODEC_ADC_VOL_CTRL_R, 0xff, 0,
> +		       sun50i_a100_codec_vol_scale),
> +	SOC_SINGLE_TLV("Headphone Playback Volume", SUN50I_A100_CODEC_DAC_REG,
> +		       SUN50I_A100_CODEC_DAC_REG_HP_GAIN, 0x7, 1,
> +		       sun50i_a100_codec_hp_vol_scale),
> +	SOC_SINGLE_TLV("Line Out Playback Volume", SUN50I_A100_CODEC_DAC_REG,
> +		       SUN50I_A100_CODEC_DAC_REG_LINEOUT_VOL, 0x1f, 0,
> +		       sun50i_a100_codec_lineout_vol_scale),
> +	SOC_SINGLE("Line Out Playback Switch", SUN50I_A100_CODEC_DAC_REG,
> +		   SUN50I_A100_CODEC_DAC_REG_LMUTE, 1, 0),
> +	SOC_SINGLE("DAC High Pass Filter Playback Switch", SUN50I_A100_CODEC_DAC_DAP_CTL,
> +		   SUN50I_A100_CODEC_DAP_CTL_HPF_EN, 1, 0),
> +	SOC_SINGLE("ADC High Pass Filter Capture Switch", SUN50I_A100_CODEC_ADC_DAP_CTL,
> +		   SUN50I_A100_CODEC_DAP_CTL_HPF_EN, 1, 0),
> +	SOC_SINGLE_TLV("Mic1 Boost Capture Volume", SUN50I_A100_CODEC_ADCL_REG,
> +		       SUN50I_A100_CODEC_ADCX_REG_PGA_GAIN, 0x1f, 0,
> +		       sun50i_a100_codec_mic_gain_scale),
> +	SOC_SINGLE_TLV("Mic2 Boost Capture Volume", SUN50I_A100_CODEC_ADCR_REG,
> +		       SUN50I_A100_CODEC_ADCX_REG_PGA_GAIN, 0x1f, 0,
> +		       sun50i_a100_codec_mic_gain_scale),
> +};
> +
> +static int sun50i_a100_codec_dac_event(struct snd_soc_dapm_widget *w,
> +				       struct snd_kcontrol *kcontrol, int event)
> +{
> +	/* Let the digital part settle before the analog DACs are enabled */
> +	fsleep(10 * USEC_PER_MSEC);
> +
> +	return 0;
> +}
> +
> +static const struct snd_soc_dapm_widget sun50i_a100_codec_widgets[] = {
> +	SND_SOC_DAPM_REGULATOR_SUPPLY("cpvin", 0, 0),
> +
> +	/* Playback */
> +	SND_SOC_DAPM_SUPPLY("DAC Enable", SUN50I_A100_CODEC_DAC_DPC,
> +			    SUN50I_A100_CODEC_DAC_DPC_EN_DA, 0,
> +			    sun50i_a100_codec_dac_event, SND_SOC_DAPM_POST_PMU),
> +	SND_SOC_DAPM_DAC("Left DAC", "Codec Playback", SUN50I_A100_CODEC_DAC_REG,
> +			 SUN50I_A100_CODEC_DAC_REG_DACL_EN, 0),
> +	SND_SOC_DAPM_DAC("Right DAC", "Codec Playback", SUN50I_A100_CODEC_DAC_REG,
> +			 SUN50I_A100_CODEC_DAC_REG_DACR_EN, 0),
> +
> +	SND_SOC_DAPM_OUT_DRV("Headphone Amp", SUN50I_A100_CODEC_HP_REG,
> +			     SUN50I_A100_CODEC_HP_REG_HPPA_EN, 0, NULL, 0),
> +	SND_SOC_DAPM_OUTPUT("HPOUTL"),
> +	SND_SOC_DAPM_OUTPUT("HPOUTR"),
> +
> +	SND_SOC_DAPM_OUT_DRV("Line Out Amp", SUN50I_A100_CODEC_DAC_REG,
> +			     SUN50I_A100_CODEC_DAC_REG_LINEOUTL_EN, 0, NULL, 0),
> +	SND_SOC_DAPM_OUTPUT("LINEOUT"),
> +
> +	/* Capture */
> +	SND_SOC_DAPM_SUPPLY("MBIAS", SUN50I_A100_CODEC_MICBIAS_REG,
> +			    SUN50I_A100_CODEC_MICBIAS_REG_MMICBIAS_EN, 0, NULL, 0),
> +	SND_SOC_DAPM_SUPPLY("HBIAS", SUN50I_A100_CODEC_MICBIAS_REG,
> +			    SUN50I_A100_CODEC_MICBIAS_REG_HMICBIAS_EN, 0, NULL, 0),
> +	SND_SOC_DAPM_INPUT("MIC1"),
> +	SND_SOC_DAPM_INPUT("MIC2"),
> +
> +	SND_SOC_DAPM_SUPPLY("ADC Enable", SUN50I_A100_CODEC_ADC_FIFOC,
> +			    SUN50I_A100_CODEC_ADC_FIFOC_EN_AD, 0, NULL, 0),
> +	/* Each enable bit also powers the corresponding microphone amplifier */
> +	SND_SOC_DAPM_ADC("Left ADC", "Codec Capture", SUN50I_A100_CODEC_ADCL_REG,
> +			 SUN50I_A100_CODEC_ADCX_REG_EN, 0),
> +	SND_SOC_DAPM_ADC("Right ADC", "Codec Capture", SUN50I_A100_CODEC_ADCR_REG,
> +			 SUN50I_A100_CODEC_ADCX_REG_EN, 0),
> +};
> +
> +static const struct snd_soc_dapm_route sun50i_a100_codec_routes[] = {
> +	{ "Left DAC", NULL, "DAC Enable" },
> +	{ "Right DAC", NULL, "DAC Enable" },
> +
> +	{ "Headphone Amp", NULL, "Left DAC" },
> +	{ "Headphone Amp", NULL, "Right DAC" },
> +	{ "Headphone Amp", NULL, "cpvin" },
> +	{ "HPOUTL", NULL, "Headphone Amp" },
> +	{ "HPOUTR", NULL, "Headphone Amp" },
> +
> +	{ "Line Out Amp", NULL, "Left DAC" },
> +	{ "LINEOUT", NULL, "Line Out Amp" },
> +
> +	{ "Left ADC", NULL, "ADC Enable" },
> +	{ "Right ADC", NULL, "ADC Enable" },
> +	{ "Left ADC", NULL, "MIC1" },
> +	{ "Right ADC", NULL, "MIC2" },
> +};
> +
> +static const struct snd_soc_component_driver sun50i_a100_codec_component = {
> +	.name			= "sun50i-a100-codec",
> +	.controls		= sun50i_a100_codec_controls,
> +	.num_controls		= ARRAY_SIZE(sun50i_a100_codec_controls),
> +	.dapm_widgets		= sun50i_a100_codec_widgets,
> +	.num_dapm_widgets	= ARRAY_SIZE(sun50i_a100_codec_widgets),
> +	.dapm_routes		= sun50i_a100_codec_routes,
> +	.num_dapm_routes	= ARRAY_SIZE(sun50i_a100_codec_routes),
> +	.use_pmdown_time	= 1,
> +	.endianness		= 1,
> +};
> +
> +static bool sun50i_a100_codec_volatile_reg(struct device *dev, unsigned int reg)
> +{
> +	switch (reg) {
> +	case SUN50I_A100_CODEC_DAC_FIFOS:
> +	case SUN50I_A100_CODEC_DAC_TXDATA:
> +	case SUN50I_A100_CODEC_DAC_CNT:
> +	case SUN50I_A100_CODEC_ADC_FIFOS:
> +	case SUN50I_A100_CODEC_ADC_RXDATA:
> +	case SUN50I_A100_CODEC_ADC_CNT:
> +	case SUN50I_A100_CODEC_HMIC_STS:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}
> +
> +static const struct reg_default sun50i_a100_codec_reg_defaults[] = {
> +	{ SUN50I_A100_CODEC_DAC_DPC,		0x00000000 },
> +	{ SUN50I_A100_CODEC_DAC_VOL_CTRL,	0x0000a0a0 },
> +	{ SUN50I_A100_CODEC_DAC_FIFOC,		0x00004000 },
> +	{ SUN50I_A100_CODEC_ADC_FIFOC,		0x00000400 },
> +	{ SUN50I_A100_CODEC_ADC_VOL_CTRL,	0x0000a0a0 },
> +	{ SUN50I_A100_CODEC_DAC_DAP_CTL,	0x00000000 },
> +	{ SUN50I_A100_CODEC_ADC_DAP_CTL,	0x00000000 },
> +	{ SUN50I_A100_CODEC_ADCL_REG,		0x000c0055 },
> +	{ SUN50I_A100_CODEC_ADCR_REG,		0x000c0055 },
> +	{ SUN50I_A100_CODEC_DAC_REG,		0x00150000 },
> +	{ SUN50I_A100_CODEC_MICBIAS_REG,	0x40003030 },
> +	{ SUN50I_A100_CODEC_HP_REG,		0x80800c44 },
> +};
> +
> +static const struct regmap_config sun50i_a100_codec_regmap_config = {
> +	.reg_bits		= 32,
> +	.reg_stride		= 4,
> +	.val_bits		= 32,
> +	.max_register		= SUN50I_A100_CODEC_HMIC_STS,
> +	.volatile_reg		= sun50i_a100_codec_volatile_reg,
> +	.reg_defaults		= sun50i_a100_codec_reg_defaults,
> +	.num_reg_defaults	= ARRAY_SIZE(sun50i_a100_codec_reg_defaults),
> +	.cache_type		= REGCACHE_MAPLE,
> +};
> +
> +static void sun50i_a100_codec_init(struct sun50i_a100_codec *codec)
> +{
> +	struct regmap *regmap = codec->regmap;
> +
> +	regmap_assign_bits(regmap, SUN50I_A100_CODEC_DAC_REG,
> +			   BIT(SUN50I_A100_CODEC_DAC_REG_LINEOUTL_DIFF),
> +			   codec->lineout_differential);
> +
> +	/* Use the per-channel volume registers */
> +	regmap_set_bits(regmap, SUN50I_A100_CODEC_DAC_VOL_CTRL,
> +			SUN50I_A100_CODEC_DAC_VOL_CTRL_SEL);
> +	regmap_set_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> +			SUN50I_A100_CODEC_ADC_FIFOC_VOL_SEL);
> +
> +	/* The DAP passes audio through unless one of its filters is enabled */
> +	regmap_set_bits(regmap, SUN50I_A100_CODEC_DAC_DAP_CTL,
> +			SUN50I_A100_CODEC_DAP_CTL_EN);
> +	regmap_set_bits(regmap, SUN50I_A100_CODEC_ADC_DAP_CTL,
> +			SUN50I_A100_CODEC_DAP_CTL_EN);
> +
> +	/* Hold off ADC FIFO writes for 20 ms after enabling the ADC to avoid pops */
> +	regmap_update_bits(regmap, SUN50I_A100_CODEC_ADC_FIFOC,
> +			   SUN50I_A100_CODEC_ADC_FIFOC_FDT |
> +			   SUN50I_A100_CODEC_ADC_FIFOC_DFEN,
> +			   FIELD_PREP(SUN50I_A100_CODEC_ADC_FIFOC_FDT, 2) |
> +			   SUN50I_A100_CODEC_ADC_FIFOC_DFEN);
> +
> +	/* Headphone amplifier pop reduction and charge pump clock from the BSP */
> +	regmap_update_bits(regmap, SUN50I_A100_CODEC_HP_REG,
> +			   SUN50I_A100_CODEC_HP_REG_HPPA_DEL |
> +			   SUN50I_A100_CODEC_HP_REG_CP_CLKS |
> +			   SUN50I_A100_CODEC_HP_REG_HPCALIFIRST,
> +			   FIELD_PREP(SUN50I_A100_CODEC_HP_REG_HPPA_DEL, 3) |
> +			   FIELD_PREP(SUN50I_A100_CODEC_HP_REG_CP_CLKS, 2) |
> +			   SUN50I_A100_CODEC_HP_REG_HPCALIFIRST);
> +}
> +
> +static int sun50i_a100_codec_runtime_suspend(struct device *dev)
> +{
> +	struct sun50i_a100_codec *codec = dev_get_drvdata(dev);
> +
> +	regcache_cache_only(codec->regmap, true);
> +	reset_control_assert(codec->rst);
> +	clk_disable_unprepare(codec->clk_bus);
> +	regulator_disable(codec->avcc);
> +
> +	return 0;
> +}
> +
> +static int sun50i_a100_codec_runtime_resume(struct device *dev)
> +{
> +	struct sun50i_a100_codec *codec = dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret = regulator_enable(codec->avcc);
> +	if (ret)
> +		return ret;
> +
> +	ret = clk_prepare_enable(codec->clk_bus);
> +	if (ret)
> +		goto err_disable_avcc;
> +
> +	ret = reset_control_deassert(codec->rst);
> +	if (ret)
> +		goto err_disable_clk;
> +
> +	regcache_cache_only(codec->regmap, false);
> +	regcache_mark_dirty(codec->regmap);
> +	ret = regcache_sync(codec->regmap);
> +	if (ret)
> +		goto err_assert_reset;
> +
> +	return 0;
> +
> +err_assert_reset:
> +	regcache_cache_only(codec->regmap, true);
> +	reset_control_assert(codec->rst);
> +err_disable_clk:
> +	clk_disable_unprepare(codec->clk_bus);
> +err_disable_avcc:
> +	regulator_disable(codec->avcc);
> +
> +	return ret;
> +}
> +
> +static void sun50i_a100_codec_pm_disable(void *data)
> +{
> +	struct device *dev = data;
> +
> +	pm_runtime_disable(dev);
> +	if (!pm_runtime_status_suspended(dev))
> +		sun50i_a100_codec_runtime_suspend(dev);
> +}
> +
> +static int sun50i_a100_codec_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct sun50i_a100_codec *codec;
> +	struct resource *res;
> +	void __iomem *base;
> +	int ret;
> +
> +	codec = devm_kzalloc_obj(dev, *codec);
> +	if (!codec)
> +		return -ENOMEM;
> +
> +	platform_set_drvdata(pdev, codec);
> +
> +	codec->lineout_differential =
> +		device_property_read_bool(dev, "allwinner,lineout-differential");
> +
> +	base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	codec->regmap = devm_regmap_init_mmio(dev, base,
> +					      &sun50i_a100_codec_regmap_config);
> +	if (IS_ERR(codec->regmap))
> +		return dev_err_probe(dev, PTR_ERR(codec->regmap),
> +				     "failed to create regmap\n");
> +
> +	codec->clk_bus = devm_clk_get(dev, "bus");
> +	if (IS_ERR(codec->clk_bus))
> +		return dev_err_probe(dev, PTR_ERR(codec->clk_bus),
> +				     "failed to get bus clock\n");
> +
> +	codec->clk_dac = devm_clk_get(dev, "dac");
> +	if (IS_ERR(codec->clk_dac))
> +		return dev_err_probe(dev, PTR_ERR(codec->clk_dac),
> +				     "failed to get DAC clock\n");
> +
> +	codec->clk_adc = devm_clk_get(dev, "adc");
> +	if (IS_ERR(codec->clk_adc))
> +		return dev_err_probe(dev, PTR_ERR(codec->clk_adc),
> +				     "failed to get ADC clock\n");
> +
> +	codec->rst = devm_reset_control_get_exclusive(dev, NULL);
> +	if (IS_ERR(codec->rst))
> +		return dev_err_probe(dev, PTR_ERR(codec->rst),
> +				     "failed to get reset control\n");
> +
> +	codec->avcc = devm_regulator_get(dev, "avcc");
> +	if (IS_ERR(codec->avcc))
> +		return dev_err_probe(dev, PTR_ERR(codec->avcc),
> +				     "failed to get avcc supply\n");
> +
> +	/* The hardware is off until the first runtime resume syncs the cache */
> +	regcache_cache_only(codec->regmap, true);
> +	sun50i_a100_codec_init(codec);
> +
> +	pm_runtime_enable(dev);
> +	if (!pm_runtime_enabled(dev)) {
> +		ret = sun50i_a100_codec_runtime_resume(dev);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = devm_add_action_or_reset(dev, sun50i_a100_codec_pm_disable, dev);
> +	if (ret)
> +		return ret;
> +
> +	codec->playback_dma_data.addr = res->start + SUN50I_A100_CODEC_DAC_TXDATA;
> +	codec->playback_dma_data.maxburst = SUN50I_A100_CODEC_DMA_MAX_BURST;
> +	codec->capture_dma_data.addr = res->start + SUN50I_A100_CODEC_ADC_RXDATA;
> +	codec->capture_dma_data.maxburst = SUN50I_A100_CODEC_DMA_MAX_BURST;
> +
> +	ret = devm_snd_soc_register_component(dev, &sun50i_a100_codec_component,
> +					      sun50i_a100_codec_dais,
> +					      ARRAY_SIZE(sun50i_a100_codec_dais));
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to register component\n");
> +
> +	ret = devm_snd_dmaengine_pcm_register(dev, NULL, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to register PCM\n");
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id sun50i_a100_codec_of_match[] = {
> +	{ .compatible = "allwinner,sun50i-a100-codec" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, sun50i_a100_codec_of_match);
> +
> +static DEFINE_RUNTIME_DEV_PM_OPS(sun50i_a100_codec_pm_ops,
> +				 sun50i_a100_codec_runtime_suspend,
> +				 sun50i_a100_codec_runtime_resume, NULL);
> +
> +static struct platform_driver sun50i_a100_codec_driver = {
> +	.driver = {
> +		.name		= "sun50i-a100-codec",
> +		.of_match_table	= sun50i_a100_codec_of_match,
> +		.pm		= pm_ptr(&sun50i_a100_codec_pm_ops),
> +	},
> +	.probe = sun50i_a100_codec_probe,
> +};
> +module_platform_driver(sun50i_a100_codec_driver);
> +
> +MODULE_DESCRIPTION("Allwinner A100 audio codec driver");
> +MODULE_AUTHOR("Alexander Sverdlin <alexander.sverdlin@gmail.com>");
> +MODULE_LICENSE("GPL");


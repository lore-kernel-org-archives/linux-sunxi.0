Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713270;
	b=NR1aZ4xM3hJBebh574aTi+gjnPwbbXPPp+qoY4cvGnUOjRoA1SgMzqwc1N3W47Z/FGKY
	 vabPz8D0cZvguK7wNrCvvh7dbpGS9/bBlphAEqtQfkD45BdK2cJR24N1/13dcC0LKQDB2
	 If6Z0nvi95SDrZ3uiNxw0TZozVI1LGj3eWzufiQhmtizqxumV7zZi1yh1nMnFmRXLCrfM
	 b5Z5+iAUhF/vIszvEz4ovyPlmprdznUAjiQh2G5squMuFsnsMdv6tgtRjZIFqiIIsfVRw
	 VQoX2ZkxOMl81UPAI70lhJVLffzKPwVjQFn7sSuQq++iepl/6TOQKWGs7bAaGfafWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=41+g7S6JEKAxHO65/f1atGivicG7ibFsftqgTS7kL9k=;
	b=r28eS6x+ydaEecsmHVL1KRy8UYZNaA7TRWhXlh1TncnJkVMPu+1L/kWB+g5N9l+YmC4G
	 BZGa8ziKQWBWWswQF00V09YbmyjqxlVqTYAbceLef37/1zXt3SoIRV3aT7L4VBEftOTbH
	 aS+GQcLpvOX/5xNrgT5NqRQkSMKK+gMUx+HZeQTXwEqYrWx6i85SovDSx8505k4ds8FXT
	 LIUqRzKmcnfEt8ksgcOUaZXCYDFWKkArcDfMf8qomtzL2GSnFAz3CRlM1TzKPWV36cXwW
	 uCtOxvg16xV6AIGbr/AyTQKDpq/TAIGIp4/J2Zh8ceJPvA3RTqMlkW6vs9SoSPByaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GK1Vbcp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE6D606A32F;
	Sat, 19 Dec 2026 20:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GK1Vbcp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB1851F000DA;
	Sat, 19 Dec 2026 20:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713269;
	bh=41+g7S6JEKAxHO65/f1atGivicG7ibFsftqgTS7kL9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GK1Vbcp6R0ZJf/wXYIN3hvxDDMdG4t0Ek6kP0CxocUKMeMAfJTAM6Oh/Ebm/rEmy1
	 7OwPOifX6x4yymnRNRyKldphd9I1N1U7WkctVyPgGvjfRhO10m6W2W5JdEtYa13utx
	 Q0MmAiSUcKcQYzZOkQvM5pkhhPj6MVyTdd6P5Oodsln5U4rQITOOJ/pDHZ1mf8qTYI
	 MW/ybctdTpeF6H7uNwGOcWygYC9HrHhB4a8oujuK6Q/7nocz1e4BscWSGudLbWUm+H
	 c2kYRg/byRnIfBtN13+H0EezJk1Tn40L5W4BgKmP/aBDJ2IP3Jt0Vb+kNh/R9YOmeB
	 duPfGa6jD9TGQ==
Message-ID: <sashiko-outbox-279824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Sverdlin" <alexander.sverdlin@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261219203215.343285-4-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 20:47:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: sunxi: component registered before DMAEngine PCM in
  probe()
- [Medium] ASoC: sunxi: missing reset assertion in
  sun50i_a100_codec_probe()
- [Medium] ASoC: sunxi: system suspend leaves clk_dac and clk_adc
  enabled
- [Medium] ASoC: sunxi: missing precious/readable/writeable_reg in
  regmap config
--

commit 8c2297fe0bd0dfc974421f418de99a9837ec442b
Author: Alexander Sverdlin <alex@sverdlin.org>

ASoC: sunxi: Add Allwinner A100 audio codec driver

This commit adds an ASoC driver for the audio codec embedded in the
Allwinner A100 and A133 SoCs, exposing the playback and capture FIFOs
along with the analog DAC, ADC, headphone, line-out, and microphone paths.

> diff --git a/sound/soc/sunxi/sun50i-a100-codec.c b/sound/soc/sunxi/sun50i=
-a100-codec.c
> new file mode 100644
> index 0000000000000..f9c8220caccfe
> --- /dev/null
> +++ b/sound/soc/sunxi/sun50i-a100-codec.c

[ ... ]

> +static const struct regmap_config sun50i_a100_codec_regmap_config =3D {
> +	.reg_bits		=3D 32,
> +	.reg_stride		=3D 4,
> +	.val_bits		=3D 32,
> +	.max_register		=3D SUN50I_A100_CODEC_HMIC_STS,
> +	.volatile_reg		=3D sun50i_a100_codec_volatile_reg,
> +	.reg_defaults		=3D sun50i_a100_codec_reg_defaults,
> +	.num_reg_defaults	=3D ARRAY_SIZE(sun50i_a100_codec_reg_defaults),
> +	.cache_type		=3D REGCACHE_MAPLE,
> +};

[Severity: Medium]
Should sun50i_a100_codec_regmap_config define precious_reg, readable_reg,
and writeable_reg?

Without them, reading /sys/kernel/debug/regmap/<dev>/registers while the
codec is active reads SUN50I_A100_CODEC_ADC_RXDATA, popping samples from
the capture FIFO and desynchronizing DMA, as well as reading write-only
SUN50I_A100_CODEC_DAC_TXDATA.

It also reads all unmodeled and reserved offsets up to
SUN50I_A100_CODEC_HMIC_STS into the maple cache, causing every later
regcache_sync() on runtime resume to write them back to hardware.

[ ... ]

> +static int sun50i_a100_codec_runtime_suspend(struct device *dev)
> +{
> +	struct sun50i_a100_codec *codec =3D dev_get_drvdata(dev);
> +
> +	regcache_cache_only(codec->regmap, true);
> +	reset_control_assert(codec->rst);
> +	clk_disable_unprepare(codec->clk_bus);
> +	regulator_disable(codec->avcc);
> +
> +	return 0;
> +}

[Severity: Medium]
Does system suspend leave clk_dac or clk_adc enabled when a PCM stream is
open?

sun50i_a100_codec_startup() enables clk_dac or clk_adc until
sun50i_a100_codec_shutdown(), which snd_soc_suspend() does not call on
open streams.

Because DEFINE_RUNTIME_DEV_PM_OPS() uses this callback for system sleep,
clk_dac, clk_adc, and their parent audio PLL stay enabled while
codec->rst is asserted and codec->avcc is off, wasting sleep power and
clocking a powered-down peripheral.

[ ... ]

> +	codec->rst =3D devm_reset_control_get_exclusive(dev, NULL);
> +	if (IS_ERR(codec->rst))
> +		return dev_err_probe(dev, PTR_ERR(codec->rst),
> +				     "failed to get reset control\n");
> +
> +	codec->avcc =3D devm_regulator_get(dev, "avcc");
> +	if (IS_ERR(codec->avcc))
> +		return dev_err_probe(dev, PTR_ERR(codec->avcc),
> +				     "failed to get avcc supply\n");
> +
> +	/* The hardware is off until the first runtime resume syncs the cache */
> +	regcache_cache_only(codec->regmap, true);
> +	sun50i_a100_codec_init(codec);

[Severity: Medium]
Will sun50i_a100_codec_probe() leave the hardware out of sync with the
regmap cache if codec->rst is not asserted here?

If a bootloader or kexec kernel leaves the codec out of reset with
non-default register contents, the first
sun50i_a100_codec_runtime_resume() will not reset the block via
reset_control_deassert().

Because regcache_mark_dirty() tells regcache_sync() to skip registers
matching sun50i_a100_codec_reg_defaults[], those registers stay out of
sync with the cache until a later suspend/resume cycle.  Asserting
codec->rst before enabling runtime PM avoids this.

[ ... ]

> +	ret =3D devm_snd_soc_register_component(dev, &sun50i_a100_codec_compone=
nt,
> +					      sun50i_a100_codec_dais,
> +					      ARRAY_SIZE(sun50i_a100_codec_dais));
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to register component\n");
> +
> +	ret =3D devm_snd_dmaengine_pcm_register(dev, NULL, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to register PCM\n");

[Severity: High]
Can calling devm_snd_soc_register_component() before
devm_snd_dmaengine_pcm_register() bind the sound card without DMAEngine
PCM support?

When simple-audio-card probes first and defers onto unbound_list_head,
devm_snd_soc_register_component() registers both DAIs and synchronously
calls snd_soc_card_rebind() before returning.

snd_soc_add_pcm_runtime() then attaches only currently registered
platform components without deferring for the missing dmaengine PCM
component, leaving the card permanently bound without PCM DMA callbacks
and breaking playback and capture.

Calling devm_snd_dmaengine_pcm_register() first avoids this because the
dmaengine component has no DAIs and will not trigger premature card
binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219203215.3432=
85-1-alexander.sverdlin@gmail.com?part=3D3

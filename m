Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714174;
	b=lrRnkayjLSzjU4OOLtwEWUvapyFB9AjinCfiG6ZSzvtdI9xudyJmKL3cmH9RlZYpzdR8
	 RfE/k0ON+YNwKYtC4rPt9LMLFYILL926cb3Aae/t0xrzgzRs7eJOYeR655I8OCiQOMyFK
	 Gjqri38qUTyzWbowwa67yYi95ijIb9tEY/ilgyFekeTmgUIivbpdHFvAtkewEVu8ezJFv
	 mZYTn5LsFr6HagaPjPenyfEUoFSe1hT3H71a7j5FQCo3hhpzzPDfZY7qL2KL5vaBPmlQA
	 YHvu1mL6U8x43ERg89VSMOgy7vhpXm+x8qjy2bQAfFY9O9aVtsLxInpLeYeatIXw+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=49JOjQLa/9L1Ph9UgXhSvGIUkyAdzTVejKPS7chCnik=;
	b=dPur6WqvUy+W/l+ssnY9pjUP35nYiORCikG34SJgSOCXqhDrRYfueJo8pY5NDvimn6uV
	 3VoG24o7jzDqo9A6vPMk2ASFjn5qZF8kZ1qHCvKEOvE361kp6il4Pm56HnALfgeHacwcO
	 F6wed3CpO7WK7PY6zJ7wcr4ys82dHC5eh/zLTvbHj+msN4vJP/6IPWLbLrrqE+kK0V7J7
	 yJkBHClErf9hZbunyOJ1qAY0gcv7DEHJ6ihsfSzGPE3SbOHCCEc//DrS+ckMdCWoN0OOm
	 FEGR0GJlo2VDdvjf9MCRYvjggqkdOf98RMWrEtew72u2KvkDQkX/pageQ8Y32Ijjiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo+bQlDl;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C467606A32F
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 21:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C467606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo+bQlDl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1084492f8f.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 13:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714173; x=1798318973; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=49JOjQLa/9L1Ph9UgXhSvGIUkyAdzTVejKPS7chCnik=;
        b=uo+bQlDlDLSFjTYjs24u4IbdT2GUz1X0ajubdccys6cFMsmDPT35d/sTvPG8/03VbD
         CWiJ5KDcFOv9Ida7eTwbO4Lma/QLeakd1sWW6cDQMI7UEOfNm/qykmMEwFd6aNrKVqL7
         +Q+ql6vgEfoLRHiqnpr9J/OgQ+kEFlBciGEOozI861VEWUmo1wk5bI7l5R2/V5PVPIjO
         wTah8OiwIktz3Hz8P70TTns+6sfLGlV+208qJkBIH1CIOgr2vGgbtBggpgrpXMxfv3Vi
         b3Syvr4iWzxvkvZ+3MmW4tTYpCnBOa0h+7MGIu/8N8/yvlRM8l0shZmkHmeyVtIsftn0
         5gvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714173; x=1798318973;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49JOjQLa/9L1Ph9UgXhSvGIUkyAdzTVejKPS7chCnik=;
        b=FpScGjva4SHp49mjSVpT5gcGekihlTohpb7BVu0hZsEJJ57srMYnqvJNbmu19BUMWl
         QYfbbzL2YhTsuMzAAOPV3CNPVhp5Y4kPQxqIcHxoZ3lb8w9fnTqqlG0dey+yVXL8Hyai
         eH7vsVLtT4+cb15p+JTKtM612zsrfAfLW72tejiTnGQDS99VM9uwobaEfFnSvNX5qx4F
         hU9fSq7CpTSXSZBbvWn5bjVxI00SbzK/tT9cLEPm3pXUF+No/6RfoX0NP4pazwuovbAn
         nktaW1AqVWzV2ml1A9eAPAO9yBJ61GR0b2WqTL7CqN/Pp5y+TkevrM7i8h3mwqV+ya+B
         I87Q==
X-Forwarded-Encrypted: i=1; AL+hErHDJUigq6F2MLue89wQlrDqjE8GIk357uAXib5ppLi5fXOJiFnoVTnY+tqQ6c5jlas5BtkkgnqOUbH3Tg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHJxJJdcT5O7yv2ozR38FrD99UtzuVOLCSK6ziLuZK43gf9oMb6
	e3+vEOAeZhlvZ03AkUSTljSX5hExAx5JBtG3jgR2F7Qf+3xSfcmla8zp
X-Gm-Gg: AZFdTZfcmpdlUAkwGzGTHPbgSUlHAIfqzYwe24SU1gl4n2cwoSqvWdJ/dQMduRY62Ur
	7qyl0Vx14qKywi3PmcNEsk7NG6Xk6GLhyGuhAsfv3YY5jKtFO+sHOIKr0rH4W+o4gg44jtJ4XZp
	gMYCE2JbG4lhwQvy4L6HPoEc5xS+w8uAK6hrZ3QRySjtVHfIEHh4DH+YcZfkXyVAlDbKtxzU9me
	V5wxzKJt2RNVXyzFYQ9muylydTYWgJDEGyrRwl5w0FVwoe44Ez5DbCykSEAPQyTLhye7hcYhElv
	2/nlzHtmOZbqs+fkmlJDQSbYjoqtKgUXAiZvb8n974xSl06/OsvDhTjKZcwKRvaHJ//WOJintl0
	Tirf7sLX+nLbxQNnif7ToaRd6l/a0UnVPgO/gSETPUFabwAEA7b5O/qeQXdpzEdqne+0kPLEMf9
	Le7P83lgBwqFvamaiwHBjtQM9e2Wzy2pQHbZ8eJ4o1xvRUdVotlAXCfxkSaJW8JWTMPXCEGklFJ
	leNnlwSq2G/R5eiW8Pq9Tu8NyskFXWVKAYl/F+F7slUB5tsyFJWf8I1GQCDhsWpzC0XouYSNyPV
	c12yEzNKUyCRUrC6LAThYfNQ09yPBkd5ZryAZaR67IC6PytMfRD5CKfCt2xGUrBKJHx9tkrzCUe
	b4kPFAG81R5vx5+uLj5xzF7GyDBxdEQ==
X-Received: by 2002:a05:6000:4a11:b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4eee36c7f22mr4698334f8f.21.1797714172757;
        Sat, 19 Dec 2026 13:02:52 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm6137736f8f.42.2026.12.19.13.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:02:51 -0800 (PST)
Message-ID: <3f70383a8adda01e0a6b6b3ed30072a4fdac3a98.camel@gmail.com>
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-sunxi@lists.linux.dev
Date: Sat, 19 Dec 2026 22:02:50 +0100
In-Reply-To: <sashiko-outbox-279824@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279824@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:47 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ASoC: sunxi: component registered before DMAEngine PCM in
> =C2=A0 probe()
> - [Medium] ASoC: sunxi: missing reset assertion in
> =C2=A0 sun50i_a100_codec_probe()
> - [Medium] ASoC: sunxi: system suspend leaves clk_dac and clk_adc
> =C2=A0 enabled
> - [Medium] ASoC: sunxi: missing precious/readable/writeable_reg in
> =C2=A0 regmap config

All of the findings make sense, I'll address them in v2.
pw-bot: cr

> --
>=20
> commit 8c2297fe0bd0dfc974421f418de99a9837ec442b
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> ASoC: sunxi: Add Allwinner A100 audio codec driver
>=20
> This commit adds an ASoC driver for the audio codec embedded in the
> Allwinner A100 and A133 SoCs, exposing the playback and capture FIFOs
> along with the analog DAC, ADC, headphone, line-out, and microphone paths=
.
>=20
> > diff --git a/sound/soc/sunxi/sun50i-a100-codec.c b/sound/soc/sunxi/sun5=
0i-a100-codec.c
> > new file mode 100644
> > index 0000000000000..f9c8220caccfe
> > --- /dev/null
> > +++ b/sound/soc/sunxi/sun50i-a100-codec.c
>=20
> [ ... ]
>=20
> > +static const struct regmap_config sun50i_a100_codec_regmap_config =3D =
{
> > +=09.reg_bits=09=09=3D 32,
> > +=09.reg_stride=09=09=3D 4,
> > +=09.val_bits=09=09=3D 32,
> > +=09.max_register=09=09=3D SUN50I_A100_CODEC_HMIC_STS,
> > +=09.volatile_reg=09=09=3D sun50i_a100_codec_volatile_reg,
> > +=09.reg_defaults=09=09=3D sun50i_a100_codec_reg_defaults,
> > +=09.num_reg_defaults=09=3D ARRAY_SIZE(sun50i_a100_codec_reg_defaults),
> > +=09.cache_type=09=09=3D REGCACHE_MAPLE,
> > +};
>=20
> [Severity: Medium]
> Should sun50i_a100_codec_regmap_config define precious_reg, readable_reg,
> and writeable_reg?
>=20
> Without them, reading /sys/kernel/debug/regmap/<dev>/registers while the
> codec is active reads SUN50I_A100_CODEC_ADC_RXDATA, popping samples from
> the capture FIFO and desynchronizing DMA, as well as reading write-only
> SUN50I_A100_CODEC_DAC_TXDATA.
>=20
> It also reads all unmodeled and reserved offsets up to
> SUN50I_A100_CODEC_HMIC_STS into the maple cache, causing every later
> regcache_sync() on runtime resume to write them back to hardware.
>=20
> [ ... ]
>=20
> > +static int sun50i_a100_codec_runtime_suspend(struct device *dev)
> > +{
> > +=09struct sun50i_a100_codec *codec =3D dev_get_drvdata(dev);
> > +
> > +=09regcache_cache_only(codec->regmap, true);
> > +=09reset_control_assert(codec->rst);
> > +=09clk_disable_unprepare(codec->clk_bus);
> > +=09regulator_disable(codec->avcc);
> > +
> > +=09return 0;
> > +}
>=20
> [Severity: Medium]
> Does system suspend leave clk_dac or clk_adc enabled when a PCM stream is
> open?
>=20
> sun50i_a100_codec_startup() enables clk_dac or clk_adc until
> sun50i_a100_codec_shutdown(), which snd_soc_suspend() does not call on
> open streams.
>=20
> Because DEFINE_RUNTIME_DEV_PM_OPS() uses this callback for system sleep,
> clk_dac, clk_adc, and their parent audio PLL stay enabled while
> codec->rst is asserted and codec->avcc is off, wasting sleep power and
> clocking a powered-down peripheral.
>=20
> [ ... ]
>=20
> > +=09codec->rst =3D devm_reset_control_get_exclusive(dev, NULL);
> > +=09if (IS_ERR(codec->rst))
> > +=09=09return dev_err_probe(dev, PTR_ERR(codec->rst),
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 "failed to get reset control\n");
> > +
> > +=09codec->avcc =3D devm_regulator_get(dev, "avcc");
> > +=09if (IS_ERR(codec->avcc))
> > +=09=09return dev_err_probe(dev, PTR_ERR(codec->avcc),
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 "failed to get avcc supply\n");
> > +
> > +=09/* The hardware is off until the first runtime resume syncs the cac=
he */
> > +=09regcache_cache_only(codec->regmap, true);
> > +=09sun50i_a100_codec_init(codec);
>=20
> [Severity: Medium]
> Will sun50i_a100_codec_probe() leave the hardware out of sync with the
> regmap cache if codec->rst is not asserted here?
>=20
> If a bootloader or kexec kernel leaves the codec out of reset with
> non-default register contents, the first
> sun50i_a100_codec_runtime_resume() will not reset the block via
> reset_control_deassert().
>=20
> Because regcache_mark_dirty() tells regcache_sync() to skip registers
> matching sun50i_a100_codec_reg_defaults[], those registers stay out of
> sync with the cache until a later suspend/resume cycle.=C2=A0 Asserting
> codec->rst before enabling runtime PM avoids this.
>=20
> [ ... ]
>=20
> > +=09ret =3D devm_snd_soc_register_component(dev, &sun50i_a100_codec_com=
ponent,
> > +=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sun50i_a100_codec_dais,
> > +=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARRAY_SIZE(sun50i_a100_c=
odec_dais));
> > +=09if (ret)
> > +=09=09return dev_err_probe(dev, ret, "failed to register component\n")=
;
> > +
> > +=09ret =3D devm_snd_dmaengine_pcm_register(dev, NULL, 0);
> > +=09if (ret)
> > +=09=09return dev_err_probe(dev, ret, "failed to register PCM\n");
>=20
> [Severity: High]
> Can calling devm_snd_soc_register_component() before
> devm_snd_dmaengine_pcm_register() bind the sound card without DMAEngine
> PCM support?
>=20
> When simple-audio-card probes first and defers onto unbound_list_head,
> devm_snd_soc_register_component() registers both DAIs and synchronously
> calls snd_soc_card_rebind() before returning.
>=20
> snd_soc_add_pcm_runtime() then attaches only currently registered
> platform components without deferring for the missing dmaengine PCM
> component, leaving the card permanently bound without PCM DMA callbacks
> and breaking playback and capture.
>=20
> Calling devm_snd_dmaengine_pcm_register() first avoids this because the
> dmaengine component has no DAIs and will not trigger premature card
> binding.

--=20
Alexander Sverdlin.

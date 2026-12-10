Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796890764;
	b=iNurSsadjuTafv6u8iqu86M7WWQcX44G3w4mXjeTxWdRv8EEHshm/TmsTEbtCSaGKsDn
	 pjTmUjhpZgLmQW8Msfrp/oZk0K9o5+gG9hsdLUTmiPimhkcUivfVpkMuhV5Y3OwGYbyR0
	 5RP2j3SRwip5XDmV5uLtV2XA20Rus3RkEoKA0u0kn2CG7h+98QTKxM03w6IfcyGMccU/G
	 rsniayLlFRSifm1J9c4nmFX3AFwnYuhza1EXYjQdpn+VZyBj8UqjQAgP7hotTDfL3uV+P
	 Hnz4w0lJPNcdFnxwYfaKi1gfZLRDSzRul14OK7pgvx7TzSV65yZt4QiC3rcuJ8lynSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
	b=CppYstQL5sY9fdimpzprwdUiO5L9sQw2XOgHyeIZNR20OicfahJs0fJcB/aFqWh8sKxX
	 MfBiyoJ/D8HxUAIDQVeQGzEW6+ce4uGROBaQ/tBxAqrrEJK+EiDPjO0hjR6gFR8rGBTiR
	 8hvcP2A27lvlSwH8lzcv14+V/srNodk2Ah3iecMqOIsO0OgJMXK6+DnuAgM9BE2+vfHz/
	 3RervH0iLFEd8D0mJJL/ejuENchiy8SJ+fchxTeOLNbMPKpi0ejXlLKzgGFWMKvBPJtDB
	 Af8AwHM50aWW4xOj7LE3ZX/42V1QWAvGCjjxRnpYzOGcaXlbexmHPk7xpgW4i4AuOJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cm07XH2l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508A9606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 08:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cm07XH2l
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso208257e0c.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 00:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796890763; cv=none;
        d=google.com; s=arc-20260327;
        b=Cz8XLOa+qcTYwlD2PHkM1yR4gJUwafdCnOsC8uzTCG3IXeKBSEdvCGM8uDDnEmxWiG
         LZu1r9YmuyGh/GR/4gTeuC2/tFyW9rrpIKXj/Q9Lsf8MnCIER3uBZqkNy3VgUn6l80ox
         hCQB7oyU9SnGz6PkhMemv0Ya2fLFj0mFB+TdQGwFfhDclfgoF/zGfNX47xhHaCTzn1hO
         hnPcPQS4GssgTd0odgbkO5DV0RLh7SsZaKpdViBbq/yMKEQvwRl06lZJ7it/ByTFiXtX
         FjX68vG92mdxKUWlv9MdqGwKjB8b7slQouFDlhVI0RTUhJSN3hV+zQnjm17Fw/Nge01W
         ZvuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
        fh=20lqFASfGZM0NcSMcetZyAxz7ZWnAjKO3mAClXa9x1w=;
        b=BHAjZafcjBJNoQd7ssB0XihYdoOUeuuRkChShPABlE8WmanpGaPdsOMa4GxEiFMZm+
         mGtmd47EoDBETibw/AJbQuU/MfjSuSP9n89M1cXMIhMywy3AI6QwjidWPg50Ql623jl5
         W8jcwBb643TLjUqI2nfqo8lysizeZ5Af6L+GY+iTXIGdMiUhiqd0BVqvv1jDKaWZv3zh
         eac6i2iKKZ5ODDQiq8a4OUv2fOq7BGy2pRIhs/3YRC7wIvpBQglNKUacpf/JgsSC5t93
         FdhZmnOi84bnjprsWjIbGgfUmRhq42jl/R/sluUV5w7Ma1fE7sr91v87fuajk3PfwSkK
         96TQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890763; x=1797495563; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
        b=cm07XH2lM/zePEeECn4rBECLozecHEOYq0jTm1sv+3kWxc0Ic4K2JGA+hWu7goAvcM
         8yLNaZjofOEduQvAmLCRRriywp0C2PzqhtaoQOpsPF5o5/tnN+5heR8HRigRXWPs42rG
         owhQNIeb0VP5KlqW3xEBkcXkYaXclv82iPgbMqbdCrYs2XgAeE/nURCRa3xAwyVfLlK5
         kMAjPYo3BUYotNNvkIiDjq74V36DAhP00fhRe1JHclRohLinLqAvrhkfFn20cFTvrJUh
         U8BwP4zDgBHOOhi/1oPQPDBwxjcTh3SnnmcnFWQbIBkSMcVTURErEmAAOKpkNGi0ARBU
         4xiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890763; x=1797495563;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4xspLyLUxlUFuZl6+nniDGKWBJH/trqqs2G6yed4sI=;
        b=nZiJCfOgi0ZeD5JKRzJrDGWsxWggiNda7CFknbMOiC1qAk8YrljOleHU2BI6+P2ZC/
         +KgSLLthe7Ui0yPxyIR1qnN8mjCkToMdMMUyeNayATuWJS+qJdRENGBJfac/0yKS3TAq
         0m5Nr0GbNW4t9aMI/OwdANGXhAqKZ3fY0ShsAh9UEPCHzNACvAnsSxdLtDaB6WqP4QyV
         ECzmEutBNQVgdCYsBPZwcMGTiPxYEmcT/gt2mQWNjL7ZFdA/50KBR+5H2fGyKesZ8TkQ
         E1WeCY/zffJQIeTIsK40MU3wSXyGO+G+447YA3JXDIKYWEU8GD1UwbgJCNi4kThBYR37
         FKZQ==
X-Forwarded-Encrypted: i=1; AL+hErFOU1L7M5eThg/V1BZfmgqSw2SlczT7MdW057BVzZQDdnRzka6EkM5ZvyeyPO6sMLO3AdwmUVl4mKu9ew==@lists.linux.dev
X-Gm-Message-State: AB4q+uG63mw0v1VsDp5XNyQYGesnMSq+leFlz0UaRw3ZzZ5opaWWaWxc
	EFuCZMC5XzsDs0lddNecUUIJxZpNH9HKVh/YCtzLHxzcYxLKuAODzAdNzVpc8TaxHNU8p33U8r2
	J0f2hrrP4XW+0d8rUxkG+Fn/FqFJIaDk=
X-Gm-Gg: AZFdTZeH5yIumWoKJJKxyAB/iVaAajOBpHsvGKEz9rGz6O6Jn9MOekFIpJl83MJOPw5
	ATUveWoWX1qKaktOp1v6H4kqxIRyAw7+kFeWFTOU4BxJwX/vIeOkjO5MZ+b2lRL8lcb0nyL+nM9
	S8N2rhFmdnR+GlIpfyvCro9Zm6ZM9n8asEnHcp0qHV9fjfzIhqI3qzUrqsvP5I+1kBkvpIS+3Ag
	M3esRHzF19783BvZ9rKE5b0N64Kh2TWDO/TgwF5hRUsRYnTrEld6rhLUQdzcMB0AHQQ19EmjWjH
	nEpKnw0423MYZ9JkFRUl7jyNb9HEo+xgvcKHqco/G8ovP35CoOeh4sJ1QuD1aUcz69qFltimxXX
	3cNkGLQAtcPmlDDrzHUau9mUZMVW2/T58h49+1Su0URJIJMeoNPJddHPTQmoh/oZ7Z35K6Qwawi
	7xZPqAvDlfVwh8OQlp8UNkDZ7o+JY3Ahtr+Rq3SGMMDKESxSna2nabEuj9b2m50BZ9Y4E4lZcjV
	WfE1hL2idIXQZGzUHloAfl736x2ag+Egxz3aaevfSLyzBAMAJTc
X-Received: by 2002:a05:6122:1d0b:b0:5f0:4596:8a3f with SMTP id
 71dfb90a1353d-5f0532cef06mr2991820e0c.5.1796890763235; Thu, 10 Dec 2026
 00:19:23 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
 <179686165523.3148.5258650109280079462@kernel.org>
In-Reply-To: <179686165523.3148.5258650109280079462@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 01:19:11 -0700
X-Gm-Features: Aa3M54rqWddk1w82k0t3HzBjn1sIWf97Yq8Db52wP-CgeeLvr31O8gAc1Y-1eCk
Message-ID: <CADvTj4oREHzE6rpTE_h9xU-ONCzY6nq+WLON-tvB+Na-B=-sJA@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, vaksick@gmail.com, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:14=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch is titled and tagged (Fixes: 6cc2fbceb49b) as a fix
>   for TX trim wraparound.
> - [Low] acx00_ephy_tx_trim() replaces every negative factory trim with
>   ACX00_EPHY_TX_TRIM_MAX (+7, maximum TX amplitude).
>
> --
>
> net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300
>
> This patch moves the AC200/AC300 EPHY TX trim calculation into a shared
> acx00_ephy_tx_trim() helper, which decodes the fuse as a four-bit two's
> complement value. Any result outside 0..+7 falls back to +7 with a warnin=
g.
> The patch also drops the +3 offset on AC300 and keeps it on AC200.
>
> > diff --git a/drivers/net/phy/xpowers/ac300.c b/drivers/net/phy/xpowers/=
ac300.c
> > index 37e40c16cece6..68534e6f4d194 100644
> > --- a/drivers/net/phy/xpowers/ac300.c
> > +++ b/drivers/net/phy/xpowers/ac300.c
>
> [ ... ]
>
> > @@ -370,11 +369,9 @@ ac300_ephy_ctl_create(struct phy_device *phydev,
> >       }
> >       priv->sys_control |=3D AC300_SYS_CONTROL_ENABLE_BITS;
> >
> > -     /* The vendor driver supplies no transfer function beyond this of=
fset. */
> > -     bgs_effuse_code =3D (calibration + AC300_EPHY_BGS_EFFUSE_OFFSET) =
&
> > -                        FIELD_MAX(AC300_EPHY_BGS_EFFUSE_MASK);
> > -     priv->ephy_config =3D
> > -             FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK, bgs_effuse_code);
> > +     bgs_effuse_code =3D acx00_ephy_tx_trim(phydev, fuse, 0);
>
> [Severity: Medium]
> Could this lower TX amplitude on AC300 parts that never wrapped?

Yes, compared with the old driver. On our H616 AC300, programming +3
and +6 gave 100BASE-TX idle-level spans of 106.3 mV and 115.2 mV,
respectively. Even when it doesn't wrap, adding three steps is a
measurable increase in TX amplitude.

> AC300 parts fused 0..4 used to be programmed 3..7, which matches the vend=
or
> driver. With an offset of 0 they are now programmed 0..4, three trim step=
s
> lower.
>
> The commit message says 865 of the 1,694 AC300 readings were 5..7. That
> leaves 829 readings in 0..4, roughly half the parts.
>
> acx00_ephy_tx_trim() already clamps to +7. Wouldn't keeping the +3 offset
> with that clamp be enough to fix the reported failure? Fuse 6 would progr=
am
> +7 instead of wrapping to -7, and codes 0..4 would keep their current
> settings.

It would prevent the wrap, but it would also program the strongest
setting for all four factory codes from 4 through 7. We compared the
three choices on the same AC300, fused at 6, changing only the TX trim:

  Programmed trim          100BASE-TX outer idle-level span
  +6  (factory)                       116.1 mV
  +7  (offset, clamped)               121.3 mV
  -7  (offset, wrapped to 0x9)         70.7 mV

These are single-ended readings at the scope input, not absolute cable
voltages. Viktor independently measured four H618 AC300 boards fused
at 5 or 6. At their factory settings he measured 1.00 to 1.04 V on one
cable wire; forcing +7 raised the level on every board [0].

> The only AC300 evidence in the commit message is one board at factory cod=
e
> 6, compared against a different AC200 board. There is no measurement or
> link test on an AC300 fused 0..4.

Viktor has since tested v2 on an AC300 fused at 3. With the driver
programming +3, it passed 3,000 1400-byte pings at 100 Mbit/s with no
loss, link flaps or RX errors. On a second board fused at 5, restoring
the old setting (-8) caused 10 link flaps in 20 seconds; restoring the
factory setting (+5) gave no flaps in the next 20 seconds [1].

> The commit message also doesn't say whether the measured AC300 board had
> ACX00_EPHY_CONFIG_CALIBRATION_LOW set. That bit changes the TX level in
> __acx00_ephy_config_init():
>
>         if (priv->is_ac300 && priv->use_low_calibration_tuning) {
>                 afe_eq_rx_detect =3D
>                         ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE;
>                 tx_level_value =3D ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE;
>         }
>
> So one board may not cover both calibration populations.

Our board's SID word was 0x0506, with CALIBRATION_LOW clear. We also
swept all 16 trim settings with the low-calibration tuning forced on
the same board. The amplitude still rose from -8 through +7. That
checks the effect of the tuning, but it isn't a measurement on a
second board factory-fused for that preset.

> This is tagged as a Fixes: for the wraparound. Would it make sense to mov=
e
> the AC300 offset removal into a separate calibration change?

I would keep it in the fix. Our measurements support programming the
AC300 factory trim as-is. Keeping the offset and clamping would avoid
the weakest outputs, but we have no measurement showing that the AC300
needs the extra gain. This conclusion is specific to AC300; v2 keeps
the offset on AC200 [2].

[0] https://lore.kernel.org/r/CAFhCxo26-PhhA8aGoU7hPq=3DN_yL6DYm-yzCf5x3ArE=
CosAv7Aw@mail.gmail.com/
[1] https://lore.kernel.org/r/CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGF=
Wm+xaA@mail.gmail.com/
[2] https://lore.kernel.org/r/20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2=
c799a52f2b@gmail.com/

>
> > +     priv->ephy_config =3D FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK,
> > +                                    bgs_effuse_code);
> >       /* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */
>
> [ ... ]
>
> > diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/=
acx00.c
> > index cee6c7ff0278e..5fbf384710134 100644
> > --- a/drivers/net/phy/xpowers/acx00.c
> > +++ b/drivers/net/phy/xpowers/acx00.c
>
> [ ... ]
>
> > @@ -93,6 +95,24 @@ struct acx00_ephy_priv {
> >       bool xmii_rx_clock_inverted;
> >  };
> >
> > +s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8=
 offset)
> > +{
> > +     s8 factory =3D FIELD_GET_SIGNED(ACX00_EPHY_CONFIG_CALIBRATION_MAS=
K, fuse);
> > +
> > +     /*
> > +      * The four-bit two's complement trim wraps from maximum TX ampli=
tude
> > +      * at +7 to minimum at -8. The offset can also hide a negative fu=
se
> > +      * value, so check the factory trim as well as the sum.
> > +      */
> > +     if (factory >=3D 0 && factory + offset <=3D ACX00_EPHY_TX_TRIM_MA=
X)
> > +             return factory + offset;
> > +
> > +     phydev_warn(phydev, "TX trim fuse %#lx (%d), adjusted %d; using +=
%d\n",
> > +                 fuse & ACX00_EPHY_CONFIG_CALIBRATION_MASK, factory,
> > +                 factory + offset, ACX00_EPHY_TX_TRIM_MAX);
> > +     return ACX00_EPHY_TX_TRIM_MAX;
>
> [Severity: Low]
> Is +7 the right fallback for a negative factory trim?
>
> With a non-negative offset, a factory value in -8..-1 can't wrap. On AC30=
0
> (offset 0) the sum is the factory value itself. On AC200 (offset 3) it
> lands in -5..+2. The only case that actually wraps is factory + offset > =
7.
>
> The commit message says an AC200 fuse of 0xd "encodes -3". Under the same
> two's complement model, -3 on AC300 and 0 on AC200 are both in-range
> settings.
>
> Here they are replaced by +7, the maximum amplitude. That is 10 steps abo=
ve
> the fused value for AC300 at -3, and up to 15 steps for -8.
>
> The comment says the offset "can also hide a negative fuse value". That
> doesn't apply on AC300, where the offset is 0.
>
> Would a saturating min(factory + offset, ACX00_EPHY_TX_TRIM_MAX) handle t=
he
> wraparound case without overriding negative fused trims?
>
> > +}
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb%40gmail.com

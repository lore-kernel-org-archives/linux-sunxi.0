Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212872;
	b=z3Ck8aoFuP+NFNrcPKDJLHXasEZL7qwMamX5A8UhbuJCUp3/3l0qd9gD1kzDmmswHiaw
	 nyXI0LCUr1DgDskeiB8icuyG8KdbLe3QiY3vIPqt4KpAk+qEc5fyGbRM7+mjkm5mcoRiy
	 An4WE7Odxg98ClRcaqSbXf4ItNGbBkvGQYkG0k3IavMYScbQSFYiI4a5+ohxgwpJDdWFA
	 7rnrKQKv5MdkJ035wRLgxQ/VdbVWtADoW4UAfIgD02VzbI4SQQwRmyiYPi9MGz4AdE4lX
	 mV1e8KL6d6Vt3DpZGtK3mR4JAuCK+h8a0Ki0AS0gA+dsVgPgZE6LzKcAf9pyIjY6MKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212872;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dQu9PoO2kCObMpbJKSDbbzZVP8SVFpP8wqLphPNtCB8=;
	b=L5nf+jgaliZX3dw4MtmUwk3fMO+1mDh7RHxq8CJCeNfHpyktgYjVXkWxyQSt0nEbYyKi
	 XA+BcyXE0M3whyjV4tC00u5IUj4a2SMUlIzb2HCO8DeJDuLBnnbFyDf/blHitaITWiaJ6
	 28/+u+tl9ShkS2gW1XNDtPhFRLj0o600kualXNN3VkBAK3xBVVldH4oSj6Dja4fAA+nt5
	 2vrb0wWeRa3Vbkqm4aOi90yFdRE/U3EQA2GnddVkxRo1d2cA2MBLkGkcVh1mSkInyf+7d
	 rxgG5f2fcJ4oLY4kFzSQnMps8Aw66ifTu2x8hC1MTRbYOenPaV6S7D7peMvrTGitugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B+t87JJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCD7606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 15:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+t87JJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774041F000DA
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 15:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798212871;
	bh=dQu9PoO2kCObMpbJKSDbbzZVP8SVFpP8wqLphPNtCB8=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:Cc;
	b=B+t87JJ/4QNiOnx2maXv0QKOCoDmksk2is9wjv0j/qsyPFHNOtys+syVlqCYHwoOc
	 gkjK5L2u23b9/GjHW4Jops89pClS/69kJEgNHl1lFACvKtqOXiKFvUbyBPUve5yv4G
	 qCxtU0l0w4TMFvKYJozRRyS0DeNTFk0AzKbSg91HnFjkzBvIADAdofhSr+gReGiOEV
	 R0xojK3lhiEG2Y9y5QtY4BOmeCl5wZvh3qXCqPekq4QnLgJ/Hb7EtKOcVMcDtHVhTv
	 l0kJNVWNrXk5UyhH4PWnlfwiQYbvCwINzuuo6zhfTEAo7O72zEhYzgDPRTjZPVTimo
	 SHYGqdBSlsxPQ==
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so1114901137.2
        for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:34:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0zMfX6qMBUIsGrFg++QjLpmIzegY6D0JhZ8IKTI4TXPw++k0jjCIRvPiNmHMXaAgYke2JCVwHRKl1ug==@lists.linux.dev
X-Gm-Message-State: AB4q+uGiwHWfxMQ7q6bvZCM2Fp81PcCHPPIWR9J2fJ1KcBVuisbF40J7
	fFrvyEweUMQQcVbuhxuesHHXlYA7J0/JmCjlJaMB/17nLsCrURapYL1lyZ6saaT39RZhKpGqsdd
	uCoiBWxsdRsnhwoL0VfMbsGky9mUDodI=
X-Received: by 2002:a05:6102:3749:b0:7c3:2b19:6266 with SMTP id
 ada2fe7eead31-7ddc00bb56bmt2228523137.22.1798212870621; Fri, 25 Dec 2026
 07:34:30 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sat, 26 Dec 2026 00:34:30 +0900
X-Gmail-Original-Message-ID: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
X-Gm-Features: Aa3M54psOco7deRLSfdvSVYVwMkIiLcijSCkoVuGdiuf3s00EFuJNv1StNpFfNQ
Message-ID: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Cc: Linus Walleij <linusw@kernel.org>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, linux-gpio@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Daniel Golle <daniel@makrotopia.org>, 
	=?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Please hold off on applying this.

On Fri, Dec 25, 2026 at 2:29=E2=80=AFAM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> On Fri, Dec 25, 2026 at 12:34=E2=80=AFAM Enzo Adriano
> <enzo.adriano.code@gmail.com> wrote:
> >
> > Hi Chen-Yu,
> >
> > On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> > > - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restor=
ing
> > >   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD car=
d
> > >   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.
> >
> > Could we check PC on the Cubie A7S before changing all the banks on
> > both PIO controllers? Norman reported that with PC left at 0b10 by
> > the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
> > Both 0b01 and 0b11 worked for him.
>
> AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
> enough test case.
>
> > That's a different failure from the -EILSEQ at 50 MHz on the A7A.
> > Norman, could you check whether your A7S still reaches HS400ES with
> > this patch, and whether HS200 works if you limit it to that mode?
> >
> > > which states that the GPIO groups default to adaptive mode and that
> > > "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."
> >
> > Which revision are you using? In A733 User Manual V1.00, section
> > 18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
> > mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
> > for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
> > 0b01 as auto and 0b10 as 3.3 V.
>
> Mine is v0.92.
>
> > Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
> > (0x02000048) on the A7A for the failing and working cases, and check
>
> On my Radxa Cubie A7A:
> - VER_REG (0x03000024, read with bit 15 set): 0x19038100 -> bits [2:0] =
=3D 0
>   (Rev A)
> - GPIO_POW_VAL (0x02000048): 0x01045440 (unchanged across all
>   GPIO_POW_MOD_SEL settings):
>     PC/PE/PK (1.8 V)             =3D 00
>     PD/PF/PG/PH/PJ/VCCIO (3.3 V) =3D 01
> - SGPIO_POW_VAL (0x07025348): 0x00000005 (PL/PM 3.3 V =3D 01)
>
> > whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
>
> Testing all four 2-bit values in GPIO_POW_MOD_SEL on both a 1.8 V bank
> (PC, eMMC 150 MHz HS200) and a 3.3 V bank (PH, RGMII GbE):
>
>   value | PC (1.8 V eMMC) | PH (3.3 V RGMII) | Rev A meaning
>   ------+-----------------+------------------+---------------
>    0b00 | PASS            | FAIL             | forced 1.8 V
>    0b01 | FAIL (-110)     | PASS             | forced 3.3 V
>    0b10 | PASS            | PASS             | auto (default)
>    0b11 | FAIL (-110)     | PASS             | forced 3.3 V
>
> Meanwhile, Norman's Cubie A7S results (PC failing HS400ES at 0b10 and
> passing at 0b01/0b11; PF using 0b01=3Dauto, 0b10=3D3.3 V, 0b11=3D1.8 V) m=
atch
> the Rev B table in 18.14.6.1 -- including on PC.
>
> > PF and PH working at 3.3 V would be consistent with either fixed
> > 3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
> > sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.
>
> Well that only narrowly covers the current boards. The driver should
> work regardless of what the board wants. Maybe some board wants 1.8V
> for other pin groups.
>
> The crazy part is that it seems there are different revisions for the
> chip, as seen in the vendor BSP:
>
> A733 Rev B (SUNXI_SOC_VER_B, VER_REG 0x03000024 bits [2:0] =3D=3D 1) chan=
ged
> the withstand-voltage logic compared to Rev A (bits [2:0] =3D=3D 0):
> - BSP pinctrl-sun60iw2.c switches from SUNXI_PCTL_HW_TYPE_4 (Rev A) to
>   SUNXI_PCTL_HW_TYPE_10 (Rev B, setting auto_power_detect_mode_reverse).
> - U-Boot board_sun60iw2.c inverts GPIO_POW_VAL on Rev B for every bank
>   except C/E/K (0 =3D 3.3 V, 1 =3D 1.8 V), whereas Rev A uses 0 =3D 1.8 V=
,
>   1 =3D 3.3 V on all banks.
>
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:
>
>   ORIG=3D$(devmem 0x03000024)
>   devmem 0x03000024 32 $(printf "0x%08x" $((ORIG | 0x8000)))
>   devmem 0x03000024
>   devmem 0x03000024 32 $ORIG
>   devmem 0x02000040
>   devmem 0x02000048
>   devmem 0x07025340
>   devmem 0x07025348
>
> Once we confirm the Rev A vs Rev B split across boards, we can select
> 0xaaaaaaaa on Rev A and 0x55555555 on Rev B (or handle per-bank manual
> mode per revision) based on the SoC version.

So many thanks to all of you that replied. I think we have enough data
to figure out a change that is compatible with both revisions.

> Getting the SoC version over to the pinctrl driver is a separate issue
> though.

Vinicius mentioned using SMCCC for the SoC ID. Sadly the vendor TF-A
doesn't seem to implement it, and mainline TF-A, or basically the whole
bootloader, hasn't landed yet.

Good news is that my coding agent seems to have figured out a pattern in
the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
the revision. I'll send a new version next week.


ChenYu


> Thanks
> ChenYu
>
>
> Rant: Who thought it was a good idea to change hardware behavior
> mid-production?
>
> > I haven't tested this patch. I don't have eMMC on my A7S to check PC.
> >
> > [1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf=
-OS3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=3D@proto=
n.me
> >
> > Thanks,
> > Enzo

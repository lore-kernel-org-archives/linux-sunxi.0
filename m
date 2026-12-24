Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798138850;
	b=FVezrx6Q/JS9pzzvy55OC1AkGxHrmV9Ebe+YaYVYlLlj9ST8tvQUWY7z66lqyp9uH9iD
	 93aOq088nomImEDDUNNuHdyyeM62pQ2+a9n73XnLQvtA2tAvrqiuCg7rraQ8KqN2A1HsA
	 o+cMxfTmtf3nQ1TjsbzLkvajCLWiEvsJCqKkpLZpwtoZOy4X87+klPpaJwBrZ67fqtfTY
	 Pf4hSpjhVUPnOdLh1f410G4VK+e37xHooU0LfQiqquGtuCNEPOizaUDfiF9zah3TM5RWq
	 G4FHwEwy5cnFii3kezc8BTaHaLgap9cX6nP28VIIqXCxHinmRM9x17AQ5iAnNvjJ1FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
	b=vdWFO3soCDcomXfMdS4nFkW/fC6Rk0WhP3TJI4koEveDNOjqD4VBKFC9vXYq2mRtvKAS
	 yZqV9sCEdEC1HEgRLOJ1tiwldtTVlkDTGkarNafOt5mZuDLkfV6BIWuKrM1ogKoppH3Uu
	 Xc6x5gh1cZxNib0CuJWR/uy+WjCnZ7Pq+OP8qNpTbbVTRbG9rsd8m+PnEVU6/7LYXEV5l
	 hCAR8i0VRingXDJKkz9cpnGj3Eqc950Y0zSJGEjyujjFalo4lot9wMIj1Y+d25z74J0yK
	 sq1EiSzIjcuLjYueskpJc2s0UkiOxMXzdkF+oISknsprUsXCZhk+LrdbShABf5S22sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECNwXhnr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A04606A31A
	for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 19:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECNwXhnr
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so3786212a12.2
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 11:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798138849; cv=none;
        d=google.com; s=arc-20260327;
        b=mleOWecjCV+nZVUX7DOUIgOhK7JUg9Hh2SJOpPT6s86xSTY7GJpJTtNacNQuZ8neZ6
         UsE01fCAHUtXGPkHGXj+EnnaUyXvMlsltpz3YQ4nc+IVMJO2gJT9GW0SN5AairTc8vX0
         GLM5Laim9pusSwRbxIJAkXKJGxwjtzFEJQ9AVs5KnVtf456YP9zB14eZWqZO2gzpv+mk
         GJDuE/BcKGyZXYqhcFinhD+g+0NxhZwDd3ElsV0NqW9QkfT3XiAn1KacZxOuU8FaiEFQ
         CVUKcLviuSuLnuMiAqI4brHSJRvk/0rgcaaCthCoG/e7DLXsrUu3Ga9BFdJxF/a1isFT
         pKRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        fh=RvwdpPq6gYboksO0OmkeDDNOuOENCTXJgEqWDxGE1bg=;
        b=q9BVlW5Y90+MC/zUL+AI/jewnfpFIJ2VW/E8SkeQxjzu7PxLqKCuQglgkiTJxnjhZS
         kbjbx+qhFknynBakjFK3inZtoqFS48AEqYvNIkOkoWcyMsDJD11LgY9i3PIxPMARC4N6
         0C1Rwr7qx7gsvPBzom/MsDv6SNLvK4eTGB259SU533mQXXyQX8Jba7BUMgOKdQoj6UHF
         kN+j2jpo8KlKImysivipIsMfNZLJW1iMQ/r62y3M0N6V7Xe8nDdAvl9wqnbTMc5z2AlF
         IgEcX1D3+43TA6lpWv5XF2oGHAA4CEELFQOs+d//ewTjqNLEAryXmzC8+T9aq8BfuP4i
         T2hQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138849; x=1798743649; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        b=ECNwXhnr2GqLk7GqZH1/Mk13IdUth1Pjn371VYila+bsgjPzPyC+EgAMrQbRO4QAzF
         ILVhR066dAk5bMmBpRkOMTNRYRs0itUqBpTUqMVrJ/BMT7zhiN6T09n1MpROvQXmymEH
         aknJt+gGtnzWIzJPstEOlG4olCD45H+p54n9EN7WduteHtMn56y1YeyQ9vh/Yx1cjbzP
         A15dh00ff7QBAfIzKk/fxU+s5GTi1bxNQOybGlXa3Q8avJK7WsH/KnV58rYYDo/WNI5Q
         RfETWnBnxNYqARkfULXISgzy4S2+adm11s3ocDNmbz2cvDrJi+mBTmgqCBMw7QX+QtvJ
         Bb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138849; x=1798743649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        b=B0wCVI7BZT6OeqXsMyBVxX9V3JXDCYT18bvds/DuhphBg0w/8PDGPfeo6gZEebq86F
         rVNzxx/BaV1g5UTATciDmiSnrYeOJV6eTH4dUvti9COEV6XmIErIvti4Nao1x5IFXaR5
         MzUtsRjS3UlTL56SFyWVhY4OFhevLsapTBkzRZJ5Is7SlOBFKynBc4iaAdaJ0YLaQwGw
         zd1Nmxhbhuy43wh1Fck+4W7q0o9BMnenDkCH/d6KfhGqsOhG6Yl/j+Nm4GDmadKR71KN
         3q/jyQoqUmtlbLSeLEAPN0NmEE5Tev12V+osGYhUhi6BXcPBw0hUJ1qxxlcXvg4IRUu+
         znvw==
X-Forwarded-Encrypted: i=1; AL+hErG4yul/gQVb0iPB8pCnB0/c1FoKOYlZdgvygncAZXdEv6stKdgPYtsM2pLy3QFSpwHfBs+XH3SveqSbbg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFAdTGtCy9KxTszsGsqQXN5/GgVhkj718TRPCs14a29KZbIayVi
	gZTeKC/gNqWCLXXqZxY3K4FFWPEmecjpkfNGfQ4WPFd7KNcjERKul05IdD2wSIx+dlVQqZow6xx
	3xuSAv+nNUqOf4nusgD1yf0C9MgHOP1s=
X-Gm-Gg: AZFdTZdozP0sbvOYUifBMnuKQJ0P4lGReJ2XbdnZhEwKbLGiUKXo3rZHMTPqo9duoAc
	OS9z564HbTq1zpgN+VguJfyT6CCj5W1YGFOYbDXoaqvjq0vtjNfLVAVKoeXk5CkBhiG45xxlx3w
	HgH8/kSCUL2Ccn89fqS/9Zn4OkHrdKMJWAdGK09E751UK6K93QE+MN5luG5wmo9B3bJ5476oaK+
	uAtrCvltEMPfD7Y79bu3FV+AJ+M73foG2rQHrHPmsQf4F0uo8GKQ0RUisO+kkyzkpcbNP2jD6rq
	7SDgrKpi6wBE44Uk66CG1ltcKMNcSNX40g6Ql8ELUaOeZ4uczRZmRKzC03fM3aFYdsjI5Pq/HuN
	I1tsNo85tWiND0S0Z4VPHnhBN3hqcwjMA5oNt4z0Ni9I9+BTu/wJGfhIacnpbDXyd5PQD2I5f6H
	ApNNpIV8qQYOFLaFpCGS+A1fRREqZja4Of28W54xB+RDAMLWks1ujJuufXHRsqRwhNRA3SHRbTL
	WioHA==
X-Received: by 2002:a05:6402:c9f0:b0:6c6:7d64:4bfa with SMTP id
 4fb4d7f45d1cf-6d2ff5e6d67mr5739166a12.23.1798138848552; Thu, 24 Dec 2026
 11:00:48 -0800 (PST)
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
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Thu, 24 Dec 2026 16:00:36 -0300
X-Gm-Features: Aa3M54qXh-v63yvyWc5QHo8YSHZ3mPuzv8G0AYIMKuaip--323Agjqhgnb1uxU8
Message-ID: <CAAc-3v+iYy9kK-O1wZnQVQ=D99jQxw6jFa=N6xiZK7NQ3NxFPA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>, Linus Walleij <linusw@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>, 
	"Alastair D'Silva" <alastair@d-silva.org>, linux-gpio@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu,

> Getting the SoC version over to the pinctrl driver is a separate issue
> though.

In my original A733 pinctrl series [1] I used
arm_smccc_get_soc_id_version() and arm_smccc_get_soc_id_revision()
for this. My Cubie A7Z reported revision 1 (Rev B). I'm not sure
how widely SMCCC_SOC_ID is supported across A733 firmware versions.

Back in October I noticed the different POW_VAL polarities in the
BSP and the revision check in boot0 [2]. I only had Rev B hardware,
so I couldn't tell whether the SEL encoding itself differed. Your
Rev A results seem to explain the discrepancy.

I don't have access to the board at the moment, but here are some
readings from earlier tests on my Cubie A7Z.

  GPIO_POW_MOD_SEL
    Cold FEL, no SD card              0x0aaaa69a
    SPL/TF-A/U-Boot, no vendor boot0  0x0aaaa6aa
    After vendor boot0                0x01155550

  With Enzo's v3
    GPIO_POW_MOD_SEL                  0x05555555
    SGPIO_POW_MOD_SEL                 0x00055555

One thing to watch for when comparing POW_VAL across boards is
whether Linux has already disabled unused regulators. In November
I saw the following on the A7Z:

  GPIO_POW_VAL
    Before regulator cleanup          0x020bb880
    After regulator cleanup           0x020fb8c0

PD and PJ both changed from 0b10 to 0b11 when their shared supply
(SWOUT1) was disabled. PG, the bank Enzo asked about, read 0b11
with its supply both on and off. PC/PE/PK read 0b00 with their
1.8 V supplies enabled.

I also tried changing just the PF field in GPIO_POW_MOD_SEL from
U-Boot before booting the vendor 5.15 kernel. With 0b10 I got 22
SDR104 read timeouts and couldn't mount the rootfs. With 0b01 and
0b11 I reached the login prompt. That was one run per setting
with the same card.

I'll check the full set of registers you asked for in early January
when I have access to the board again.

[1] https://lore.kernel.org/r/20261012184130.548261-2-vinicius.eduardo.pedr=
osa@gmail.com
[2] https://lore.kernel.org/r/20261014183516.172060-1-vinicius.eduardo.pedr=
osa@gmail.com

Thanks,
Vinicius


On Fri, 25 Dec 2026 01:29:57 +0800, Chen-Yu Tsai <wens@kernel.org> wrote:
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
>
> Getting the SoC version over to the pinctrl driver is a separate issue
> though.
>
>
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

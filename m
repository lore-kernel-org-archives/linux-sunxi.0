Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141588;
	b=GN3yc+ipk52OzDGGPeDB/vkUeTAFulboWjjqjs6ofR9A9Mkla21MgK1Au5GOxpSh1e7A
	 KMjbu3iQCbfk6Ep39+5jaBbQgHlbcPbPvS1InTjlyzduXXiz/RBnFjxtkLs+K+LshKzYC
	 ETFZKASC7L7z5NHMgpeM6M+lyEAskzM8TOLWgMimphiQ2BAHea/EobatHDz82ftT7d/up
	 yT4D7rfxfMzGMskf8lCCsLJ9yOVBFJclSZGH4mUpiTNPJknw70iBOk/iZYToCB7fl67Nf
	 kScXM5twzyF/o9zhogVbFPvIQd+5MpgUUOe9ZV/jHCUA+NpZsByqRDTCNjYcgUGuc4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
	b=BcCdEvZbwPchi5vqOPQ5oHb/vE4a24lk+JSYARmM7wvRHlkfNRsANsSYU8GqOw1h+7gv
	 UdPWpLwlsEa/OPHar7H4BhCVNGRuXHaBRjhL65USg1+Ki/VH6Hj5A8++VI3QrV3iBocnw
	 mju9WJZkDtS4raEIKNH1fThrTqnNKAioe/sIhhtBePFJ/sDz9dWXv20rC2RJyRM2s8px3
	 CfgcSATEWAdkTRSjIfA5tgwsBEavqzAb9YmV40fk9jukoFtziyDQhxvL/0rWY+X6it+4T
	 jrZ/RGivFMt4t+4Ad9hT+3zM3PDkLyfiIE10Xe2F4dHKLmE3c8jZr5wykjnHVKERNFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fV09vf1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D897A606A31A
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 16:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D897A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fV09vf1w
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde1479f76fso6388136a12.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 08:13:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141587; cv=none;
        d=google.com; s=arc-20260327;
        b=KrlFzM5FVgriYZrGJoQCgG+uBCwxoDo0kjgrEyiWU/efT6tNpFW5IuYgwxYGwDtcO2
         SDepJLw/rX2Dkuj/AkrtX4Q03Wmw67LPgOiJYz22/acqTQ6jAus61h3oMWGwJyA0TMwc
         1bHxjjAbQbd6KDiLR3Uy7fS8uU+Z3q5MDzcsOo4+9LfjWigH4PCTRowKK+S2nXoTuEap
         mh7iJa0MeypodpAgF7SYVKIWsrjoOTj9Fzs6pPjMjYpa2+IK0vIhoL+XPgcHlgtrbR8q
         gRRllhc6pT/bdrx4xLcuS4gSsSOBedn5OPeFcTx9oqNG7rZhZvJu269M6UfEU9F75EO3
         A9Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        fh=f3gdpHaC2G9xcDCh00Vg0TK09a+JV363lNb6yaVPVos=;
        b=gmt0zJuOm8ruCotsuMYJGXD7QK4bt4giASyF9WwVIADah3fiApVS8XGnx+LlxFB2t6
         jhTnMa2sx3eFGZaFa7Kspf/daiNRNy5VTSyAR2j9yv/9QlzJdhLH+zNO2rM0mjKqg26V
         yK7vYTHPrVuC9b5Nbt0nbZCn4aLvK6qmI0FA6LYcY5LWyijExnNFGkQC+gcwifVfQ5Gw
         q+1yDxDyK1t2avynDUPSW+5qDGZ250t37HBPKhbvtN8b/vhwpj9pf6KJH4zVQNc2kEhP
         lwaRrNPYCL8FyhDMew4ZbzGEZ35Ggow/NluRIqB3AMT9Jjq5IemZVN6Y9yn1QGLx9l+H
         lr7Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141587; x=1796746387; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=fV09vf1wuZT/BxszfYTE32TZT4KA4+wr5aD8OarjDIEcCcYu2vVSk3rx9e+wpiwTN+
         mGXbv+ObbbDSuFQAtzwVbgIwP06lthQm/QqPts+H0cMFjtHqueJw/3UZlecKvA0VGykx
         CqG8MYR3Fkm0iCd4/FJ2hJb8GG/2n6Vd0cNG34hCKSHR9u43zFmflATU2p/nghyG1wtg
         NA0nu7kxdPhRfQ8UIAcSPWIzyNwt5JAArwv1WZanwqCnBwdEM7b3qrRwOazh8tRQ8uvc
         N07K1PVZFddqRc7WmBaZ0+cOIsbE4s4AdPsJo5mDs5oa2uTEtIsrP4w4EMJJBXwrhwLG
         gATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141587; x=1796746387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVsTpcsgfgKy4ePekHa5IUIpe8fHYs0ipFnnhnrMBxw=;
        b=VzfFqNKT3/xTLa3L8igA76lHBmB59AW4Ea36YwYSFo4RtHR3RAHMXV1qHhZ5+8jQwc
         s+IeW9MaFTPMHh0Uk+fFKaO/7OfS1swTMohh8A8t4sEnAxTjdv6pfcnTbX3f5maNbSfR
         jPtm9X5L3UWpOT7wkzuFWwM1IGbIqXo6cmiA13py1oPj0OEy52OvtDRI2UnrhwOnBG03
         I5zDJEnUGMD85X1q7gaL7fkes9rytHjQn+IQNRH75XKK/OMCNd2NodXVVHb0aMuwY+TJ
         2JhGeJfN+Cn0A2qcDLXPl5/CeoxEbZPp9G+2GKN96fABiLk7N3k9liNVmhDSSmNJdtoV
         yZeQ==
X-Forwarded-Encrypted: i=1; AL+hErHaFKIw+b5+IHqXx3cRN7cvLdbpiYWx4bfk7taHaufK7A3JWgxUZGyTNv3y3dNtZnKn2qIrhbu8Sv/vkg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8OJjtXEHeGytuKMMG+P7PiGVQpN6DIhJjx27aQxr2wAXvxU1RD
	TOR4OmVlwwHnxwcRfn701R+jx04Zj5/IU5jWwc1vK6Hf2TnZQiCVWNrBPAXBrSX166UO44KSKap
	mwdt0JWy51We8fx3W5Va/1b1m/3RcjF0=
X-Gm-Gg: AZFdTZe07Xff3uwoxGkK4n5VYWFDNmMeqLC+KYl3ijwV9Q06q4JmI2o/qQT4u0o2mvP
	vj6q31NqrFaZGUTlS4//l57SGAceYacuQiLNqttwx+66DhcRBrvxUmQSSynePpx3BK3PedEWT8K
	GBHbbHYJ7JC6+RPyPjPsuTiLsmg912rWoefeuJ7TCprdoO1cco9omjWmwC5RKZ20pgQZx9KLxZM
	i8DsRU7h65uZWpeUOvvW1Bm2kpUO7Od2C6z9feRav86Qlpiacwj2yAj24WAupHYJbJouDo9H7Bx
	7xgCz3tNBKJpQbldgADs0o7lmT5NCntQdkp8C3LrH7qr+m/Q2GLxGo0FMj2iUGKM1CqLxsgnx9s
	UqPZF5aPrbtBamf3zMI9NUP7ARCbxzQs/Js6cVcttE+UVVR4N+o1L
X-Received: by 2002:a17:90b:2e49:b0:3a4:b0f3:6597 with SMTP id
 98e67ed59e1d1-3b41c58ae4dmr37000270a91.0.1796141586951; Tue, 01 Dec 2026
 08:13:06 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
 <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com> <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
In-Reply-To: <afa809f9-d849-405e-9fd2-e017a82a374b@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Tue, 1 Dec 2026 16:12:04 +0000
X-Gm-Features: Aa3M54oT3EovQpZvmtdyZrPzQ1ALDQXXvkjnnND1_4RNDXRJm-z-ODW-nCpXl94
Message-ID: <CAAxh=jsuxaUG7yx2sk66Z5cr8D_Le862tSGJG=-BcEqrgU1iRA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/1/26 14:42, Andre Przywara wrote:
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.

Sure, no problem. Let me know when I'm good to go, and I'll send a v4
on top of the fixes branch.

Thanks,
Pablo

On Tue, Dec 1, 2026 at 2:43=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> Hi,
>
> On 12/1/26 14:25, Linus Walleij wrote:
> > On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.or=
g> wrote:
> >> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.o=
rg> wrote:
> >>> On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmai=
l.com> wrote:
> >>>
> >>>> The DT pinctrl helper numbers the IRQ banks from PA, even when PA ha=
s
> >>>> none. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> >>>> around that, the A733 would need the same, and on both PK is written
> >>>> past the end of irq_array.
> >>>>
> >>>> Number the IRQ banks like the static drivers do, with irq_bank_map f=
or
> >>>> the A523 and A733, and drop the PA interrupt from the binding and th=
e
> >>>> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> >>>> made-up interrupt.
> >>>
> >>> Patches 1+2 applied for pinctrl fixes.
> >>
> >> Uh rather this goes for-next because it doesn't apply for fixes.
> >> I guess depends on stuff merged for -next.
> >
> > Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a serie=
s
> > based on my "fixes" branch:
> > https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.gi=
t/log/?h=3Dfixes
>
> Ah yeah, that one irq_read_needs_mux patch trivially conflicts, I think.
>
> Pablo, can you wait for a bit with the rebase? I have some comment on
> the IRQ banking patch, I will reply there shortly.
>
> Cheers,
> Andre
>

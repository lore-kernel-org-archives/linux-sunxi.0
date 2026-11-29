Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994864;
	b=b+8ZMIHfjzLq5UPaCOUwlANStefaz/IkQQoc2FUCkRI+2E5iE3BG+FOXU41kScSFYH+y
	 h+QliHwslvKKnROWUt3CzvDFSL9dqTVLR1+500vFVYh5P2lWQ0hCQUh8c9F+5qXKUFYvG
	 0u4ZNjNk2QNlWAmHMjSN39w9R0izFaNgwf9qunvH4ICtQ6eEOpaCDLjfE9UvmABCifgPn
	 m/WBmv7NtYjoKvn1bfi4MEY5XgcAx+jV/z6gEPzyDoOOH1C/p+7Mb5uqNCPTJKF98ql0t
	 N1DHY4TijrwrPZnzDAMs31Wvo1P4goLqMbDFq/F5AkDowHt9q5jCuLtxY+wgA6QvI5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
	b=sXWfXfwHJ/q8Mv9f4zKwdbw5PrQG6USg2U+0uLBXUCpF75UYLM7g9GkBzag9N5OplU7R
	 xr8r1At/iKvZqdLZAgIgwfeILHU2mt8SHyiTi05GDv89X4cxMwHgHLZ0GPRzu/bh/NT0O
	 ewVtJ1vYxtyCuQWerGtHluMUdwQy/Bywb9DGzjsailmhmnM/Yd3XzEFYpRvyZmZXZtdzZ
	 TAdjHTyfYlc6sphr+LID2smucN+oBKz36/AQIu9SCrTh2oZS1qS0gIsVrPme2dJakaI3J
	 GIuZuPG5GOWcbDBa+wjtiCKtONlotrmn9rbiMkn3LSKfOfdKdsssjmqC9PIQvS1Y0EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0NlXMyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00246606A325
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 23:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00246606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0NlXMyB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4592097b3a.0
        for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 15:27:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994863; cv=none;
        d=google.com; s=arc-20260327;
        b=Z/t8h00ci/ztVrNf4mibJNI/yHxe9XeFD1QXGRHhuWyR5Io5BOFDyEo3RyGqADXGfv
         Yhzq3Sw5/hX5ZOrOy9L/et495Y1/37y50ksXL9//+oyAbWoCBW88eC2jNllSL1zo1UVd
         7VbDEz1PKK1Ztv6o67licx1CiwT2Nepds/lwDThTCgj/sLixSS8TGj/YH9caQBT1rEBU
         rG3jlVJWS1dwISniXbvcFJbVvERcJQMUwuy70IKx4g4NG2gzgU8IZXDfjt4Y+oUXdlWZ
         C+FnEkB39vNVxxrKRuoVqd7dc/X9jYMkYgLQXCnoVacEcVdlSx+ldhAWypbhnCqK8vje
         uWgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        fh=oMIcXpBXY0Ri9G7d9t0FFw4NUFmgHNyYbhslyDIUyJg=;
        b=RfJCxXKhcTfbRCISuiYPLciK6+XerJ5Rg3NA2zA4G+7BSPfaGBl0xl9flkbWC5imWe
         wtY4zn0ivips5xbBJvaDS70P8Ki9UJNBWqzrzBdiu0N9Ym2OKmjZtFmB6WgRf37nsRI/
         VBSgf1lgcP6ttPefnvUTgyQZRnLijJbQ8owt5vJ7fMR5xz4VBksm2zVMZYkfv5uwGEhw
         DdBb5eMg4bJwdzxmXCshjln2aUkk8T5VzHSP+QXkIEp8Q0k1MyPZytA8p8CrXJ/7JtIc
         airTc4BrjEm/FIDt9ZyVZeZQxhtgv4iBjXG7GSRvpXlmArr7yOo/HSyk4zPsnaMR8o6A
         k9tg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994863; x=1796599663; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=d0NlXMyBIQDjUFpng2JFXsUcMWpwBJL5wVDctYJbBZNNIC7yu1OyPS4G56lKWEW+9B
         JuDRWqYsH7sFfM5WkVEh3M40RdLs7/lJ0BE1X52U6oKs4apqCsxISh3hQGMgLLoIBjVR
         m6oiFyT43UtPj0UNapNUj+plhCjccqe5Hg40meP7OTwFcKvYiY4i5diGlg7GFwnYsSvv
         tdvrCcbMCHUobOndKmcnvxiLrRRP80ejp99mhCiyqYjNhd5hBCULGe2dUNTZ/DfKuyhF
         63kngUKYjm7ir3jkdWR3zes+0YMfvE99VSuNf1jzOUyAZXiFdUgBJmgr9rJMyyMV5UyZ
         rorQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994863; x=1796599663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=MU9aZLQQOUL9v3/bKmwfCXdhMna6daJ1MPhK3/Hst4aYaM28TkjkGYaOSMgsLRELNp
         CDa60BJ2zXKXLVF0gJ9Unm/EC8vI3TjI+zn7AlyL1aXjJ9rH5mjguYeU+6KEE/u1UY6N
         IigcUP8/R3Z/9HdZ5Udytex2vJ61MdQ2pc1QpuCLkM9jFmCVceKJeVqpMgAGzWO/9lY1
         DTBdQ2wHaD0mcRcUMW2KgHW6UjM4STt2bd/PxufB2IR38ms4a/9Nw41AAcVXoUiNO5ew
         1uvXm+WqZpCzIAm1z9426XChCuQ/lBKjj2brkkQv4vPxi4mxRXgINdT+oggb5w21+s0N
         0bsg==
X-Forwarded-Encrypted: i=1; AL+hErFg65Cb4pdoKa6uXHQl2tvZ87ZXvVPC9XwNqJvQyza89IaB8UlGlfp6Hw80+zay82Ma5Xf19UymPBZHxQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/3gz9H4uI6/xmVl+QbsfDIn7vfz7TQL0EPcXMMyfih+64X3Y1S
	hDFfmmLf03PS9l8jyviF56qVlJnXeew2/dUGgdh+38dcj1bOK1T19lR7IkdcvjH5Rh7ALKM38+U
	Ey7cYZ38XvIkpGuHPT9SAskv78T+x8KM=
X-Gm-Gg: AZFdTZfMVY9QKSBohkaVcAlkdLzHBpHHF3qzRfVnEUJsBodzicJD0dRjK1j9y/TAmfh
	Jj5y02FZ2TstrJDbS6QAsCDrSaXTf+DHR/nzPVkQF39lyZkBVi9xSefMk1A7gMcXEy/+F+PPTM6
	dXE1pJeOywlqukOvfJ9F2O9T+g6HYs2C1fmP33J+KcPmZ9og6j5PM5smU1PwQYjRt8p7rG6a+Ra
	Qdxeyq82+Hmb4jDnWi7FySxkMZcODrwnN1kAOFXmDjLvRyKIcaJCthMBLjzR/tN63apxLI5KRpr
	XH2RffOlzh1QzUZoRND0Cf4JX9magic835C4O3FsuQFt6WJn3Y+bSxIFAWnEw8QDD/ifKhGuw7X
	oTlhtBgq1KwVu/ApRH7MYgdMTl3UVVY78A+oYAAao/DSMLytnqYNz
X-Received: by 2002:a05:6a20:6a05:b0:3fa:adeb:3986 with SMTP id
 adf61e73a8af0-401493a669amr37314891637.7.1795994863099; Sun, 29 Nov 2026
 15:27:43 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-3-pmazzini@gmail.com>
 <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
In-Reply-To: <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:26:47 +0000
X-Gm-Features: Aa3M54qu5Xac36jYYrXFRy3v0DQ91EGXTvDrN4_dHr_Yt7Y3vfSpkLqbpvqcht4
Message-ID: <CAAxh=jvgZ78nFb7AQ7TsrXFus1BNuahnrQAK5f5KezDk17SpPg@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 15:01, Andre Przywara wrote:
> I wonder if we should have a Fixes: tag here? Pointing to the revert?

Yes:

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ
banks number")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 3:01=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
> > implemented, and the driver no longer counts it. Go back to one
>
>                     ^^^^^^^^^^
>
> Just for the records: some Linux driver implementation is not relevant
> for a binding. This (or rather the changed, but undocumented semantic on
> how to count the IRQs) is a breaking change, unfortunately (and it's me
> to blame), but I think it's the more sustainable solution than the
> existing one. And since this is a revert, it's somewhat confined, and we
> can backport the Linux changes to mitigate the problems. The A523 IRQs
> were broken from the beginning, and my original change just somewhat
> papered over the problem.
>
> > interrupt, and one debounce period, per implemented bank: 10 for both.
> >
> > This reverts commit 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523:
> > increase IRQ banks number").
> >
>
> I wonder if we should have a Fixes: tag here? Pointing to the revert?
> It's somewhat debatable if that makes sense for a binding patch, though.
>
>
> The actual change is fine:
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Rob Herring (Arm) <robh@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++---=
-
> >   1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i=
-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,su=
n55i-a523-pinctrl.yaml
> > index d7d0ba32ced4..c04b04acf6e4 100644
> > --- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > +++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > @@ -36,7 +36,7 @@ properties:
> >
> >     interrupts:
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >       description:
> >         One interrupt per external interrupt bank supported on the
> >         controller, sorted by bank number ascending order.
> > @@ -63,7 +63,7 @@ properties:
> >         bank found in the controller
> >       $ref: /schemas/types.yaml#/definitions/uint32-array
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >
> >   patternProperties:
> >     # It's pretty scary, but the basic idea is that:
> > @@ -133,8 +133,8 @@ allOf:
> >       then:
> >         properties:
> >           interrupts:
> > -          minItems: 11
> > -          maxItems: 11
> > +          minItems: 10
> > +          maxItems: 10
> >
> >     - if:
> >         properties:
>

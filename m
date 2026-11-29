Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795995002;
	b=278Qf3A1tbHBRVWf8X6WndeCa39Q3Vc7KDZ/iKso9jud+ZqKU7tEvPF/3jimsi+jzICd
	 8Lg2NkvRGqEovyVAWPPfZRaeiUFMzM+EdsMcMVMbcKKSppM0S8RylR7sX+3oy5CpVNRf+
	 vc6+sDmSgjEYDGSshsvwsASQvunh/vou/uJq16+Z4cHwoWC3g0xk0zGJb3uehRiPtpMhA
	 yD5KaKnFoxWhswidt4/neglqfLItg3rhgCIt42OM2/feQmAtMSVad/wrf+EjVnenMLBHK
	 oJRLU8kSmUCR8ilTLFbydjled2ugPl4WrDap47Tf5bJw39uCmDCay84NbbQz+qwphrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
	b=oG7Zw96g5MOhe9aGUAj9RfIi1wbohBJB7jb03TATkeaUa2FfmGhqGoCeqOeSHocJILHu
	 w94il7SZcVQmiQMkmsqbXFKia9YuxX4z1M60aY/I2VxTPvUS9AMnDjHP/8sWTKBQRlWWf
	 HXht7LvxKT5oeBzIvIuBzX6X27Nr55kMK65uxwTVz/VQV/iYM4vVGfv2uHCKOgdpfmc+d
	 a8YcEEt3oHBuaDKhAiHhSpfsIvE5xONvRdrwKwPxuRjt1ozAqOAaDwFb8xMy+NjoeGxkU
	 YVEXIerrui/pCOguIEVZFeNlz7qGMooio4dX3+tlEBu6E7J9n3ie105F7k1stYZZ3vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1v+OqAo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3450606A31C
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 23:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3450606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1v+OqAo
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6036798a12.0
        for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 15:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795995001; cv=none;
        d=google.com; s=arc-20260327;
        b=o4Ygd4KMl4Aow1wJ7WhdNWbO+fKVNjGBI4QaJk45seB+A5/3EBZZQWSwfPgvNduXel
         4sTNNQuXrrZkyUZ3owVXGgXVcBGQHs7lTVe2EFQi11S9S5X3NP/rVmBq2cCc75BVDUWb
         hmKAmHMJSQ0GAyzo5AvqOU/6bPLHZZFbRy6Z6oxuAU2tcADHZw4DlqnVP3mQUD4/yu+l
         +3FBBJwgQ/Q5nkdRDsTRr876MvWCOrKl9L+tlzz/tpvkSmvAY5zSyn5kBofR2XMEcUfq
         LsMQhnelbhiroirTdenbqa9dM3A1AKNqbajy5dpNwfwm4ucAEO16qOx/flBKxBt4cZz/
         ZjOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        fh=esGvZLqINUKvPhfVQ09XSVITgqv6ghqrLC48XNHMpgI=;
        b=AQNMdXcxv2JymYNALfi9ERXoiQ3lHhM7F6T9uieLDHjCVmvMi44OpeWVb1A51qZApR
         ZiyG7uG/7Kt84SEEhsZ7KKsUW9qRRZn5f11wbS5oQJ5lHsoLgO/g0dmIlVqmvFb3UR01
         84IQCniM01rwG8IAEq/iS4Ppy13kn9jBEaf+KGgJ/uDQG3cKAlC0rny95oRg0klpzZ0f
         7bQHxZDb/syfGf9Amg+3H4UvtWW8AVXFPl0jaIZs+jcu7jV3j6O0LJQHe7qivq6jy5kw
         yt3B/R53bOPsKf9m4n026ozrgd66O8puUQaD6y0+ZB0gFp+fap2fAw7FWUwwHevExraZ
         Q0fg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995001; x=1796599801; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=x1v+OqAoSC7ywAKztp9Ko3R8FTc4ho1b+/HHcrLLiJNScwkRaaKpJqxkSD2PWm9Az1
         yQbx7pSH1xJNmhL3HAt7A1kKzi4i6SdQOrj/V4JYKD1UAytmxo52HcJLXAiA2cBUwud9
         mOhf6L5guvq1hOR+mWQEwxAYN9qNSeFyuvrSGZmw6IyhN64FIXd2dtHiBya/qEXuudYG
         xkhqzmxJ+eRNUiKplZQo1YBWCDawnrniCYMFcVIZq77w0BOh300iGQEKNR8nZ4arlKX3
         ZSD347uvN02wHnR0rxzoTLt19bfkCqPG9GCY/mezFplkxeaWvXeTGXIHxop6gyscjBhl
         FASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995001; x=1796599801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=KAKYZJ6bHjpYqw3IUGSib0mlqV0YOPRcOW1GeONfsAvh7eSAtA3NhdCGjIxif3pazf
         eRI8cez5vGLpeHU02fp+CG+BUYjZmrNoE4AwC6AGMaSIDxKsi9ydpoMkAVNTOAdHz9FQ
         8uwoRODF1np8xKOztjKhzzQYkf2ZZY9zU4b4cCScoswIig0X3Q6pBwX3NzUFRNEw8WsC
         AIV1aiY9TdGWkDnM7nO5+3gprJ5a9hvN/TDTyLG1HkUmQbUde0lYUtLbjuZ+YusGZcn5
         DAVQplIzQBs5/AclT/4d+qLTQAWujLNh6RKACxtqRnuuu0aO5j793MopQQvU9drAcLLn
         yxqw==
X-Forwarded-Encrypted: i=1; AL+hErE7RMIkZipc/M5flJadGAUPQUFICsfZh414sqYLUff1qDVnAJBuoMz8BsfBjm4WX4V7y+0C3D+SliYWdw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+rYCqaYIDCrWexrbPt+kiZgwVkkTRGrQrUj2oBgtGE47VCbtxb
	fkv5/kjiN/aIiaPLv08zqvtuSqYaNACn3mW2j4TDV85VcXJUc6LIGtqSj9VREnfHr73abnscKRr
	eKKsUWCy5FwCoP8EjrXKcNuHjRIdQi3M=
X-Gm-Gg: AZFdTZcllPlr/0bsGrFNZwzz8yYY4oFpLcdHhEdB9ERsLUqiwc+VPxL2z65rEkAn/9Y
	LyLJOdAiACBvxJDASUfXa9QkH8gNDNsgkPaecuVDComlRgjJR0Esu2ZLoP7nJ7a/NSg8byPSxzC
	n4ZQEUDhNE/zdqHWqd8WEreIVoJ1TONFNEwIDzUh3HOSUQ4J7O+3kEtvdNgBZWpXBE/2EKM097g
	eRi4MjZVD4ztAluPrM15YHRcT8nouxZA2RmU1thsE468c/FUpryJNxUzcehiSdowh+PX7kA8AqH
	g8lOPwfn3kgykv07GQYXg18g/wq0pDeNVIX9WuyVbayseqR2G83fmpQ1svFVXOmVGXT5tzzmhNG
	6gtlAuq87fpXsReOlBNaOJoJxf1stSUVoJMUDLzQ2QU1+ahL6I2aL
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id
 98e67ed59e1d1-3b41c92eb40mr33738585a91.45.1795995001266; Sun, 29 Nov 2026
 15:30:01 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-4-pmazzini@gmail.com>
 <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
In-Reply-To: <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:29:06 +0000
X-Gm-Features: Aa3M54pi1yg-loozNxx8ThrV-hhdP2rvoQcAu6qc60Mg9aWbfdqQZjPkvGPYZyc
Message-ID: <CAAxh=jvRgZMXVNQXiYU7QtcwFKn5=KcnU6W0wgM1B1n39OHt5Q@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 3/3] arm64: dts: allwinner: a523: drop the PA
 GPIO interrupt
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 17:11, Andre Przywara wrote:
> I think that deserves a fixes tag.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interru=
pt")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 5:11=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The PA IRQ bank is not implemented, and the driver now numbers the IRQ
> > banks from PB. Drop its interrupt.
>
> "the driver" probably refers to the Linux driver, but DTs live in a
> different world, and are independent from any driver implementations, so
> this is not a good argument.
> The real reason is that the binding changed, to only count implemented
> banks, even though this is not explicitly stated there.
>
> > This reverts commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add
> > missing GPIO interrupt").
>
> I think that deserves a fixes tag. Backports are somewhat questionable
> for DT patches, but it helps for U-Boot, which would import tagged DT
> changes only.
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
>
> The change itself is fine:
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
> >   1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun55i-a523.dtsi
> > index 85ef492ffeae..fc4d714a96ea 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
> >               pio: pinctrl@2000000 {
> >                       compatible =3D "allwinner,sun55i-a523-pinctrl";
> >                       reg =3D <0x2000000 0x800>;
> > -                     interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> > -                                  <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> > +                     interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
>

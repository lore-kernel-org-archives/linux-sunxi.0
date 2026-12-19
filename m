Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713590;
	b=4SBp2m0MPvhWFjvDyMyEEZtR+U8N/PJCev5BRYAdNHeoJZbsMYj4p6Gd+UuY53+vKOwH
	 aFEpIKI2bCE0ImqBpl1whVndYV8lz5sskdTACNWBLP77hGm5ywWqFRcUWr+UevrKpkzFI
	 rILyPWZB4W3oOMP5Sva7rA7s2xE//TDk1pT0bh4iAAFHupv2L3QCLGVw8N3mPtPsLh1PJ
	 8G8pmZXEfqEyp2rJ/Wjh6sol2hpIFZXJ5U8glOUUdi0jdc/LJE3ef/i3f9tI4VsE1dHDh
	 5jvpLIjKFkx6Mtyb9GmBPmUCwfyGfP3eB+mGWTG4MQRTuQ2lp0E7+zRiYPtR23FmmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
	b=yyY1+SU4qL+vUuWPiHJ9fgcXn572cQAQTW+404idaa8mgWJdqv7IyHGOk9s37QpaYLLT
	 SkZ8KDG3YOmcsd+oXn5u+OlhIbXwIBqyvQYUIl3wK9Y50wLt9ij1F0Wj7RY4abt0aItSR
	 oUTW42d5fyxA/mcCNEaA02I6icGlmLD1Bp1MyGM6zHKSUIrIGJfxR9ctg2X72ZKjdztB3
	 USedgjjUZYHwdpRuPLQ0BLQgPEAs+Q3uytYKoFIk8ZL0rA2dN2XFqz6kAWPmZeSyIiV65
	 Nk1PLVycqM062bvNhhbi2SzYXfZO7ho8r5+FtyghTw417r6QMzD9JHQnWzDFrB+ba/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GizYqq3y;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B5B606A333
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B5B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GizYqq3y
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2252720f8f.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713588; x=1798318388; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
        b=GizYqq3y0PmrQF44Jwbp0FgaZozGokJ+aO8UwkYgmxoMq6Yjwov13aOgeBlVdBrLSA
         A19S71Tev8L6dSjbMg+t/OMvdQRoN9ynIgwbl+1IiHSMCxRxJXXZ6dB9ht/4bWpxCBC7
         AvquScd3o4bMin+sJTl/f2XJve3bhy4RzA6nEBc/QWx/thIFUAqVzpz8mf/wSg/HcEK7
         que6frV5dBt8RFRpaTWeBoOPrPMPE/7ayVey1WT/GVGE776qN9SLQ6/Vgy1JQiLzi/B+
         p3Q5+30nkNfHSUH1QLbNw9nD+0BH640JfPOkrnNpSOSo7JJSo61PdHnXSpT0kOfMNVjg
         m57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713588; x=1798318388;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
        b=ZhJonCvFIS4uArJeugKz4qEK1IELRkmHVtNF0tZ4o1Nwc7I9h9lByJAFzablvNBskI
         arNhOWaodeP8l/kVs53WHr7EJiOAT1UUARMlmbn2+mNRpNDb7Z8vbaPKa7UeAal0Bfa9
         UtuWLBzSJUNcaJacYn7NT+6Cs2F3C8eiI874+yaA37+XD/7cwvn9C+PCKR6q5oRvtNFc
         rkWN4SsNNrHRuvMx/t7vZOIQ/2dY8jc4gxWRDjwz1jC7vA+PRrh10tYbSAmZ3lL89OPO
         1b32KFygM78qJCF/1hxTlW7paGgyBk7KnSISWAA1Ftx6S+i23ao3E+oKpvxcuUZ4Loe4
         WLhQ==
X-Forwarded-Encrypted: i=1; AL+hErG/nbv/plL1g+7cWmdEhUCABK4jU1Tir91uMj9Q3Y5hOnt1dgY/Qu+aKCHJDjLci5CthC3ElCnHjFe/Ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uFX7nCr+Sn81WBeWk7lw5GYHA50a7vasvDmMaNO7xERT6jdndFJ
	hmR434AFc0btoiU8b0oAAICCPSNgP2jL0CEZUJX8kHbzt5V2NCAm2KYx
X-Gm-Gg: AZFdTZfjXW7S1a8WNdIXDwDmsEhUkTrHnzoQPvtf3E06tYGlurH2qNEU6yEenDMFKMq
	dA2qK7t+F77RnKoYoV/fzzM/y3jf92faXzmouYemr+ol7+MDfh4z2oE01k/idr0VJW+XwiqFU1U
	HRR3miEnITVtyWI/AQTFy+a95hs84tMGQ2LHR1sH1dfXCiGQ7X0d2JtBT/XpboJelE5SH8Nezuz
	hd0ck9R+GR84xfkMlCkr+6JcPb4oWfQhZxIsd6bWX84+n5fs++r6RJP5U29cGhWCTIaiceRkDVm
	DLfcTeSsGin56oNxdYAaldSnKc7M5qJUlJsIz9nVzlIiu1xAnYamMwruyaBwOP1F1H6d7XqXyPV
	S7WVP2wYHqJxz+vyxwNEAxIrDcJR5+NMNKkKJXSnk9PcjLyKDKpReQ9CMDtFTB4z3qyzs5/Sqm2
	Mnp69PzW4l5/ppvDQrEnO3hhZ7qU3P1NZd1QZccw9Hssf9Qei3TUFrM2uqOCNY4B4HmzQXNaR60
	7aVnprTCgtiOyu2DMop8Ie+Yq8eN4lAU7dHj2pqyXzUhkRNqgmEJ8d+IopoxTDsoj9pulMM37ag
	mqEpaZ9H+CeSFX9igv9khoZ841AL/1WEgXDtgiXM+55xY1dJ91uq1nm9ylR9h6607Bsqnqejrta
	ARZQa75YqzoZdgDs0bYOPnUY39oR5Lg==
X-Received: by 2002:a05:6000:40ce:b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4eee257b1b5mr4699746f8f.47.1797713588014;
        Sat, 19 Dec 2026 12:53:08 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeeeffdd1dsm5429169f8f.54.2026.12.19.12.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:53:06 -0800 (PST)
Message-ID: <6a3c122cfa7402bd468678cce678718693b77cd0.camel@gmail.com>
Subject: Re: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:53:06 +0100
In-Reply-To: <sashiko-outbox-279822@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-5-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279822@kernel.org>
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

On Sat, 2026-12-19 at 20:40 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: use generic audio-codec node name on
> =C2=A0 sun50i-a100
> --
>=20
> commit 619e620de220371cc9c06c7055021b0d0e10499a
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> arm64: dts: allwinner: a100: Add audio codec node
>=20
> This commit adds the audio codec node and a disabled simple-audio-card
> node linking its FIFO and analog DAIs to the sun50i-a100 devicetree.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun50i-a100.dtsi
> > index ba6020989ce97..6e62f2e8981cf 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
>=20
> [ ... ]
>=20
> > @@ -476,6 +490,21 @@ lradc: lradc@5070800 {
> > =C2=A0=C2=A0=09=09=09status =3D "disabled";
> > =C2=A0=C2=A0=09=09};
> > =C2=A0=20
> > +=09=09codec: codec@5096000 {
> > +=09=09=09compatible =3D "allwinner,sun50i-a100-codec";
>=20
> [Severity: Low]
> Should this node use the generic audio-codec@5096000 name instead of
> codec@5096000?=C2=A0 The Devicetree specification and DTS guidelines expe=
ct
> generic node names such as audio-codec, and keeping the codec label
> preserves all &codec phandle references.

will fix in v2

--=20
Alexander Sverdlin.

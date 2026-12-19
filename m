Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713557;
	b=onauRALLZwm0oLqIvU3hO51D/v0P1QO3/OHSsdcle9n/MxTUV3zqhE68CzU3hDC7Zc8w
	 iQAT3ozq9W1rQ37YAQupXJxGC3p9Bxd+QKH7/T1efkk3vqW+xd4A/GxLvIAH4kg1NcCF6
	 hVK22JLhShsd5WQdM5zc1vTlrCCANrosKW3zl/l93SAkBmCYiCbUcMbC400V9IjSsxKGJ
	 JH8Ghxkhur+AZFuw6em29RiqdopJzHgWZT8JteF+aIzPCE1aR0LlHN5Qe8klbInVBT27G
	 PEpbLXQ7FiqD8sK4GtamzBq2krlrhfFk5aX26ZHk2NzNXSzg2VsGY/cc3Ctwb892ZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
	b=wKmfonYPG1NB15K/aIkoF1AoLQt69VRjCQ9OMBRquPXiYHWn6OnmRG7TZqzRNPPujM7N
	 w/RYTHFjfk0hWAvow6J3kj9rMgU9il6QL9WE9L+bqRV4a+UCBEgLlWcZxbUuzT0Eg2lxr
	 YuYtqVR0gaiAh4nixFQzl2soMYFNQIqnGW1rWyzfe2wPrBJa+iaIZveS0mjjhMuXehp+z
	 HYAu2U9Q5NoEkReNQhWTtyryWeq9RR3juemnSdv0gAHJBP4wFs6EjCcGX0rTvXvX38pOF
	 7bRE8R22fKALc1Hzfi0CsnJs74PvALBvCd5KNIS0YnrtNJNFkLodjz09pK94C2soMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Exusiz6I;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAFE606A333
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Exusiz6I
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so19652725e9.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713555; x=1798318355; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=Exusiz6I3O0PwJI9KS3zhPX5QLi4Duc03NvQUAF7rf4glqApQ52j92iliy+Lz6FeTQ
         yaNsvwIwtmbfKOcHDqpSlp633QnxSjhwkdysVhRWrs9C3cpLIOMMFe/2zQ+Rb+nLHOlE
         hCsvi0kS8Fr+oOAYNzcJ9Xz7J7oTfj66DQ6pKIp33Nd5yjGS0Ix3BWFTlJ74yed0qwZp
         zyipQkI13kSm4iKgisQtdmCiZJS1vBLCLAjXHY97iSMBeT3RjwIb8uycUYvcXcvtg/pr
         MVBKyu1ETeFlz3oAUjQwF8xaOUzp9Btj/qIUjJNZxlPAj8BjZ3e4+YV972C08TfvuDs7
         +wmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713555; x=1798318355;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=1a+19Bd37KHmIpqxp2rl8zTkYtbdUEwZ2O2y19qUvz+kuXbFFXstqa9ZotCQ3RSHBv
         gGzPF6L95OsHjbOz7o/09q+6zVAyGECppeI4B/H01LhpUj+WCGh9GHdzonZ3GdHZpI7U
         a6SkS+q/XPj2Y0S6QhEmPo39ivmMWtpPvcqpQxOu+zCyWtWhuwIXB9DWetQw6RCPd9zq
         47rad0fOY0mnalrAsbe9KqVWryZRQ6RzR99hGGzO7VygHU9xqCIdnAIgwWRrmjDWr/ev
         ibGZzDUqA59mIY37+Ihd0nf1vkX6Mbyvvf/9P0BOjGbF/swLUO3YljHzsAylu1dtdbU/
         MsDg==
X-Forwarded-Encrypted: i=1; AL+hErGKkHS2LTpq6e0uYwYyLixpVohCF537TPZEpVpXHvWUE5x2tWz0bABVx5LhPqN0X7KStRNk90vtp61hbA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCGYHoTu9LsZJqvCTRCWoG1n3qWNMRI87JWA6xPAFG8kYlScWY
	CitWp2MJkWEMQk1PwzxjGoYlDWGIjU2RDsSdfYSuOu0bvUFSG0+JBrKQ
X-Gm-Gg: AZFdTZexrGPxGTSC2NRgy6yZvLqIAy96goLgoYcetbM1fdUB2zef6HwIkA8Qy14jLaQ
	uaYvq6i/qKPe0nVbMXTFlK7jzvtHIPx/4br6Aw+Cu1VB3iolbhIefD1NnmrrBdNWhvH5qa02ZP0
	gByJFk+aIQKt2bDaC5jS0vkjyCcJoaqBmsmXNeEt7AIMfkdUjJdd0ugnnBtdwFNgmJlTK2AuKyK
	WaxudnqxKY0jqd2fgef/NIGOYZm9Gy0o7lHcVPduHAWFptS0JyDJkMLkj/0SxZyTmlSWBcPrzWY
	s9kKp59NhjZWPWUYcVV/PtRBdFxuC4X4shnl5wY/e2CSkpVFU+tc+bT79kdFW0zjMrEJJOplcng
	WbvZDIwQYddSzrAB21Gc24PBwqHAwcoYUHR/vDj6EFv7EI3UQvJtiSD9qc9RzTR3oIqPNKOf/Ys
	bE0r7QKC/jbzSSXiyFC0A8tZ1zPVeUvAqrJV5KyQfdtHnEB4kmnHbA6ZJvbmwb2J5HgrxhMrNeJ
	4xF2I9moGigX8DBhcOP8ihElpYNTbQYuge9RK+Q303dbDoHOLmRJeqxkOZSLHF1xu0XJpCbAZEf
	Il8SM4PMJZtqlM9zmP87xkOTz2uhmIqGkV+nbPZzS8vuy9TPdBaASQuhDhqWDBd2jpjWMq4PoEJ
	cbAdxUY7RTxH0V2t42W9zWlHwBbXxpw==
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr52066425e9.14.1797713554935;
        Sat, 19 Dec 2026 12:52:34 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm37708705e9.15.2026.12.19.12.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:52:33 -0800 (PST)
Message-ID: <ddb09d6851304c73e5d5a0ffd7b85c3d60e47e85.camel@gmail.com>
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:52:32 +0100
In-Reply-To: <sashiko-outbox-279819@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279819@kernel.org>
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

On Sat, 2026-12-19 at 20:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: sound: interrupts ordered before clocks in
> =C2=A0 sun50i-a100-codec
> --
>=20
> commit e0328944dbca2bb26a9539bb72dc3f3df21f4dff
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> ASoC: dt-bindings: Add Allwinner A100 audio codec
>=20
> This patch adds the devicetree binding schema for the audio codec embedde=
d
> in the Allwinner A100 and A133 SoCs.
>=20
> > diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml
> > new file mode 100644
> > index 0000000000000..a4e0aa56a3eb5
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-cod=
ec.yaml
> > @@ -0,0 +1,125 @@
>=20
> [ ... ]
>=20
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun50i-a100-codec
> > +
> > +=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 interrupts:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 clocks:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Bus clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: DAC module clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: ADC module clock
> > +
> > +=C2=A0 clock-names:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: bus
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: dac
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: adc
>=20
> [Severity: Low]
> Should clocks and clock-names be listed before interrupts here, as well a=
s
> in the required list and the codec@5096000 example node?=C2=A0 The canoni=
cal
> property order across devicetree bindings places clocks and clock-names
> ahead of interrupts (compatible, reg, clocks, clock-names, interrupts).

will fix in v2

--=20
Alexander Sverdlin.

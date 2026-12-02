Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186664;
	b=H0m9M6Hp7Gpznc0S0p+at/8xSLw2N/UzMo6BmxhBOXm1U964pgTHPRPE0ZxD8OPENgHw
	 QXN1YIp0mAdVUoYBjyVqeoLhsZoz5ub+VsoBe9USVo1+t5MBVcGhErekH7KPDn4EQL+Sv
	 X5bJeM1m6QGcKRs5Y2g51TsPzkLKeMxeAAXbCY4tATizJgMPN1/poVmvjd6Blx6zs1xtQ
	 JShgjqzEX49Topae6l0WdS3M2ikiT1HTGMgjgs3i4oZCjF2Eb4ecQjRPmXviK4RwY/GOn
	 PYj0QUUpt6kfdXTYtLvxVS9wfNA511S3lgg3fniWHUH+2eTDmzDeARU9vVjavdwjSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186664;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cquonmVpOYDJLG/iCzPINP2po0R+FH4HNGYsHPdf5Co=;
	b=WkVfn/+9jg9EIlWsH9TIjXoLEhxM1iNwAT4o0+tSQyJDdlNM+EfV/CCxw3k9eJvpNz1g
	 MF8l/BdffSrNjWxlzumN7AentWV/nP9omwxpkd22SoiAt0BWlpc3wWApk22i70TNqcGLM
	 zbTUM7Za9N1d6mUuocbhQ+E4ql+UbeGMtqle6xrhHSzXpF7YqOnn/je+kv1lfKjjCqvfk
	 x7uRMMYDd5oqwHwar4aFPgDeTVYYAas6AhCcCQ+EnJRZOwQp+jXxu9f/UOV7+Ceq0hzUd
	 QfOwd3EJjTw3nhf/NuJTIysF4kF8jBJXJdwto0qnxWMYENQZdFRQHMiNrKmcenQ0GxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yip8WrVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555B5606A680
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 04:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yip8WrVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36C91F0089B
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 04:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186663;
	bh=cquonmVpOYDJLG/iCzPINP2po0R+FH4HNGYsHPdf5Co=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Yip8WrVSPkOGdR8oiVUh04FoVLBnIoOtQkk/8rD1aNndgk8tqp3+qolgAA6QlPORZ
	 kcOrjz604ax6DS9fN33Oy5NiXYWLqv4OsI/KpWfyRBnA4jMu2HikLk3lc2axIQFs2s
	 ZnDA9tKy8+KF75pM9Dtv/In8eQ64DaAl9lliLuQswnv/e4lEzBCbbL8c3uoGoVxw1S
	 +DLe7AbsfaYC8oa4rifq0uGL1i/OwlmT4pnBe7NlTYFKSZjGPc/zixHwsvx7FkT9mu
	 xDkNGZEAAz8iz7CoP02Mq5ESkzJC4f6Sn33C7aBP7Z7hi7Ra7vNVx7Jnih/CKCziX2
	 IrFh6V21FIu9g==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae85add4ceso93213731fa.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 20:44:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEga1qVBEMbtYsV8sgR3DanyEMap7j81p4zpj1RrQfhYcb6jwXaE4UIbug0liM0/bIgu4u/hfMw0zb1ig==@lists.linux.dev
X-Gm-Message-State: APuU4Z+C7u1nzkskw0u/EszAjrrfBzP/cZcGxlCqpCDnZumI8Ityx5JU
	mptN1VC9hiLq2/WGUsOG7JHsggErfvE6HB2+9F41zgS48ltJ22L3lHNmFov7vXcZRXOivmqz9Iy
	P9NWZrup/VCB1asKX1p7F1agE+715t7I=
X-Received: by 2002:a2e:a815:0:b0:3ac:e25f:3082 with SMTP id
 38308e7fff4ca-3ae7fa41d39mr105745171fa.23.1796186662448; Tue, 01 Dec 2026
 20:44:22 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129172027.2410-2-roberhu001@163.com> <quIurHd-R0WRtNR-ot2NWA@gmail.com>
 <7dafb1d5.14a.1a22ed84848.Coremail.roberhu001@163.com>
In-Reply-To: <7dafb1d5.14a.1a22ed84848.Coremail.roberhu001@163.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 2 Dec 2026 13:44:10 +0900
X-Gmail-Original-Message-ID: <CAGb2v65eGtnhNz8ssgJa4=QvyyU9P75uquKiP6dCrXiqX2n0dg@mail.gmail.com>
X-Gm-Features: Aa3M54qWdWBxqvX_GDi4ufPoBHc9QfSPLSE-mGl7-1EeUFyUfKHwKx9nBM7Sf28
Message-ID: <CAGb2v65eGtnhNz8ssgJa4=QvyyU9P75uquKiP6dCrXiqX2n0dg@mail.gmail.com>
Subject: Re: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
To: Rober Hu <roberhu001@163.com>
Cc: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:44=E2=80=AFAM Rober Hu <roberhu001@163.com> wrote:
>
> Hi Jernej,
>
> Thank you for taking the time to review this series.
>
> The MR-DHV3 V1.0 is a commercial embedded board manufactured and used in =
China (with "MR-DHV3_V1.0" printed on the PCB silkscreen).
> Because it is an OEM/B2B board distributed domestically in China rather t=
han sold on international English retail websites, it does not show up on G=
oogle search.
>
> For hardware verification, here are the exact onboard component markings =
from the physical PCB:
> - PCB Silkscreen: MR-DHV3_V1.0
> - SoC (U1): Allwinner V3s (R4054BB 2741) with 24MHz main crystal (Y1) and=
 32.768kHz RTC crystal (X1)
> - SPI NAND Flash (U6): Winbond 25N01GVZEIG (W25N01GV, 1Gbit / 128MB SPI N=
AND connected to SPI0)
> - Serial Console (J12): 3-pin header labeled RX0 / TX0 / GND (UART0)

Please include this information in the commit message.

ChenYu

> Since the mailing list rejects large image attachments, I did not attach =
the PCB photo directly, but I have a high-resolution close-up photo of the =
board showing
> U1 (Allwinner V3s), U6 (Winbond 25N01GVZEIG), and the "MR-DHV3_V1.0" silk=
screen. If needed, I can upload the photo to a public URL / linux-sunxi wik=
i, or
> send it to your email directly off-list, and add these hardware details i=
nto the v2 commit message.
>
> Best regards,
> Zunyi Hu
>
>
> At 2026-12-01 02:38:04, "Jernej =C5=A0krabec" <jernej.skrabec@gmail.com> =
wrote:
> >Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =
=C4=8Das je Zunyi Hu napisal(a):
> >> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> >> compatible string.
> >
> >Before going into review, where can I find any info regarding this
> >board? Google doesn't find anything.
> >
> >Best regards,
> >Jernej
> >
> >>
> >> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> >> ---
> >>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
> >>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
> >>  2 files changed, 7 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Docume=
ntation/devicetree/bindings/arm/sunxi.yaml
> >> index 28437c47ac01..f91c7f6159f0 100644
> >> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> >> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> >> @@ -579,6 +579,11 @@ properties:
> >>            - const: allwinner,mk808c
> >>            - const: allwinner,sun7i-a20
> >>
> >> +      - description: MR-DHV3 V1.0
> >> +        items:
> >> +          - const: ailian,mr-dhv3
> >> +          - const: allwinner,sun8i-v3s
> >> +
> >>        - description: MSI Primo81 Tablet
> >>          items:
> >>            - const: msi,primo81
> >> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/=
Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> index 5471a06f93f1..80315fd860b9 100644
> >> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> @@ -76,6 +76,8 @@ patternProperties:
> >>      description: Aeroflex Gaisler AB
> >>    "^aesop,.*":
> >>      description: AESOP Embedded Forum
> >> +  "^ailian,.*":
> >> +    description: AiLian
> >>    "^airoha,.*":
> >>      description: Airoha
> >>    "^al,.*":
> >>
> >
> >
> >

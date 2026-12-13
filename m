Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198908;
	b=ve0zAagvi6SkphwxEEHSfL7CHemwYfur9PHR5e2nQFBoHQabVF1MFEFTijfVhHTKaQ4H
	 KFzOLFtDs+FQNjCGuOCaGDssgnM6rgbxpJnUgHDQKsJrdH/Am23drtQsOyLC0RH+cca0v
	 0SQkEQOP/JK6c27EeIxD4BWDWuKHdUyTMb4PKmJUq1VjJ6mXBo4jfwwWXJGR/zLZ9eNoT
	 jXuTo5qxoAvp9irAzISXcc37EAjUc1yYQpgT5RXnugf1uHFwpTMFdX4A1hkeH5x9bsdMT
	 iwkponl7P/rMb45msJIxH0JHHOSfBqwRsgLs5EXSsCuDFDlPGK47JAZqnYqqevknReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WcCUKWrwJJHppcQ2YKHYukUTbkaqJLlelMyE9FnAdjM=;
	b=AKqU8yazswMlHbRoN8/4yOCT5qvb+8u30FOxXeH8Hs1TG0byOj+RBgfKqabzM63tNGq3
	 1g0yXIspFTenTBjwj3C7Ou+FG/vsFCr2RF+2xDKQBVmww40IxZGsBfZRBleeW5tQWmOEZ
	 NKdMW19Od6ZSgNm4VC1hZRc6biXNwi0uwn99e+MsDwfZ+RGah6sy/bN0lXis9QRGx7/rC
	 bA5k+AlPIDvvzhKXekyGQVtMLG4UujZCCvxP4h/2rfO3D1a+3MGg8YRF+2utotGTRA98f
	 crJWX7vEChgCaHN5eAF8iarf4R4f/j69TfX6k7mQrR4UKfBF0rTOghT884Yk3AoF1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npTc+0dw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F486606A327;
	Sun, 13 Dec 2026 21:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npTc+0dw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97AE01F00936;
	Sun, 13 Dec 2026 21:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198907;
	bh=WcCUKWrwJJHppcQ2YKHYukUTbkaqJLlelMyE9FnAdjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=npTc+0dwWgrvCrBHvhOipPw4wlCIW6hDSUQb7B7ognX/9P22CqxRoiYw+MFpofNAx
	 rR9dPPOjskBHfjhEUCdhNWs90wWaFRtPJBl4DcvWMXOQBg2XNshi0OsvA7/0YwHtyh
	 Di1yAosRa+QoCuegGzykj6bf4VbL+yGLX5q8RgwkrE59XZd+TfCBP3qqUtgVM3kgJB
	 FC3QU5t529JcAdjPD9txIJDObPFdIxwazKq60s1IRChdKwKi9JkOa0q1OS02Kd/mW5
	 tjTCsA9aERHtIcR5AKjxphLHOqLn40ZJS55EAWiLAiOK95F+SMsKsEgFg9Q18Kh5JS
	 TXEUqmC2Vqw6g==
Message-ID: <sashiko-outbox-267331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-k5c-dt-v1-v4-2-9405dbdd8940@gmail.com>
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
 <20261213-k5c-dt-v1-v4-2-9405dbdd8940@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:55:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: arm: sunxi: sun50i-a133 compatible breaks
  CPUFreq on KickPi K5C
--

commit 78372cb249637e0e9abc94a4cfb2e8a45472943f
Author: Rajan Yadav <rajanyadav0307@gmail.com>

dt-bindings: arm: sunxi: Add KickPi K5C

This commit adds the KickPi K5C board compatible entry to the Allwinner
platforms device tree binding schema.

> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01b..01a21df69b6e5 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -405,6 +405,11 @@ properties:
>            - const: jesurun,q5
>            - const: allwinner,sun4i-a10
> =20
> +      - description: KickPi K5C
> +        items:
> +          - const: kickpi,k5c
> +          - const: allwinner,sun50i-a133

[Severity: Medium]
Does omitting an allwinner,sun50i-a100 fallback here prevent cpufreq from
initializing on the KickPi K5C?

Neither sun50i_cpufreq_match_list in drivers/cpufreq/sun50i-cpufreq-nvmem.c
nor blocklist in drivers/cpufreq/cpufreq-dt-platdev.c lists
allwinner,sun50i-a133; both match allwinner,sun50i-a100 instead.

Without a match, sun50i_cpufreq_init() returns -ENODEV without setting the
speed-bin property name, so cpufreq_dt_platdev_init() registers generic
cpufreq-dt.

Because sun50i-a100-cpu-opp.dtsi only defines opp-microvolt-speed0/1/2
properties, opp_parse_microvolt() then fails with -EINVAL and CPU frequency
scaling does not initialize.

Either adding allwinner,sun50i-a100 as a fallback compatible or adding
allwinner,sun50i-a133 to both cpufreq match tables would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-k5c-dt-v1-=
v4-0-9405dbdd8940@gmail.com?part=3D2

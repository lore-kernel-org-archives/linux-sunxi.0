Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063887;
	b=TBx8vTt2p4BWXOhHeKM8Kdh5gNSzaRz2bPz6l7ZJF99ukmmj29OTqlLTr0RvDDnDahTj
	 5hrAlodQ1K5kiHeaeVs8mYN4RwJEwZwep7H4FtXuYR2y/EngGBOhuH1mICzamaDu4e+lN
	 7pekNeuShcUfDIG/fxIPcIxVpx1nCrtxUgcuPoo+Yz1iDsvcOagVA3ZRvTf0VAAMHS2Vs
	 7y/sqri6hcJbswCt0VCG3hg+BlVIMygHvjfTarLJSxpbGa8N+qTJPCnxOX+hlpyBBVGRo
	 v+BgKhZVjapkK4/N+ckrxuVsp9u8+aqVLwSKa6kjs6cO/jlpPaF4UnKZ2sHxcwcVmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
	b=0CJoHqZgphqzVU4hin/a+iYtF9Sua3O1viq82dAx06cF49t4/DvwS2Mtxrs1F3IeeJn/
	 HLmP0D/aJl4u65lsQk/Ctc4ZrhiH/Yqg9O0w1MlzS6NYIeHxOvzsyir+m4rhT0il4153v
	 UwPjip91+w1xI4F2hs1AXkgYpsymZa3+X5QJuMMyslDGKNfJhCGqKhA253PRDX/odJPKa
	 vGyX0FS0PPa2bKWhDUt/BeUOW1NsMcybtgh7oHtab6YFf40n6Vfwqr5/BeaVJrbEIq5US
	 Zcu6nzim+NCsulGueHXUlxSs0xTuL0fJcS21TgEizwCj5X095A3S2F+fegdB3RsqE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPz0tHXr;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD63606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 18:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD63606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPz0tHXr
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb549so659320f8f.1
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 10:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063885; x=1796668685; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=OPz0tHXrKl08mSSDpEdqoi8JnrImHLVbVJzrttE9u+LxFchr1HXTNafBr6/5exgagA
         tz4gcrH48SB6yXYKZomvFnywc2ETUcwPiubSzxF30d0/xgDjnbvT8ncNeIQ2YCYu1hyq
         Qa2zJRJ4vVsBzQPgREVhtYGhhmTSd8FSNrB2OXEg2DxOTzQIlEIyM6a1duliW6tQGHi7
         oQPzSVARddqu63iUiM4+2j5t67/Aid3kYIdEs5M5P79DHD1EUYbdvnWRJWxpVVK5CZs+
         +Ewydg4H0onYVrtxesPZ0rUI3zOVrJAVYgSBN8NuJWXM0i2xwLp5JV03N6v9JSJbOPvr
         Ycwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063885; x=1796668685;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=tnpYNAfhUth6Q0h8EJObn0PewCfCmRPaiprU7+YMFLdtQJBNb1H7hq0cUDSWklxFdl
         HuA6bB2a+s8611soPe7q9NDjYlrfboYnHrBD9he6/To4qsIAu9AaKpUpR5900v3Vh2SR
         py4RdoeBkoh8DJFFKES/ZvK8u663tH1Ggi/FU1Q/E9E9bL4TGume5MwE4pZiIxdtfIyY
         XODB3AItmajvEAGKVs2RszqSBrTV9OAidWqyhsxGtLox0+fyypwyJH7mkzagMuUUYC4B
         5NpDrnIurPxaKoPxzB0NG8nYZ6AUD72HzutPKNMKc9zI+IWb6NglpSnTyB4zuMhsx9qx
         Besw==
X-Forwarded-Encrypted: i=1; AL+hErGI//Q1ynHGEKhWdLXoaibjnscf7mXBUzK5TRbVc1SSlj3gY7h2LuJs0jfreVoWOADJ8ETEjoyEWO1ZiQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/YQ4UU0mPQqcm1/rHZpxRtGcHwpxg2RLgKrjm55eZT6c3bXd/J
	MvGnf87YYXW0MguvCb0jcGy5pKUxamdG7IzXgAIRXywTw9sVKONWZQ5l
X-Gm-Gg: AZFdTZfwg9sD0BM+EWSArBgFtibfZBEJaEamsDX4uoLqk2V4jOv6PtiBAaTqMSWS3xi
	T/ez0xjJLl2u65gNCI4Br9Gom9l5h2b0uYEyBKNlXgmeMs8rrGxDCnrolazbgpCfRQJcFjHR4g0
	PoDw1yDOm0aux1HLYTgUhU5bnIhk0JDcfAhPMqQCw2IF51JkHuct481kqL50je6Y37gOzYEGAM9
	ydb1zFFT4MdvZccKrWxfhZK/Dy3jWGOKuSAOvHTIb3u2vHVgerfqEVHnvHm091NCxrkEfnZ/n2L
	DIfYmhWDgtNAFTXSBBzef0INYVsL7UUVuVQVafPywHsrWb7f14ITCWr/dd1kB/6lqCRRjdWnJpB
	r78bWemvny25USrUhLWHXAJtDHeozQqQwr5Pe9dKgqr9Iu/DIADWql65U8A30tsLCnTQ9lrLmlX
	5e1iO7YX1wms7RDfbgMm6OBlGL5l6FQdeUcidqtuWGLLdPIS4GfUSPdxLeTUoU1VlD0MKMD32i2
	ltwusmhzNZ8fxL7NZIbwwBslUN87SWLQG5ozF6KVigEJGxM+qIhwWW7TaHPRkivDxkU+iAuguVm
	hKTyXWD06LBYtDVbfrreU+TWJPtcsqPl30TeLXt1J/P38IQWIQbToFOYmqsbASlIR+mG8ioFmfH
	yxZH+tEGdFEIBOvMuh2LE5BEPH6BKt3yH984VoDzowGZWFyNSwQ1eultS+fobB6WEYS4oVzzOLl
	Z6Xe6rT9ijmnqcHhoIKHhb763GlgOmDVqbXt0KAK+yn5ZXf/GIjiZjsXx4JEQOuJXzRgWcrtzna
	FnbZp/pBAyuJ7wM28GqwMF3wRp97exMbDwFzjf6j46lFe1XQpa5JvNCG0AFOX8=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id ffacd0b85a97d-4b98ac3f6d5mr36193133f8f.48.1796063885441;
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm63260587f8f.47.2026.11.30.10.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Zunyi Hu <roberhu001@163.com>, Zunyi Hu <roberhu001@163.com>
Subject: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Mon, 30 Nov 2026 19:38:04 +0100
Message-ID: <quIurHd-R0WRtNR-ot2NWA@gmail.com>
In-Reply-To: <20261129172027.2410-2-roberhu001@163.com>
References: <20261129172027.2410-2-roberhu001@163.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =C4=
=8Das je Zunyi Hu napisal(a):
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.

Before going into review, where can I find any info regarding this
board? Google doesn't find anything.

Best regards,
Jernej

>=20
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
> =20
> +      - description: MR-DHV3 V1.0
> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian
>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":
>=20





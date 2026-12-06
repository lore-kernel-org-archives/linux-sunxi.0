Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525792;
	b=VTkfxOEkVnisQm2wSb8yADqDLP3lm7EeqHH9F+9f/KOATdqPfaYx/liWOwkcX3w+fM/z
	 zUsrkUyENv9SoDnfpo0pRR2x81RWB8O0zLXv9pK2F0JI9+Fz0yYolLwvkVH+/YNhPN7TG
	 G/vou7aT/TXoKnc1pcH9uT6b6TIjoicA3/j9FE/EaUyncVKhqOPrOKxmIEsJgrZMg+O8l
	 MD0i9vKdKOlRT1nTOZOOLIO9uAWNMnl2ZTuUtQ9hpI4UORCK7wEJ0YwaJvd3LfOCC1C+Q
	 JuFzjPPC7/c1Bv8pteTsj3U3OXJHzobcATPG79iWaP4sq0ObslNDAAuEhMYQqocHFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bMJniR73fwufE2qFC2xYtO0gtrHb2NSu2AG2Xi03Tnk=;
	b=DugoKRWUg49gZr9w7e3B+mDgGGt22n1UOjTpchzabHMWkeVrU41HwgRtq3hxXKO0+PT/
	 o0qUQeaim783bsC124BAEORSrEFHB1Q+Mws006Bm/jBIuDw92L0gX3MMV2hYyDDRvQttS
	 0wFghfpW0J7E9h6Jc3gBxajv1pokxC6iJ0BW0cxfeUd61VZdHRUw28dfPzFBWvMEJMJMq
	 BDnAEMNYKzbZdDxusYym38vTl2UEjJhwSZykpULADdq1C5qZ6X6F2u1Q+Y/vREvLWv2yX
	 7EJNVGcQNMhDhU5Olo2IpTbMkMJsB6d6UnidIhIYqrZnVXHducfWWTINUmxD2SlT/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rbl0bPho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D24606A31F;
	Sun,  6 Dec 2026 02:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rbl0bPho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34E51F0093B;
	Sun,  6 Dec 2026 02:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525792;
	bh=bMJniR73fwufE2qFC2xYtO0gtrHb2NSu2AG2Xi03Tnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rbl0bPhokqd99PYPsUGHJJuh7Yvvu8O/ZJZVIRX4E8EQM57rAHEV4CFXDoghmjaNs
	 PfUfhZFecsW17vBDYxpqdB9wUgAclWMYf51DqdHR5eG3Dp9MCnItiNwkMG/8goiQMC
	 Y2sNTmhm0096IX7Dy9Kr+GTiMH5kDB2avIAWSuC8NtBKAJMXm0CKgiWKMcAZG/TJZb
	 J0MYeTHgxLjsGRtd4GaSWczVNssssPZHvL/SKKCmUcibqtMdzneNEPaxQjCwQ8f5Du
	 bMU6dYOmV5plrJYOgD5oBPpgfkSk9uad4yAy0yQqlC7gofm94RMPktMRTE/d5dEbo0
	 zA48NmzJ09W7Q==
Message-ID: <sashiko-outbox-252093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3
 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zunyi Hu" <roberhu001@163.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206024746.6838-1-roberhu001@163.com>
References: <20261206024158.31959-1-roberhu001@163.com>
 <20261206024746.6838-1-roberhu001@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:56:31 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: vendor-prefixes: ailian entry lacks vendor
  identification
- [Low] dt-bindings: vendor-prefixes change combined into arm: sunxi
  commit
--

commit c03ea9aa60ed8d98cb361c8abdac1948279a24de
Author: Zunyi Hu <roberhu001@163.com>

dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board

This commit adds the ailian vendor prefix and documents the compatible
string for the MR-DHV3 V1.0 Allwinner V3s board.

> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01b..f91c7f6159f03 100644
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
> index 5471a06f93f10..80315fd860b9a 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml

[Severity: Low]
Should the vendor-prefixes.yaml addition be split into a separate
"dt-bindings: vendor-prefixes:" commit preceding the sunxi binding?

The global vendor prefix registry and the Allwinner board bindings are
maintained separately, and combining both under an arm: sunxi: subject
omits the vendor-prefixes change from the commit scope.

> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian
>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":

[Severity: Low]
Could this entry and the commit message provide more identification for
AiLian?  The description only gives the short name "AiLian" without a full
company or organization name, and the commit message does not include a
reference link or explain how AiLian relates to the "MR-DHV3_V1.0" board.

Because vendor prefixes are permanent global ABI, identifying the hardware
manufacturer helps maintainers verify that the prefix belongs to a real,
non-colliding vendor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206024158.3195=
9-1-roberhu001@163.com?part=3D1

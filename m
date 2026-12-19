Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712724;
	b=grXRtwwD5IQYT7tk1UbaUan2iLK9T3QdducT5JU5JfQiTmCjyBp+BH5jQy7WjwmWOqzr
	 POkJG+kMn8whxDdeAonUhxMnriVBD0dlF0g78LMSnVVnhBm2Rwp9TsGPfjn46h4KZ/Vmy
	 GyeOTUjk68cLqXU4kBL9zoEZSEQiUwGb4M4yElV+OCsAuiQtxLoLLWe72GrEzpFPEamus
	 0ocB6pw8ZPDBOS4ls1vMZvTjjXDzjGeNlsOi7g+I7IY0qU7kef/c45BNpSV9QaWVx8Vx7
	 8ljPwrUrRNM6SgHG1dlMrAPsCddV4jMto+2xZfcPyURoNOS8vqBAxIjQIeWU4U+ryKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qo3/aVhveoQh9s7Q7yhKYmQ0wXg+VL/L21sI8lIX5r8=;
	b=BxK1JhlAwPIlKf/s747A/yrsTFpDQ5rGGSNrM40mrHjzqCQFP9OchF3WQk/T3GHZ5Kfa
	 p27wWSFEyUZkvuMCGOI08ynm6m/uGoPLqkE6P12WAyYbh8rajB2xfDJhB9Qeixlevb9lu
	 zfuslQ2OxQM0qiy7NHL0nfbcQYl4Bc9IH8Ftjim8v2OWmHlPN2ae5WR/MB8UF6PTkMjAI
	 3WCuZMd0DPpVyhtJ4axKCEICNaxVwa0f2Sijd1mjqVg4Ez90y+feU+6YFisijecsvbaRl
	 tmdj3REt/hqZeBOcMy7wLetgsl5nNuaRyL1Xd5/KkqPZOAULVhhdOklrTAj6acGcRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCULrNWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6361B606A32F;
	Sat, 19 Dec 2026 20:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCULrNWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07B391F000DA;
	Sat, 19 Dec 2026 20:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712724;
	bh=Qo3/aVhveoQh9s7Q7yhKYmQ0wXg+VL/L21sI8lIX5r8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YCULrNWZmb1fetegHjcIF2XEUyUI1uPiDjaz/TSac/fu+UF8PhxurgaTpf2nyQkvJ
	 KwK7E8mMuETkWdNUY+jzZN0wqnVd7iJB1PzeT89E3oDVtodAXgrGoIASKSdm3LzNDv
	 ZfIAzXLwgUprHx7fCzaASxk5ZkcV+oLGvcgqW8YoKj6rYb0meDyGMCKTPYUZhGe1Kr
	 T8Dnw9lqKMpftbIKN3Vc9XfCL1h2sw6Vy0ynjZoBTJdZfG1BIupOg6xkq8IoUxSz2D
	 kkt1KPm8btpmX4bQ7pUTY07MircytvTJDODjjMDtU3swhox+Tj50y6WpAZWSlJAm9+
	 ziZqL4oyOK4bg==
Message-ID: <sashiko-outbox-279819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Sverdlin" <alexander.sverdlin@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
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
Date: Sat, 19 Dec 2026 20:38:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sound: interrupts ordered before clocks in
  sun50i-a100-codec
--

commit e0328944dbca2bb26a9539bb72dc3f3df21f4dff
Author: Alexander Sverdlin <alex@sverdlin.org>

ASoC: dt-bindings: Add Allwinner A100 audio codec

This patch adds the devicetree binding schema for the audio codec embedded
in the Allwinner A100 and A133 SoCs.

> diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a10=
0-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a10=
0-codec.yaml
> new file mode 100644
> index 0000000000000..a4e0aa56a3eb5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec=
.yaml
> @@ -0,0 +1,125 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: allwinner,sun50i-a100-codec
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Bus clock
> +      - description: DAC module clock
> +      - description: ADC module clock
> +
> +  clock-names:
> +    items:
> +      - const: bus
> +      - const: dac
> +      - const: adc

[Severity: Low]
Should clocks and clock-names be listed before interrupts here, as well as
in the required list and the codec@5096000 example node?  The canonical
property order across devicetree bindings places clocks and clock-names
ahead of interrupts (compatible, reg, clocks, clock-names, interrupts).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219203215.3432=
85-1-alexander.sverdlin@gmail.com?part=3D1

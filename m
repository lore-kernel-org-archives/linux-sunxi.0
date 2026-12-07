Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670481;
	b=N3pX/4zYO0gthO6sTw0VpnwjMnPiDfyQ/kSc2VUjyq7PzUUF0IYpfqB+lfELZj9HQaXQ
	 cBFiDDR3nStiEc0vM1JeRN4ThfJMzlnUY+u5WoEKsSvuOU5ulCorv4/3k1htIsN2OEMpv
	 gZYu8v2uzVs/JKhXQ715m/qNzo4vlkjQmqEfRpctVMJAVVoHkXYPhlaJXE7pW9iQjdKAs
	 CJWAbpSFPDsNmQYnOXvy5EX0e6KWOOhMi6MViMPCqYzMWqwBDQdQScN7OFB8ro+9GC5I1
	 nJLHWfzkqVdLyR7jOctzOuUJus6SUFLkbSjNOeTEB310Dfd96FGxIDp5k7q3wajmtXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B+10zirDQp0GUlrXNOBQ51ulzQ+8dwh6Ys/J8n4YE14=;
	b=QpsWPXXwJnWxz5r25YLdM7AvoUBZY0riG9YH8cUAhi7q349P2fSK4x02L28EPpVfZYuL
	 oQj7eZuN/szdg9LVIfxc5IESNxKzLR2+d//faakYoSxtYhJKIO2XoYCbrnYHLM70sFvNJ
	 XLGcwNQzNOXzNfjBS39tVSavpodt1pUqv7nPIHDc28E40Rja2CwFfgaxXjrIcqiqyqzGO
	 whPOH75+/VgFoiK+pizmQU3r0U8IQ+6uBMg95T3yYs49C24SgWoq01OcsKftwEeTwulIf
	 ASePjNQr3gmUOE/EibI2IXh1aBSUsAYOkPjOdUip+qXcFLjBZ/7fH/GH1lbpb9fSfxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AsSpYEy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F6B606A31D;
	Mon,  7 Dec 2026 19:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsSpYEy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFEB1F0093B;
	Mon,  7 Dec 2026 19:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670480;
	bh=B+10zirDQp0GUlrXNOBQ51ulzQ+8dwh6Ys/J8n4YE14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsSpYEy/2ryBvo9oyAx909InntnnWhMS/CcqgyyKkygFVrDbqUkXquCVyW2nXL3y0
	 5mpLrLTHpb0cgnZoY6GNBofkFQUkbTp58SOTBUEHwsG97/s+W2Mb0ISVy+fh7owQ3u
	 6lAedBu/fh3cCLCk0Bkhkb2YF+0rShtAKWaq/2e8FegMvlQMAmDnJn60b9/leTzaFz
	 cOp+ZvA1lEbnNhKciW8LwMV9EFO5Oi8m1f7gjdvMiE8HmpHXz3BFy/uCp7/mIReCZw
	 bwiQ1sYbB3I1WQSgwyXrrcI082RYJlv71QFPPSAa3NFoM0ejELoSnlZChIXb5rjF8+
	 zCFNhOj9Z5YhQ==
Date: Mon, 7 Dec 2026 13:07:58 -0600
From: Rob Herring <robh@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
	mripard@kernel.org, maarten.lankhorst@linux.intel.com,
	tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
	p.zabel@pengutronix.de, krzk+dt@kernel.org, conor+dt@kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/11] dt-bindings: display: Add H616 display engine
 compatibles
Message-ID: <20261207190758.GA2470288-robh@kernel.org>
References: <20261126214433.3562326-1-jernej.skrabec@gmail.com>
 <20261126214433.3562326-3-jernej.skrabec@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126214433.3562326-3-jernej.skrabec@gmail.com>

On Thu, Nov 26, 2026 at 10:44:24PM +0100, Jernej Skrabec wrote:
> Allwinner H616 contains a display engine 3.3. It features two mixers and
> four TCONs (2x LCD, 2x TV). Supported outputs are LCD, LVDS, HDMI and
> CVBS.
> 
> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> ---
>  .../bus/allwinner,sun50i-a64-de2.yaml         | 20 ++++++++++-
>  .../allwinner,sun4i-a10-display-engine.yaml   |  4 ++-
>  .../display/allwinner,sun4i-a10-tcon.yaml     |  7 ++++
>  .../display/allwinner,sun8i-a83t-dw-hdmi.yaml |  4 +++
>  .../allwinner,sun8i-a83t-hdmi-phy.yaml        |  1 +
>  .../display/allwinner,sun8i-r40-tcon-top.yaml | 33 +++++++++++++++++++
>  6 files changed, 67 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml b/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml
> index 232252e8825e..18ec57448edd 100644
> --- a/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml
> +++ b/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml
> @@ -26,6 +26,9 @@ properties:
>        - items:
>            - const: allwinner,sun50i-h6-de3
>            - const: allwinner,sun50i-a64-de2
> +      - items:
> +          - const: allwinner,sun50i-h616-de33
> +          - const: allwinner,sun50i-a64-de2
>  
>    reg:
>      maxItems: 1
> @@ -49,11 +52,26 @@ patternProperties:
>      additionalProperties: true
>      properties:
>        reg:
> -        maxItems: 1
> +        minItems: 1
> +        maxItems: 2

This should just be dropped because the schema for the node should 
define how many items.

>      required:
>        - reg

This actually needs 'compatible' as required so we can be sure a schema 
is applied for it (or we get an undocumented compatible warning).

>  
> +allOf:
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: allwinner,sun50i-h616-de33
> +    then:
> +      patternProperties:
> +        "@[0-9a-f]+$":
> +          properties:
> +            reg:
> +              maxItems: 1

And then this if/then isn't needed.

Rob

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938915;
	b=xKsUOdpdVJ9ya83YZHoHNW7aC38mXQm++dvMhPNzEkA2+1DG08IjkMILIiiWvpSL+siV
	 i7Ux+uEezSLDEuEwdLzpsTv7KV/MQC08vZUcoLTBhKS+BVNzzH6r9B3jUL8mFqMTboa1v
	 ndzSkIKX7q95aW1PlPLk6XiJj8Q9/AHi4zjQ58077lEIvcQlZusClIQI9o4syrDeq7M+j
	 kaTmQ7Y/7NDbEJCKJk+xk5VI8mMPex95GvJesUgmsFYOJopenKDtGwY6lCt5IlCy9MZN1
	 JtvrgtNHmBKX84WsOb8mxOJZrITthl2bTyjM2vt9I8Z092Ve9sTn5H+6BLgv4Lh7lfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xAOQO7B95Yo1xdFa4X557sC6+fDkRw00al6iRanj/AA=;
	b=WPjJDxpqoluezzjm8YtNe2gz4I8wDFmW+uPvTSofY8s6DcHOCzbJIKeBgYvOATd/BTg3
	 aBe1ZdDcB0/YnQL+XU8zgnS9Y9v/XPlUaGoZoOdFVSyQ7oijBNacFW0zggewfhEMuvtbn
	 Ljbyxu9fW80RKxeTdZDV9uPPSOUb34XxaU5j6s8qzxwF3gGmwsDSaQiig3RFlx0P5zbTe
	 B7ii3vY1aJMu+ABkJIJAn0XF/zXWMQPDD9YlyXeI++YsPqVTkHQrN37EZpCYkAl4GglzL
	 xdOLm9Bpbc7GSnCrm4sqp5AxDttdwrqVA8Ai7Y3C21Eues31XABXoAKY2v7SIF3W0xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll0CD5A3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC588606A31A;
	Tue, 22 Dec 2026 11:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll0CD5A3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00AA61F000DA;
	Tue, 22 Dec 2026 11:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938914;
	bh=xAOQO7B95Yo1xdFa4X557sC6+fDkRw00al6iRanj/AA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ll0CD5A37xtfSkFgJ7vjj5FDYC3qQZRZS/hgPzabtlbX9CHnQ8Z71sWxZDy8b4PnQ
	 rAK1mkWwJUsOLc6fF/64AfkiYspttd9jq33oh3ktT9tSMrCrYbpOwkLjNWPKxwP2ld
	 s6aLQuEO1iwFOf4Exvw2HZRvId4haHLKAu8FOSOfF/TryfJQhhcnV0bo7R8f7tJKg4
	 x3asvTgMIgwpSq+4+WvQVfoKb+2GFk8Ye8P9CJ7KZjUA0Xy6Le7YjdisClqlht26xG
	 AR87ZYN9w5vD1bHaM10Dbt1GJ7fZPTBZC5cQ/aARB0HMQvNwWno2dzPCywomTXWPs+
	 EtHAV0zLC52mg==
Date: Tue, 22 Dec 2026 12:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Message-ID: <20261222-huge-tidy-chinchilla-9d4c6d@quoll>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-2-alexander.sverdlin@gmail.com>

On Sat, Dec 19, 2026 at 09:32:04PM +0100, Alexander Sverdlin wrote:
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sun50i-a100-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/sun50i-a100-ccu.h>
> +
> +    codec: codec@5096000 {
> +        compatible = "allwinner,sun50i-a100-codec";
> +        reg = <0x05096000 0x330>;
> +        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
> +                 <&ccu CLK_AUDIO_DAC>,
> +                 <&ccu CLK_AUDIO_ADC>;
> +        clock-names = "bus", "dac", "adc";
> +        resets = <&ccu RST_BUS_AUDIO_CODEC>;
> +        dmas = <&dma 7>, <&dma 7>;
> +        dma-names = "rx", "tx";
> +        #sound-dai-cells = <1>;
> +        avcc-supply = <&reg_aldo1>;
> +        cpvin-supply = <&reg_eldo1>;
> +    };
> +
> +    sound {
> +        compatible = "simple-audio-card";

Drop node, not relevant here.

Best regards,
Krzysztof


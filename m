Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889475;
	b=MwzM2hvA59gkNVtgbvCrXa6ht+Canhpupm9VGHTsTdfDZKPQCj3bz6JHbTY5zaIrx0S8
	 jqvqlBQ7R1BfkOuGYO6/kzj8LVvDe2t7UEaH/5JXXetrdmupkfmQeScBEdHUXsBdGXPSG
	 NtNEFRloyL9eKiOWo1uICLQsrmFX3svM0rM2nDKelMyuzessMqgORPV+r1e3FLTqVLVD3
	 9v+LwRrps9uW/63O0tlZxEBryiIxuezyFelxbMRCoP5NaXLGeftXDhpK3kXTiOeqzFEIW
	 UaAAFcMp1w1k/SZyjkyFMOuUF6PsjmRdGRd1PvnvXgaS5bW6Oly9vrKgYeg9W8epUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889475;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=c7c7c9IHPtF+J2iujnZmm8br01sD4eInusWeXxjW4TM=;
	b=agkF28HnpT0RuIBI8KzMYb8RqZ4DeLvDUDKjN0wtGaJbk4iPbvRVnZFlRDQPrzt8Lo0x
	 HmleIPolExSl1k7oQZqKlGK5kgtAt7BazYhDhRIeiIyCO1Bk9VGx7W09wOQdidybyHy2f
	 I5NB/5t8ZUka8HYJKh0EqoHoD0aBm69WHlrdbB1keVV/Fzmp7qTqI0k0k4lJKqNpBx7un
	 LD6rzDSpxmiHHy/wO9pVUDqlbwc7Dbzo1nNfrfcJiOUezzEJYJM1LcO/X2LXvE9nsjaN3
	 v1cH43Ya9dsrdcsk69Sy4jPBtdGwCZJtCuqMG84scKCjnxZnBTzVyr48G66R/iO4Xcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+QwUAz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398E7606A31F;
	Sat,  2 Jan 2027 11:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+QwUAz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F9061F000C4;
	Sat,  2 Jan 2027 11:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889475;
	bh=c7c7c9IHPtF+J2iujnZmm8br01sD4eInusWeXxjW4TM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=R+QwUAz+xt6BIIWLLvuyZ39cDSE4BX3J+yHf+QgQfla1YVBmSL1mrW8yZ/Dwbtp5I
	 Le/B9L2AsrmzsJHiDFVjC5xvX/rrIR3OAAGkAQBX5ALLvBD0iPYNU2jnfZEgBTaNQE
	 /CmiLQ+/Wts1LymLmxjHUJSY5ywDGY7Hj5mZafe1nSm2UZhnATJ61TUixFxtT3SiwW
	 hIbiHCQNZABr+3C7XOheC28jgkvAEaqxSNhDGfQg9SXxd7BF562gQYaBHV5P/Mcy23
	 d4Zm//6VYc1vdzTa0Rycp93UXNIrDXo4VGMdOOrhIQgZw4Bm1GbNTIOVbsVO0soegg
	 JlZiqSYepJRCg==
Message-ID: <ac1d4ca9-018e-4e5a-936d-cb83092f286a@kernel.org>
Date: Sat, 2 Jan 2027 12:31:06 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
To: Conley Lee <conleylee@foxmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org,
 Corentin Labbe <clabbe.montjoie@gmail.com>
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 11:32, Conley Lee wrote:
> Add TX DMA support to the Allwinner sun4i EMAC driver and enable the
> RX/TX dedicated DMA channels in the sun4i-a10 device tree.
> 
> The hardware TX DMA sequence is:
>   - enable EMAC_TX_MODE_DMA_EN
>   - submit DMA_MEM_TO_DEV to EMAC_TX_IO_DATA_REG via DRQ6
>   - issue EMAC_TX_CTLx[0] from the DMA completion callback
> 
> The minimal fix required to make TX DMA work on A20 MarsBoard is to
> restore CPU TX mode after issuing EMAC_TX_CTLx[0] by clearing
> EMAC_TX_MODE_DMA_EN. Leaving this global bit set after the DMA TX
> request leaves the EMAC TX state machine unstable; clearing it makes
> the TX DMA path work.
> 
> Additional robustness and small bug fixes:
>   - initialize req->dir for correct DMA error-path unmap
>   - align TX DDMA transfer length to 4 bytes while keeping
>     EMAC_TX_PLx as the real packet length
>   - check TX DMA submit return value and fall back to PIO on failure
>   - gate TX queue wake on TX RAM availability and TX DMA completion
>   - terminate RX/TX DMA on watchdog timeout and reset driver state
>   - remove per-packet dev_info logging (dev_dbg instead)
> 
> DTS: enable EMAC RX DMA DRQ 7 and TX DMA DRQ 6 for sun4i-a10.
> 
> Link: https://lore.kernel.org/linux-sunxi/tencent_E4BA4D6105A46CCC1E8AEF48057EA5FE5B08@qq.com/
> Signed-off-by: Conley Lee <conleylee@foxmail.com>
> ---
>  arch/arm/boot/dts/allwinner/sun4i-a10.dtsi  |   3 +
>  drivers/net/ethernet/allwinner/sun4i-emac.c | 366 +++++++++++++-------
>  2 files changed, 246 insertions(+), 123 deletions(-)
> 
> diff --git a/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi b/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
> index cabf619c2e21..1d4924913752 100644
> --- a/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
> @@ -314,6 +314,9 @@ emac: ethernet@1c0b000 {
>  			reg = <0x01c0b000 0x1000>;
>  			interrupts = <55>;
>  			clocks = <&ccu CLK_AHB_EMAC>;
> +			dmas = <&dma SUN4I_DMA_DEDICATED 7>,
> +			       <&dma SUN4I_DMA_DEDICATED 6>;
> +			dma-names = "rx", "tx";
>  			allwinner,sram = <&emac_sram 1>;
>  			pinctrl-names = "default";
>  			pinctrl-0 = <&emac_pins>;

DTS cannot be mixed with drivers.

Best regards,
Krzysztof

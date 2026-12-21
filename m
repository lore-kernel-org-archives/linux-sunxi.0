Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813392;
	b=vFLYBWoEQjNVE9J135H5wi3sG7a2E7Xyco7Aa5+8wo0YRL9xmJhMVRCsL1ucodt7OBxO
	 HA2/kHdjiBE72swaX0h7RBV6iaRXCvQyUTKzmcbwdpo4uDlWD2ahArT/yLvCzLr26xcb4
	 FqC8Uy4DkwxIpyX+cC4VxdkTb7cySTr3ztpIqPdTSdiYaF6WI0azHpdtfvxKHtGA+9EhF
	 GYbrgn1EhkJiCDqEgN1IJUplCBiwpgf64GcE1EVXHcJRKSbKovVB7B+VeySrZVh9GcAlZ
	 kAN80Tl2V5PqbDrTn61AfNYL/bvZtPzrCH29DBw5e8LnxH0m20kA3cw8a4Jfbf2UmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=duJJr3PiaCBR5pPtzK2KjqEmRhCUmeswrEMzVKg01DI=;
	b=1CTpz/RB8ErkEp+knzLyL1lQZt9ZvMzxQ0pgnLJ0Tlo7ec99pwfZ3vuRHHG/m6lvWPri
	 B+N/8Jv4dmbjVTbROBVvdPEnberz+0cmUooj7d8e5B7ZXEDjTQup4fruSc2Iz7k7NkHmy
	 HEtSpF6nZWVkDVk2rCfuft8X9FYojgVzOFQ3xOqyGE4dA0AyySeZATBEpnH8yJfrRsJ2w
	 MNrDaaQXTQJ9Oj4vBL7V0j0iz+/zYq25xzHDGwzu6Ujsb398hn+9KNUjKu0Mv0GGagTzL
	 4nhXFd5jkH2gZ9ngwp3hOdeQSyZxMAriU10SvucByBhP0fHPEgloQKXNNoqmUziEvRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QGUgxlZ7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DF7D606A32F
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF7D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QGUgxlZ7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AB3821477;
	Sun, 20 Dec 2026 16:36:27 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3035E3F85F;
	Sun, 20 Dec 2026 16:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797813390; bh=zBnewUpmIc5iMPKIEiuRNyM01NSN7N4UBKSiMU2KdBA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=QGUgxlZ7+4czuEm8g79au/VaTsrv3N0YFWzkGpNrp3FO1Z0Ian++BYsdVgOGG3Sm4
	 74Jcksivm+zaZrmpMSG3hAkIKLZZTHiQTSk+yQVoTV+0p0s+jwnydR+ZId4Hi9FBxv
	 TBGguv584XY1+f3wMO9mFqFR1L3D5Dk5cz/FRGXU=
Date: Mon, 21 Dec 2026 01:35:56 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] clk: sunxi-ng: a100: Allow audio codec clocks to
 set parent rate
Message-ID: <20261221013556.56e8d513@ryzen.lan>
In-Reply-To: <20261219203215.343285-3-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	<20261219203215.343285-3-alexander.sverdlin@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 21:32:05 +0100
Alexander Sverdlin <alexander.sverdlin@gmail.com> wrote:

Hi,

> The audio codec needs 24.576 MHz on its DAC and ADC module clocks for the
> 48 kHz family of sample rates and 22.5792 MHz for the 44.1 kHz family.

This explanation seems a bit incomplete? Maybe add a sentence about
that the mux clock alone cannot provide those frequencies, and we need
to access the parent PLL to program the right rate.

> 
> Set CLK_SET_RATE_PARENT on both clocks, as already done for the I2S module
> clocks of this SoC.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>

But the change itself is correct:

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
>  drivers/clk/sunxi-ng/ccu-sun50i-a100.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
> index 1f81c7ac41af4..1883b2508d65b 100644
> --- a/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
> +++ b/drivers/clk/sunxi-ng/ccu-sun50i-a100.c
> @@ -616,14 +616,14 @@ static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
>  				 0, 4,		/* M */
>  				 24, 2,		/* mux */
>  				 BIT(31),	/* gate */
> -				 0);
> +				 CLK_SET_RATE_PARENT);
>  
>  static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
>  				 audio_parents, 0xa54,
>  				 0, 4,		/* M */
>  				 24, 2,		/* mux */
>  				 BIT(31),	/* gate */
> -				 0);
> +				 CLK_SET_RATE_PARENT);
>  
>  static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_4x_clk, "audio-codec-4x",
>  				 audio_parents, 0xa58,


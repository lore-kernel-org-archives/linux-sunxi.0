Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468066;
	b=cuj9VqICncY+H1pC9mfd2awQ2AROFTv3i9Yn8qzWmrbtIFxwUlPPZSsh3w3KOKEj/RO0
	 hA0D506ucZi8nloDTZGpoLu0o/yXEwYEl2Tqv2fPgAF87OSii8/wQASRYaDLf11j1DAAi
	 +aWFJxHz5s5xYixAAFzu+LldHQ+4wF19x65UCfjnncuBKtL7Emo5aitdqPeBM37ehz4Il
	 HXED4pnS1T52VeDJx/nasMy4rDvkzxFcCj5RZKXyf20y/UZ322ErhlRYHqcWiJCZ/zPQB
	 kwt1/IaU3XI13RgP6QUP/rEqonmwaAX5+ipS500cVd8SH0lSH6OCu+X5KyEPJ1cF2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468066;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=74/PAUMFHIIVMZGYPIYSB8Qx/ZnDNik1iJRq63REK/w=;
	b=QvS4oKayibU4a6RdMw7eYdgYFs89tiT0CJaJGOCyYaHzwbUhcjWpWGLSvo4MEtqq11GO
	 I9Kq5q/k7vQxNcFQCBpnxuM7ghuWZnFp/I0eDNxIQxxXov5hwF/UinbVRQ8E3LV7mepqL
	 gTzvfHVUVwC4SvfRCi4i52BU+bPKqVyYj8mnFRpJwo5su/wqJjL3nh05X0MqatLyz4Zbk
	 gJhUT3tkQ9MOC9e5TKJe5iwRiqdKOb3hPuBREnrGjRG2xEma+5k3pBZbDx2c6eMWAK9H+
	 Kl3dc/+1mvBhgXWBWiAEILhEQJ8BRde15xH8t9m+/x9/dG958zRrOk5QU90JLKgp1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gJsSxcyh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 554A8606A33C
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 10:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 554A8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gJsSxcyh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB58F2F;
	Sat,  5 Dec 2026 02:54:22 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D62FD3F632;
	Sat,  5 Dec 2026 02:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796468065; bh=HyI8UdhoCGHjSAI3OKKNxH9xybA9ZwkeGyPuOfbiWXY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=gJsSxcyh/cF96n16NxvmYxZQDhIGnRMSwzrrcw/Uos51R2nPii9cck2dLpVDvANAo
	 BOtR7Di6xprtiNzAINQGEApOU7fayfvW3j2oq+YGVyIzpRkmVtOdI59Gne4HDOLKX0
	 ndfj32of2XA/ehK+s7jk+JDzmmBow8E4jQSSrk+E=
Date: Sat, 5 Dec 2026 11:54:06 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland
 <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Cristian
 Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?B?T25kxZllag==?= Jirman
 <megi@xff.cz>, =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply
 to all CPU cores
Message-ID: <20261205115406.57dfeddd@ryzen.lan>
In-Reply-To: <20261204171319.745792-7-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
	<20261204171319.745792-7-wens@kernel.org>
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

On Sat,  5 Dec 2026 01:12:56 +0800
Chen-Yu Tsai <wens@kernel.org> wrote:

Hi,

> All four Cortex-A53 cores on the Allwinner H6 share the same VDD-CPU
> supply (AXP805 DCDCA+DCDCB). Add cpu-supply to cpu1 through cpu3 in
> sun50i-h6-orangepi.dtsi so every core describes its power supply.
> 
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> all four DTBs only add cpu-supply referencing dcdca on cpu1-cpu3.
> 
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
> 
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Btw: what was the story with just describing CPU0? I guess the kernel
figured that there is only one voltage and power domain for all cores,
but were we just lazy when just specifying the regulator for core0? Or
was there more to it?

Cheers,
Andre


> ---
>  .../arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index fbf881ccaadc..f77a6c496a75 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -74,6 +74,18 @@ &cpu0 {
>  	cpu-supply = <&reg_dcdca>;
>  };
>  
> +&cpu1 {
> +	cpu-supply = <&reg_dcdca>;
> +};
> +
> +&cpu2 {
> +	cpu-supply = <&reg_dcdca>;
> +};
> +
> +&cpu3 {
> +	cpu-supply = <&reg_dcdca>;
> +};
> +
>  &de {
>  	status = "okay";
>  };


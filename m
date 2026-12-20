Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808998;
	b=i6rxmX6M/K/f6+M6ImCjUr5E5AXBKKGrfjqsavRF2rvjbVDdxrxy4axmrVGflR3huqkN
	 6VJjofORQFs9JGq8NLoiwARwCLSCKphvWayvH281WjJeXbFaCLOtUC076qSQoIuEbXSF/
	 S6ZnCFZZTM97Pklppxxp8I+Gcpis7wgY8aN0u2rmdY8FagBwyp8JEAuAwGtGFXiVEAu6I
	 n7qISlUM6Tr1M0+lM0IJsFVJYwABpZm0gEqoff7u+h7auow4LInPmjrAxFWWs1K9Cozru
	 ZGuJzSse7VjZ8CEn9v7WvZGiuDn5WSr61gwHgNzFi8w6t2w8EQhNTVf9h3eRBuSrDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FGkv0WM1PUYZ17QtUTPnyYR6t0paPsIkm9grYcpQvpY=;
	b=Jw1W1jYBJh2HSfCRjuy3hZEV8xHjhEAo3e1MFZ6OkWAdJ8uUxgWYq84xbv28p49iN29J
	 jkDGyA+Lu+FVK8rdr3Wc+04701bNGgI98t5D+kobsImeHh4d+/hNAT49vGUeYmY44LbfL
	 qKvIFsxXokDAttf8NPTjMQNfUaFcRimev9qDcVgvXwgCEnWv0PgkVMqlNrzI68mHwWmEF
	 P4jGLYpcFSRZ4Q8WuSFgEbsD4GoU27jQa9uezqpJyqsN5y1/rBhQDvarajCxBEIH/mhv3
	 JJ8lb0xGcXySKS2eNCO2B7dlT2v9dNWAb9V8W7/ZYWh7TmFVtmXYT/pE9ehO06/O8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvqmgRRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C22606A31A;
	Sun, 20 Dec 2026 23:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvqmgRRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933961F000D9;
	Sun, 20 Dec 2026 23:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808997;
	bh=FGkv0WM1PUYZ17QtUTPnyYR6t0paPsIkm9grYcpQvpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvqmgRRHz1YmVB8W85Ajx7fWMdQy2X8Bn8taMZJo8DV5d3xuGAZvZwJK/7HnLn441
	 8IZO7y/y+wwLTP2SGjVbqesSd+GdGnfVvC8+djtnphy+yEatKX+DzcQu/7FPEqTDZC
	 eRLnDV5lFDt8tJHpv0nblrc3MEylIVZ5+tDT/54B1iBTGfRVm66oQUQYbqFIhtYyn4
	 MzSTRUc+oPKSA+x9WIjFWXWuNKTI7SvEdYU03M6dqdl9VwuH98ijvSRztwg0dilTNI
	 8CE9IHsFzcm8QPJCppujc97d7StiZYEch4g7Y+s7FIupxpIaWwKlAuc9kS9YGIcpeR
	 VvMsA0P99eTjA==
Message-ID: <sashiko-outbox-280711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: allwinner: a64: enable HDMI output on
 Pinebook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bastian Germann" <bage@debian.org>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220231107.29000-1-bage@debian.org>
References: <20261220231107.29000-1-bage@debian.org>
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
Date: Sun, 20 Dec 2026 23:23:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: allwinner: Pinebook HDMI conflicts with eDP on
  CLK_PLL_VIDEO0
--

commit 21d6fb10d267e50efa058d2bd9eb4a287b73d08f
Author: Bastian Germann <bage@debian.org>

arm64: dts: allwinner: a64: enable HDMI output on Pinebook

This commit adds the mini HDMI connector node and enables the HDMI
controller on the Pine64 Pinebook.

> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts b/arch=
/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
> index 86d44349e0951..6a9f2c4f96434 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts

[ ... ]

> @@ -134,6 +145,17 @@ &ehci1 {
>  	status =3D "okay";
>  };
> =20
> +&hdmi {
> +	hvcc-supply =3D <&reg_dldo1>;
> +	status =3D "okay";
> +};

[Severity: High]
Does enabling &hdmi introduce a CLK_PLL_VIDEO0 conflict with the internal
eDP panel on &tcon0?

On the Pinebook, &tcon0 is pinned to CLK_PLL_VIDEO0_2X with
CLK_SET_RATE_NO_REPARENT and CLK_SET_RATE_PARENT, so it cannot reparent
away from pll-video0.  On the A64, hdmi_phy also only has CLK_PLL_VIDEO0
as its PLL parent, and tcon1_clk and hdmi_clk default to pll-video0.

When booting with an HDMI display attached, mode_set runs for both tcon0
and tcon1 before sun4i_tcon_channel_set_status() calls
clk_rate_exclusive_get().  tcon1 and hdmi then reprogram pll-video0 to the
HDMI rate after tcon0 sets its divider, breaking the internal eDP display.

Sequential enablement fails too: if tcon0 locks pll-video0 first, hdmi_phy
cannot match the HDMI TMDS clock; if tcon1 locks it at 297 MHz first,
sun4i_rgb_mode_valid() rejects the eDP panel modes with MODE_CLOCK_LOW.

The commit message also compares this to the PineTab, but PineTab drives
its DSI panel through CLK_PLL_MIPI rather than sharing CLK_PLL_VIDEO0
directly with tcon0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220231107.2900=
0-1-bage@debian.org?part=3D1

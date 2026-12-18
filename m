Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623905;
	b=HcVZkspuqAeW808J0xONjYsAkS2w9UfTy+4AuV83uW6B0Wa5uhXsLXEQ3fIGjZRlF3LO
	 yguFTXjzkWBVnU8+6vq/+pHVnreEqoyYWepfe2Hs8cKKCRA5ffWxRq4JQPDq+8sOSYuNj
	 X7XfaRJUEzp4mArpel1UJwStXAnEkKgVoYM/F47KS1hJrrOQD6AkvHertzcL5F2HsUvxk
	 Gkdfl5FKradqgxra/bl4tKWUpQrh+FJV9GyfjT5ldC365GeqknQPo4Du6kE4Z+v5R/t4J
	 HNeuLtC7N5eJ+OS2Ol2GM+v1A+KCnfGE9Mt5at7rGNnyRC/fTYneDhB9iXfKjsfs70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+DNEMQ91RE+sa5iiPBRfkQpVYW0CgdMQXplRMl2BfPs=;
	b=mWD7dc4r8etBJtji4hBphe8I+ycjuvKFg+Ixqo629Y0FMXVMdUz2oT/4hHETpLKNx1Fj
	 pqTo33bZhJibuTKo/xsC5fpOEcW0IIgrVwibJ3+2em9+QMw176mE+bnbITLlfaC04UJih
	 1mVI5V0dYgmIZqoveV484xYXQ0u+fKM5OEj5d8UqyWDZVI51/iG0hdv7U0E5vW0zH49/1
	 MMLM9QMa0vZC63MmmIrqR6Nufap/lP1YqZR14CbMdSofuJAaxXk586xTLWh1HefTeo4JH
	 ePjPLW30b1ohmVrHnz/0Rh9H7/oUcGpgidSz3DbhUF25hV1pE7J5vQb8awgNN+2N7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE85oMTO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FFA606A32D;
	Fri, 18 Dec 2026 19:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE85oMTO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5801F000D9;
	Fri, 18 Dec 2026 19:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623904;
	bh=+DNEMQ91RE+sa5iiPBRfkQpVYW0CgdMQXplRMl2BfPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hE85oMTO3h8ubG5v0mbx7MDRmJXh3/3QfRPF1BywBSOFQzHl9i/5Mh8DrF1hMW5ic
	 o8dYbdzrldVcwlkw9oMsOS88Ov9gu/tYWY1btjPmbuW7MSWH4ddR8bPxBC22voK1wE
	 hTT9APAtpBdW/kxqhMGZu04urwNwKB5kvxtDBXIutbuSQhor4NZ+gCt7l18qnIFD06
	 nHWiywX6Uy2Tx/q3jp84QThQXtSErQremHEyTtieyjd1Yq5+jEXYrDvoHgkdwUrYdB
	 I4vYo+k+4gj5kRjeXXKK3nESaF5/fhRcmgaMYPLSc7OzXptMzMDqh47h6hZr+Iandv
	 vtLnyGPAZu67Q==
Message-ID: <sashiko-outbox-278602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: dts: allwinner: t113s: Add CPU OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218194924.2943690-1-angelo.compagnucci@gmail.com>
References: <20261218194924.2943690-1-angelo.compagnucci@gmail.com>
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
Date: Fri, 18 Dec 2026 19:58:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ARM: dts: allwinner: t113s: cpufreq enabled without cpux_clk
  bypass notifier
--

commit 925def0c7241bc736cc88d717cdf2ed7560797ca
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

ARM: dts: allwinner: t113s: Add CPU OPP table

This commit adds a CPU OPP table from 480 MHz to 1104 MHz to
sun8i-t113s.dtsi and references it from both Cortex-A7 CPU nodes so
cpufreq and thermal throttling can run.

> diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot=
/dts/allwinner/sun8i-t113s.dtsi
> index 3ca0897353bec..766c1b4557dd9 100644
> --- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
> @@ -21,6 +21,7 @@ cpu0: cpu@0 {
>  			reg =3D <0>;
>  			clocks =3D <&ccu CLK_CPUX>;
>  			clock-names =3D "cpu";
> +			operating-points-v2 =3D <&cpu_opp_table>;
>  			#cooling-cells =3D <2>;
>  		};

[Severity: High]
Is it safe to enable cpufreq on CLK_CPUX before sun20i_d1_ccu_probe()
registers a bypass mux notifier for cpux_clk?

Adding operating-points-v2 to cpu0 automatically probes cpufreq-dt via
cpufreq_dt_platdev_init().  Because cpux_clk sets CLK_SET_RATE_PARENT,
frequency transitions propagate directly to pll_cpux_clk, where
ccu_mult_set_rate() rewrites the PLL multiplier and polls for lock.

In drivers/clk/sunxi-ng/ccu-sun20i-d1.c, sun20i_d1_ccu_probe() only
registers sun20i_d1_riscv_nb on pll_cpux_clk to reparent riscv_clk.  It
has no ccu_mux_nb bypass notifier for cpux_clk and no ccu_pll_nb relock
notifier, so both Cortex-A7 cores stay on pll_cpux_clk while it settles.

This can cause clock glitches, random hangs, or data corruption during
cpufreq scaling and thermal throttling.

Adding a ccu_pll_nb relock notifier before a ccu_mux_nb bypass notifier
for cpux_clk in ccu-sun20i-d1.c should precede this change, following
0ec5e7572ddc ("clk: sunxi-ng: h616: register CPU PLL notifier before
mux notifier").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218194924.2943=
690-1-angelo.compagnucci@gmail.com?part=3D1

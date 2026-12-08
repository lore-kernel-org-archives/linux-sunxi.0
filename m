Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697061;
	b=Uu/rSu8PrYC2CgUwnFoDKVJowOmE0V6NUv+8wd9lUyUsrmi3ymdIIOxbVfeoL5rqaIML
	 4fGeTLJXvhxsElQoRslaHRd3E0ZNDCS+CZXmE1ccalAOQN3vLqsZ7r0A71xWrMHgHJTUe
	 ux5/AKWlamH2X0PvoIh9Qx0Oqa6sBoxzl4R+whCCYlFR9p3JIDbuAKtJuzHBClE27yGCg
	 zMnn3T3ZoaGy8frOkM09eSZ4usT7rGz7vXkMNvARpQcgPCAZrycx3kBYGuauaFfkO5JvE
	 J0BG0rMTzjir/qror4uneSbfCvF1iDjYybeLw2In6x7NDzcTDxomRLwgcOxPQQrBd/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ks7wifo4nAbfSBv1EmbEp6oP8mBC9duBhORszMbVCNc=;
	b=aw3Ot79xgNWHchhG3xig1u6+UcH2Cn5K1VPTMkicIz7HYRTYrK3S4Bs4fzEmsFfoyOkT
	 dSHRqjeurBTHaXR8L65BQKXH8HkwOa3aSZOegDA81xSBZXUZtMOUipxapK7vkc5iter9E
	 TorI/xdHKo5ZywPHLjOJhAxY15/WPhqUe7LoTjH+lT1qrz0mmqAFMeWvqmQ3w5Easn8fh
	 Il2udITPMCNOR2Mhssp2kvUnMYFuJy/6DExy7kVB413DVe/jEGaxxEncSSfgkwczRBL0q
	 lohfeN9x2I8HAf2bO/N2eiBBBdo6+9mqcmcq7HfB0eI2lCdFrocv4bKKvwMdDB0Z7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHnqGBUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374EF606A32D;
	Tue,  8 Dec 2026 02:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHnqGBUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D25F1F0092B;
	Tue,  8 Dec 2026 02:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697060;
	bh=Ks7wifo4nAbfSBv1EmbEp6oP8mBC9duBhORszMbVCNc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OHnqGBUY7ULN9m70xmcMHY8CqAg7Ylw7Zxy8y3uXMM1j7Xah786JjKVZtwVaADRFE
	 5v7IKAquNiaL0+hVtH8XVPNdIUCWBbCv4F/ek85i/eLOT7Lpool75Xfv+aTqGi719c
	 oCws1CoQ6I4rloS9h/S23lTBCtzVBjesnYjr8M07Zr74rtOMBpTgzEZGJbzxfBSp5W
	 fNmcbLlL19LIupx0HmCzPikIGyPSM8ae5RRpxjFR0UsU+kNvLjCCZXLRK1rTENk/b1
	 xtONipx5R7Ui3kQyzEYINQHhYrlaU6AhluVTwdLRmaJ+Uhm7nccKkQQQmgzqENYWqE
	 pKaqmkQMmJmeQ==
Message-ID: <sashiko-outbox-255641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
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
Date: Tue, 08 Dec 2026 02:31:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: allwinner: cpufreq fails to probe on
  sun50i-a133-kickpi-k5c
--

commit dfe98d4fbb8a6a119df15faddedfe571e05f510b
Author: Rajan Yadav <rajanyadav0307@gmail.com>

arm64: dts: allwinner: a133: Add KickPi K5C

This commit adds a devicetree for the KickPi K5C single-board computer
based on the Allwinner A133 SoC, enabling the CPU OPP table, PMIC, eMMC,
microSD, USB host, I2C RTC, status LED, and debug UART.

Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@arm.=
com/

> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/a=
rch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> new file mode 100644
> index 0000000000000..75ea2a107481a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> @@ -0,0 +1,226 @@

[ ... ]

> +#include "sun50i-a100.dtsi"
> +#include "sun50i-a100-cpu-opp.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/{
> +	model =3D "KickPi K5C";
> +	compatible =3D "kickpi,k5c", "allwinner,sun50i-a133";

[Severity: Medium]
Does cpufreq fail to probe on this board when the root compatible only
lists "allwinner,sun50i-a133"?

sun50i-a100-cpu-opp.dtsi only defines opp-microvolt-speed0/1/2 properties,
and &cpu0 sets cpu-supply.  Both sun50i_cpufreq_match_list in
drivers/cpufreq/sun50i-cpufreq-nvmem.c and blocklist in
drivers/cpufreq/cpufreq-dt-platdev.c omit "allwinner,sun50i-a133".

As a result, sun50i_cpufreq_init() returns -ENODEV without setting
prop_name, and cpufreq_dt_platdev_init() registers cpufreq-dt directly.
opp_parse_microvolt() then rejects every OPP with -EINVAL, so
dt_cpufreq_early_init() fails with -ENODEV and leaves cpufreq disabled.

Adding "allwinner,sun50i-a133" to sun50i_cpufreq_match_list and blocklist,
as done for sun50i-h618 and sun50i-h700, would let sun50i-cpufreq-nvmem
configure the speed-binned OPPs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-k5c-dt-v1-=
v3-0-e133fc771748@gmail.com?part=3D4

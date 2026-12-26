Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249991;
	b=A+WAzZe9BWzng/FF7GfYBMabo1IblWPhyHckiibWLOtijtJ/zCRlQnHBOoG8+/ohez0p
	 ZMNP2ugZiXdDqjMJNqL6dpJO23qsb4ZMDsrz3xJA1cky/meE307H1WpHXWu/oJf93QjAl
	 +9YYPIcLF2PBVN37ghqluZYHo9sv9nIJdXwf7SU0wU8eFGd77aUf/9snRxHtOhTzcCtip
	 jgP0+45YC1oLUQC8sd2plujA9RJBQplu1GKlF2SGXQCEoq5gWq9yjG7SEbjRk/mDhajL+
	 NFS7q6yRYNp3IvqnDbBaIsHRta8ZBizDhY2C6YbUzAqaM9qwXs5dQGwoA1cS/tAbWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ugSc3f+6yaXiiKvW/5lWt3djThJ+wm0eCLM5X0/FwHs=;
	b=E211s/Hjvsrqj3J0MJlu73iicFwj7pMsuwIJTOcMwaNPCCRUIkPrac8GZl3fXsDdydyt
	 NJdhgSJznrncVgmoVkShYBfnCPiu01Ti2UyKdXkt87NakgD1lD7NlACvOcdC0fcsm6Qj4
	 Xi86CKXmM311HFq7rHqGigXQe82IcuM3Cm455qt/qc/BQ2N2yaFACmJHrqy1t9G9LMwAd
	 7F7ZUa8nDn+NxcPay/DRH4U/ZRgvrneABx3GwIqJVHPUsbtahED4PCx+aS/bzHEanF3H2
	 0Az5v5RLt7aVY0mT0jDCDihI92D5mgfpXH2l6XOIzV32FAbxaxs9ihS7Wqu77w3OW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dz/wHceM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DAF606A31A
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 01:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dz/wHceM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A751F000D9;
	Sat, 26 Dec 2026 01:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249990;
	bh=ugSc3f+6yaXiiKvW/5lWt3djThJ+wm0eCLM5X0/FwHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dz/wHceM29eB3JcigA8CRFiYJvIVcZoLTfBweX7Wr6F3yOxCwGe/29WR7rT98u6O8
	 cfa2P6V55TmMzk21ts4En7pxHsWj4MqlmF+4kK9p60SB2UDJsL7ioDeqoWKnqruGzQ
	 MjnGUSXVF0wkrWdUosT61yjFSjoKdh0NrDraOwNbIsAG5Rg6jv7wPltUbbfkkSz3fz
	 oB6gq+oTyjB5ukNvkf4QvW/2LI2Uod6gj3W0L2Ff4hE9Tdp1f25LK61oumKWw66S6U
	 k0FkTe853yyuK/fw3rQgv5J/cl0XxyuzQBVZZW7Y7onyUsw0KunsSIGn5KyMWOfKZa
	 P9iqKX+HQ2WGQ==
Message-ID: <sashiko-outbox-288591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261226014629.440806-1-leow149@lucidmail.xyz>
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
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
Date: Sat, 26 Dec 2026 01:53:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mmc: redundant -ENOENT fallback in mmc_pwrseq_simple_probe()
--

commit 9aeffeb9b6c5174372022d32cdbc8cb68cc2a016
Author: Leonard Widler <leow149@lucidmail.xyz>

mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made

This commit treats -ENOENT from devm_reset_control_get_optional_shared() in
mmc_pwrseq_simple_probe() as no reset controller so the driver falls back to
controlling the reset GPIO directly.

> diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_s=
imple.c
> index c95cf16628ac1..acc49906cb3c6 100644
> --- a/drivers/mmc/core/pwrseq_simple.c
> +++ b/drivers/mmc/core/pwrseq_simple.c
> @@ -137,7 +137,13 @@ static int mmc_pwrseq_simple_probe(struct platform_d=
evice *pdev)
>  	ngpio =3D of_count_phandle_with_args(dev->of_node, "reset-gpios", "#gpi=
o-cells");
>  	if (ngpio =3D=3D 1) {
>  		pwrseq->reset_ctrl =3D devm_reset_control_get_optional_shared(dev, NUL=
L);
> -		if (IS_ERR(pwrseq->reset_ctrl))
> +		/*
> +		 * -ENOENT: the GPIO cannot be wrapped as a reset controller
> +		 * (e.g. #gpio-cells =3D <3>), drive it directly below.
> +		 */
> +		if (PTR_ERR(pwrseq->reset_ctrl) =3D=3D -ENOENT)
> +			pwrseq->reset_ctrl =3D NULL;
> +		else if (IS_ERR(pwrseq->reset_ctrl))
>  			return dev_err_probe(dev, PTR_ERR(pwrseq->reset_ctrl),
>  					     "reset control not ready\n");
>  	}

[Severity: Medium]
Can devm_reset_control_get_optional_shared() still return -ENOENT from the
reset-gpio fallback path?

Commit 586a87701101 ("reset: core: honour optional resets when the GPIO
fallback returns -ENOENT") already converts -ENOENT from
__reset_add_reset_gpio_device() into NULL when the reset is optional:

drivers/reset/core.c:__fwnode_reset_control_get() {
    ...
	ret =3D __reset_add_reset_gpio_device(fwnode, &args);
	if (ret) {
		fwnode_handle_put(args.fwnode);
		if (ret =3D=3D -ENOENT && optional)
			return NULL;
		return ERR_PTR(ret);
	}
    ...
}

Because of that, this -ENOENT check is unreachable for non-two-cell
reset-gpios specifiers, and the new comment and commit message contradict
the current reset core behavior.

The only remaining path that returns ERR_PTR(-ENOENT) for an optional reset
is a provider lookup or xlate failure in __reset_control_get_from_provider()
when a resets property is present, which this check would silently swallow
instead of failing probe.

For older stable kernels, backporting commit 586a87701101 ("reset: core:
honour optional resets when the GPIO fallback returns -ENOENT") fixes this
in the reset core for all optional consumers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226014629.4408=
06-1-leow149@lucidmail.xyz?part=3D1

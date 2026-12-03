Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306289;
	b=ac0xZqRndCnViW6qjsUBWe304aO2n7YjYmFjMuyEVfbRGSWfp5qF2uN5WMam8nYgw9KX
	 v1TvFoGD7AHoiUXnh0/ge9zMgcpdrv9xZU5s8XtcHaOaj2fiCkNIXEikj+fIJsIowKnmj
	 PC5zbtfuJOGvLEjh5wn+SqBOqe7yx9ku7GpBrzTtg5wUTQfpkGzjb7Ye2T002LeqVGFOC
	 83f1rCf060p/GIyU8nLWwS9f7TGBKqFgxJ8M0iC0ASxb16ja5xpAct/QHogb2UEYMDwuk
	 wu0Gh8kg6Ungkr73CihhTcYsmCAXhmgBBKiLGhkn3iGFC4ZWa57G2Upk3ZZ/ct2bToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306289;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gl++RR2K3R+VbYoVvJvOMg7/zRMgpNjSrkU/x8sSgtc=;
	b=bKbGCh4FTFgR9v0GbfzznI0+HdDj4GKHZZ13smdR57x2eAYMUFJoySvxVy2XVVqmZ1fC
	 06zoZfFwCvbg/eL+VZkIVS9v1iZnr7DC8wEA6e70qBr3278QAlzi9YFat7zJu8fAP376+
	 xTVuqOAZ2HfurDYWaOzWf9jgw93XwdmhdHUOnEn8GC5lRiVY6sV4E0a7Bbd260XT1wM/F
	 STaX8Bj3eaH0G643zH1jVMt6yeZfrwis2AHmWaNp7DVhQ269HOLP47RCKffJdg01dQz43
	 8dG4ISElWyvccIstWbYS4wK6IMHgnNTe5AAszMX4Fu5bK4VH8qi+K8mnDKUVjM4kaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDXJOp+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D46606A333
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 13:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDXJOp+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0B61F0089A
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306288;
	bh=gl++RR2K3R+VbYoVvJvOMg7/zRMgpNjSrkU/x8sSgtc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gDXJOp+8TmZ463RNTIJIBX7YUq3KtEkWZPPqRCHIvRmNZrPL56LLHVue/Th8HaZbk
	 x5VhBhiNvzed6XeA5vAJU+RQdcvEBhOrNA+jVhLPW6noPhEKxYFGuNbASEyvRWSh8+
	 VTJYEWnvyzr+SLf/tenmlhnWhVIEmNFZcyMkNuTjptFCVLcJ4u9fa0y0Mk4VYjnSDZ
	 MELc92l/PAy6U28+Pz/lIoJKeZNcQEtWTh8rddnijAEfIRtQIQN959rbnhU8SxIopd
	 90ni+hoRhbxiZDxfsHt/1K5EkcU7sDW5mDTlXohodL8Cp0vXyjBaURCpmgm+ltPTW8
	 U40ZE3HNZswPw==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so141690331fa.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 05:58:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0vVJOBW+ZPseevBKyPmhZfEkCcr5qWC4jTaJ9iM04N9dWtS2W8lHEL0BQcVfGUjm2P7woWe93nX3vQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rAfGYNrBFqHmkwjyVblMtMe1sSGjvKhjgiEVkjmmVH6xByybM
	EnyWh1zD9hNVVxabb7I7knPzFaGGgKJhHHVg23hjBYhaGS8+z47S2v2/2lk93YHc6QViM4TYWiJ
	FMOEuzJdcwl1rKa2u/t2OfUTCbYYCHDs=
X-Received: by 2002:a05:6512:1107:b0:5bf:c17e:a63a with SMTP id
 2adb3069b0e04-5c1bc7fb7a7mr11971840e87.28.1796306287107; Thu, 03 Dec 2026
 05:58:07 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261001022415.913959-1-iuncuim@gmail.com> <20261001022415.913959-4-iuncuim@gmail.com>
In-Reply-To: <20261001022415.913959-4-iuncuim@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:57:55 +0900
X-Gmail-Original-Message-ID: <CAGb2v67XbFm4AbxLouQ4YBuq-XJe_1cYgEpQgRMTHHS0cDZGSg@mail.gmail.com>
X-Gm-Features: Aa3M54p9vnyQ1KIRoo01iV-VUUn9m0duFydJGk7vFvNOXYSPRBSFYQMQwLfsdHI
Message-ID: <CAGb2v67XbFm4AbxLouQ4YBuq-XJe_1cYgEpQgRMTHHS0cDZGSg@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] arm64: dts: allwinner: sun55i-a523: add I2C0 and
 I2C1 pin groups
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 1, 2026 at 11:24=E2=80=AFAM Mikhail Kalashnikov <iuncuim@gmail.=
com> wrote:
>
> Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
> that used on some A523 boards.
>
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> ---
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/=
boot/dts/allwinner/sun55i-a523.dtsi
> index 85ef492ff..0ec5d19f7 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -147,6 +147,24 @@ pio: pinctrl@2000000 {
>                         interrupt-controller;
>                         #interrupt-cells =3D <3>;
>
> +                       /omit-if-no-ref/
> +                       i2c0_pins: i2c0-pins {
> +                               pins =3D "PH0", "PH1";
> +                               function =3D "i2c0";
> +                               allwinner,pinmux =3D <2>;

> +                               drive-strength =3D <10>;
> +                               bias-pull-up;

Drive strength and pull-ups are board level properties. One board might
have external pull-ups and thus don't need or want the internal ones.

Please move these two properties to the board level.

> +                       };
> +
> +                       /omit-if-no-ref/
> +                       i2c1_pins: i2c1-pins {
> +                               pins =3D "PH2", "PH3";
> +                               function =3D "i2c1";
> +                               allwinner,pinmux =3D <2>;
> +                               drive-strength =3D <10>;
> +                               bias-pull-up;

Same here.


ChenYu

> +                       };
> +
>                         /omit-if-no-ref/
>                         i2s2_pi_pins: i2s2-pi-pins {
>                                 pins =3D "PI2", "PI3", "PI4", "PI5";
> --
> 2.55.0
>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834341;
	b=EFx+iUeK/26y5icwogHW8+FWvgKsEzB2xMgPQCkq0AZrHkOBU02nYEwTXQRWV1wHWzuE
	 m6VLOi2Zwy+GAOKTw/sz1lskXwyEcf/+D7lQoq0FmD7CujPf95YAzgo/300Xvo+o4JIeG
	 i2VYjchr7lBRJaxtNx3V1Lavp52/7Y/DAWnQfbdBZ2rNspPoYXBnNrAKU2qXeOl/kLevU
	 bbN+bHlQ9j+DxG8Sez38lrAUQQk7lYeJiICo0AOuCaEwwx2V4l2vosa2Or9iOsf24BtvJ
	 BvEjm6oSdLKct4LZTrfOoy5hF4GU/aAoapLPIgNVXYbi4PELBTZZcUR8m2gIacyowtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
	b=VWF+Q5PIsDOUjuNBlEamxEPaMfAIk9k0xjt0/wHv2MaW40ScAqo+lqnRq5ZSup/uvEbn
	 YkgFORsYKfoGazfbrqlAWby8i5RGzcffzYYJrr4tInFhbpRmQOqsSm5+7cLqBZm3J0sgK
	 GbOYql/h3M02jJms/CipYvvTrUv8SlnDpz3tnoCQzo0fgbLp0qZyfBIrYwoepoSS1kR94
	 tYSjugItgmnUA3vzcd0wnGz1CMidrp+HvPDwpfqHNkN58qIJs9BzYe+PVsk8w+4YUnW2j
	 JwWdFA24HTXvBmd0te4cUIfUT+MpssiVkH7HGFR+e4rx+uPsq/qnyyywgdo6kwbopbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkHBJwnJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8D9606A6B6
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 16:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8D9606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkHBJwnJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso11534585e9.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834339; x=1797439139; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
        b=XkHBJwnJT1J5cue9H1l/U6a7fab0A0vCO8nBNChp4mFFB9JCjDdUqFlktaoQWZPZ5u
         y/Xql6boXHeQ8w/3FN9i5tr17h8swBljK63K5zdP+csENborhbPRlaRPGMpkuaS7DScH
         /07bVRIx4sJZ/yBKrPmxB5kRpymtieb/N5kIMUASbv9Njs05BKRCfEh4Xz1Ux4UufLQl
         ztI6iMZ56vdJET+k091B7dsJ5b3WHh1eQIVwxfVQMIh4QAFA3HvI02eMseVaGq4/J0t2
         NPCXQooJZIa2Vo4tBtvGS4taMRHAEsIbziai3ePe1/2J30C1UfEKVM/ZvuM8XmhSUi89
         z8wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834339; x=1797439139;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=igz2mJwVjF615ifDXsgGTyL+nR/+NkxA1F3ZD+5XVaU=;
        b=LGyIiRbnc1A/IQdjurxltMoiLTHKCl2RTkNJyiVLUgSf0iw37PCjInobBLMFAWi+Te
         6c5Nk8IckJfA5bOnuWfs5F47yaB6DJj+8nsI9gxQPOrurNmYEGXbj994OxgLs5EPp6rU
         0lQc2q+/lmJp9TZ+iAkl2kOKo5mKw7NDW0hy9mS07H0mvrNkAJx+Qkw8ogCYDvVuU4rz
         aLsA1I/uUQge24Cwtwc2vOFAsXROCGf8aLkFvgbuzA1GGYtePbz571SRSxxFfQibx4Hy
         UMpW2eDgoO6z0GxAJoVBhwHWrtGtauO8OEKBt04VgBXprV2iE8aAccJXJt1fvtFeh+A/
         4Gug==
X-Forwarded-Encrypted: i=1; AL+hErFBQu19wMZQ/DQUj/vJvvR0sfEYEWceIYHbHPFH3j0kPY8aA1ETwp6vRB10PmQoQW5f7M4MOKNoRkR4gQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pFa4U9MnJzk6Erw57+l1UZpw10zQ7Y1dhY1X8eYJbwbR2jnMN
	YMBMeAi/luZ/72KWX5XJ9naLca0WpIq4cjVhySkseSlmnc1AUJuQtKku
X-Gm-Gg: AZFdTZfcBZP3weC1CEBeDA4i4E1mPU6tPRtkOEZWqL3MnlMyfdoFDa0ZuvOuiMXP4TK
	j7m6vu9t+cqsIPe7Y54eji7B3ff93UT2fEGl1j19q6rcg5Vnmv+MCVIo5Afp/7a9gYCcqCDSSFP
	QbxL3I7EFzEjJHxZbC6CYHUu4skzK3GNXQZUvTM+qi31CFF6ye3JWqVgmkpdeCknqvceaOtK5PL
	VY34TCwP4f/ebgibuS8zfoNE1DLQBdIxGtYekjbZI1xSVqPVdGCeJuEwdTXish7EpwTcsYds59O
	3mDrNON9CGNwIfNeowRnkKM0hsFarFqux4ko6ySxCHlaQKxETdC1y72cWJ1eTz8R2OYmswDNB4y
	lMQxhdMcqf5k/EaeayQrXJ8s/5wgeVIZxEPz13ly+UlAzTJX8WJIBf3AVerIlTrrYeLqfVaOOpv
	bKcn2RpB+u7pKhRrDMfhQEDOwOw25h3RHzmGSY7KjnqChFzYVPQkcbIYIacgB/h7upy3AN6YbJZ
	XHBRx2WLR0WC4BoEZKxn+O9pcw+SnkgylA3K18nFbDDsQqI2e6Ei6CnEVAn8m03P0dmIjjZFYpq
	QRyE5iirPTpFnPnZBicKv3qSxExr4dDpZygG846Io2Ad/wuhPfajEVPsmU7QgbS0lNqWqNKRwHu
	0KJWEAwGm733Rw5c0n7VDs5XJK4aezoUs2PLENFVjEkzdgyM8NKqm9MwABo0YyE54KxocWG/593
	o/8yEEo/Uzw5uL9DYCbz+0aSLzLCfKvuvy/6NBVAWVkZ+J+3kh5UZ3OZxWPUkmPvxDxERf4A5xW
	JGZ8qOyKtCKW6GvIB5zj22/B3ukHA1Zb4XMDoYmd9mEJJmjiCzvFNRf4byCaqQ0wg==
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr66342465e9.30.1796834338563;
        Wed, 09 Dec 2026 08:38:58 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7822270f8f.16.2026.12.09.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
Date: Wed, 09 Dec 2026 17:38:57 +0100
Message-ID: <cQ-tPVhYRU2bL40NujAbmw@gmail.com>
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
References: <20261205114659.1111076-1-wens@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne sobota, 5. december 2026 ob 12:46:58 Srednjeevropski standardni =C4=8Da=
s je Chen-Yu Tsai napisal(a):
> From: Paul Kocialkowski <paulk@sys-base.io>
>=20
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>=20
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>=20
> Match the "gpio_in" and "gpio_out" function names explicitly.
>=20
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
> Changes since v1:
> - Match explicit function names
> - Link to v1:
>   https://lore.kernel.org/r/20260517171405.3697469-1-paulk@sys-base.io
> ---
>  drivers/pinctrl/sunxi/pinctrl-sunxi.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunx=
i/pinctrl-sunxi.c
> index bf4ec4665e2b..4c37769d4226 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -828,6 +828,15 @@ static int sunxi_pmx_get_func_groups(struct pinctrl_=
dev *pctldev,
>  	return 0;
>  }
> =20
> +static bool sunxi_pmx_function_is_gpio(struct pinctrl_dev *pctldev,
> +				       unsigned int function)
> +{
> +	struct sunxi_pinctrl *pctl =3D pinctrl_dev_get_drvdata(pctldev);
> +	const char *name =3D pctl->functions[function].name;
> +
> +	return !strcmp(name, "gpio_in") || !strcmp(name, "gpio_out");
> +}
> +
>  static void sunxi_pmx_set(struct pinctrl_dev *pctldev,
>  				 unsigned pin,
>  				 u8 config)
> @@ -974,6 +983,7 @@ static const struct pinmux_ops sunxi_pmx_ops =3D {
>  	.get_functions_count	=3D sunxi_pmx_get_funcs_cnt,
>  	.get_function_name	=3D sunxi_pmx_get_func_name,
>  	.get_function_groups	=3D sunxi_pmx_get_func_groups,
> +	.function_is_gpio	=3D sunxi_pmx_function_is_gpio,
>  	.set_mux		=3D sunxi_pmx_set_mux,
>  	.gpio_set_direction	=3D sunxi_pmx_gpio_set_direction,
>  	.request		=3D sunxi_pmx_request,
>=20





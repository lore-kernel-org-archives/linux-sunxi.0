Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252127;
	b=4/7rZDmiFsgjKvq7LDiDOIo8pRNSM7fmjYJItjblgZxnOY3MGpEP+5nZZhyd/WuwG8o2
	 ISs5zi1QtpWFYcn7ScIKuB5LR45/mkZvI9eKQdXdTq+DaS0J+E53PZ9EW1bO2Du3qHqfR
	 olP5GmKk5X+RS0JfRONP1LRageeHHysq5N2YYHRY5anuuDhC0ctUYwpoEtW8bA3DiVi9C
	 9vk7WzLo4Mj+16sLocXeAnZrIS5h2FHQXfhidunEtr056h+2MWPB/giDfgxC068gB0U3D
	 2RbnMF/79oRKFLdx2EwdOAycgkYlqoL+ncj5KB2d8VNoFWQRD7AFYVY8OXorWgqzvvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F4xMCa/P0ts3/E8vBwSDT9Y619UQ+PaY97vCiwkuEUY=;
	b=qvlghfU+Rtw7pHNfhGuDRP6glw4UMdfZ/4nMsZSy0NeesWbKkmnZ0U66oSmBlt5Mj+qx
	 /2ZptFxGkiyuOQf5BBcDj14P6N0nAJANtcfDSL4UpabzDMwBSm+DiDenjzu/2MLMwnMVx
	 JpqbXxO8F3ZWERpTgAaqdTMOrQ8+e6TdgO6lFtlK5eeX0GnfUAxL/PhKuJYsiCCYsHmMR
	 rYnMiHcEbuBMUX0VwpKnUuQMzIIJkWjewogbtubOR8hs1b7G+zRIUTAIVzBi7wHXJX1xE
	 iDRg5yr3I5xcmF+xHysB56MWNWpLKyBnx3U4niR1c7xamaPu0ybqnWv+B5K/OilLfkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dJx1/yYF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834FB606A31A
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 02:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJx1/yYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C361F000D9;
	Sat, 26 Dec 2026 02:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252127;
	bh=F4xMCa/P0ts3/E8vBwSDT9Y619UQ+PaY97vCiwkuEUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJx1/yYFyejgZnYs+ydmaPR3Ai2gvnQC6dvlswbeC8zEiFRGCQGY2tPT+38f+o3Ts
	 LynSYU4ZgA+Mq87ba7Vp5AeT3QV8uxpiZXJwpKGithz4XiiJyNrQ/TPlGCgx/SXhzD
	 mj/rXTrI60I0SOV8Liar544x6EzTbbOx6q8hd4ocL0zQ+UAQnAero1N5Jm4Pwya1QR
	 sl411tBNH6hhxIpcmT7ypd0Lb2KAl7zgV6WvaIRu2fumq3MyT2aeG3RUSMeGdzPKdg
	 jSFTF1e1MkhLD9q3rTmLPVm9WxEDhErn/egORIYFEZo70afd0rGY3lWq3OIQuP97Ps
	 5sAolEgedP88g==
Message-ID: <sashiko-outbox-288600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] power: supply: axp20x_battery: Read the AXP717 charge
 current from its own register
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261226021841.451303-1-leow149@lucidmail.xyz>
References: <20261226021841.451303-1-leow149@lucidmail.xyz>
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
Date: Sat, 26 Dec 2026 02:28:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: axp20x_battery: redundant get_ccc callback in
  struct axp_data
--

commit 2bf6e3dcabf30f6d56ab8b36ca1efc76fcc5ee9b
Author: Leonard Widler <leow149@lucidmail.xyz>

power: supply: axp20x_battery: Read the AXP717 charge current from its own =
register

This commit adds a per-variant get_ccc callback to struct axp_data and
uses it in axp20x_power_probe() so AXP717 reads its initial max_ccc from
AXP717_ICC_CHG_SET instead of AXP20X_CHRG_CTRL1.

> diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply=
/axp20x_battery.c
> index 4af1a209c9cf3..463ad3e23ea39 100644
> --- a/drivers/power/supply/axp20x_battery.c
> +++ b/drivers/power/supply/axp20x_battery.c
> @@ -100,6 +100,7 @@ struct axp_data {
>  	unsigned int	ccc_mask;
>  	bool		has_fg_valid;
>  	const struct	power_supply_desc *bat_ps_desc;
> +	int	(*get_ccc)(struct axp20x_batt_ps *batt, int *val);
>  	int	(*get_max_voltage)(struct axp20x_batt_ps *batt, int *val);
>  	int	(*set_max_voltage)(struct axp20x_batt_ps *batt, int val);
>  	int	(*cfg_iio_chan)(struct platform_device *pdev,

[Severity: Low]
Does struct axp_data need a new get_ccc callback?

All four variant tables already populate ccc_reg, ccc_mask, ccc_scale, and
ccc_offset (0 for axp717_data), and ccc_reg and ccc_mask are unused.  Both
axp20x_get_constant_charge_current() and axp717_get_constant_charge_current=
()
do the same masked read and linear scaling.

Reading axp->data->ccc_reg and masking with axp->data->ccc_mask in
axp20x_get_constant_charge_current() would fix axp20x_power_probe() for
all variants without adding a single-caller function pointer, and would
also allow dropping axp717_get_constant_charge_current().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226021841.4513=
03-1-leow149@lucidmail.xyz?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533156;
	b=pkPiNfEGIvN0doO4/ldLGeyW5QJ2yveVvcX5K/L9FWS8o3aEqfpYwIOO8PIqn8KDFxwm
	 eKNmWruqcI57tNLOG0OkXdbw2RXTeP8s/w5sdNrTQwTteky7VOhgGVAVxouuu1AzTMyPc
	 6pHsacD076HJghTK0aUcYfLZm4kHm5+HG+IytLdbGzEXazIQKgWMPs9T8Zu1Tku0r1WqY
	 RpzCyjFVvOOndIDplSv+HM+22b+r0Z77j9l//e0ARnuS9nMr1zErj2I1dawv/03+pr6mp
	 Bx6VJzKJ1ycYuI8BVljiKPD1hGaEG1e3HbF9w6IuLIElaWPcxZC9yyymkIEv522Ih4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ErNjJct+ltDXFX9goK2zxTD1CRYYAaMOLCtcExQ/mKA=;
	b=fo9rgBtqwmMIqMoQEG82lOaZML++fJMS9Trn4/vA66e1H0mMJFrpOpWnWAfoAiDwXE2B
	 zRcxUPWhkMt7XsU6nAUcLHau+i+2wm9+2zQL7aLruWCAmBpqGRq0Ef12qb0Ukb18GcRFL
	 809++841+JnOUeZNTQoiV0ZoerHKJXvyvaY5odezzhAQOpSgHT4mp29caFzqbaswsyCOt
	 uK3DxbLV8Aaeb8l2QZqc5eie8vgapOGYDC/S4d8cZmekF0SJZnP6CYJ+feoYgF5hyKzUx
	 h4A+DrUh0e7sODqBKb+pY1lRsg+bFftZcCc+j42gWL4UU8rxQTDLqjP9h7acYpyWA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfdCDvAE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B7B606A321
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 04:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfdCDvAE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8980A1F0093B;
	Sun,  6 Dec 2026 04:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533155;
	bh=ErNjJct+ltDXFX9goK2zxTD1CRYYAaMOLCtcExQ/mKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KfdCDvAE4qEcohOXG6wk364sDg4d+x7Kf1nQK4NO6XSLpt3JVSu3+0sS2LAGX5g3V
	 zRtqZfydWHxnz6QVTXDrTBEFluavtjW/qaxWPPtvHsK3QPlGdHNDswD9hQyZuGDQ0H
	 ecvUMb12bss3ru8atkrOqY09abee77SgXldTvZlDm09+ggtnLuHB39sMZrbAzwv0Ca
	 K+TpJXAmk7f77fC8Z24/AtPaaGCpBSQ2ysplbAWV7Jv14Uoo7ZoMCS0WROyouvV4DH
	 MUHpb89PQmxxC4O1j+xwzgH3iwAEKSKtYn4+hdnqg9upbqjVeHRNT8azG2q7UVI4X2
	 WU88X4q2TDfkQ==
Message-ID: <sashiko-outbox-252152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: Avoid polling just for ID pin without
 OTG mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261206043129.1383610-1-wens@kernel.org>
References: <20261206043129.1383610-1-wens@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 04:59:15 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: sun4i-usb: data race on dr_mode in sun4i_usb_phy0_poll()
--

commit 1f5bbdcf708e3a86067fd33d7ce18d68f3e615ce
Author: Chen-Yu Tsai <wens@kernel.org>

phy: sun4i-usb: Avoid polling just for ID pin without OTG mode

This commit updates sun4i_usb_phy0_poll() to skip polling the ID pin GPIO
when dr_mode is not USB_DR_MODE_OTG.

> diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinne=
r/phy-sun4i-usb.c
> index e2fbf8ccf99e1..d136e4c0d8a3e 100644
> --- a/drivers/phy/allwinner/phy-sun4i-usb.c
> +++ b/drivers/phy/allwinner/phy-sun4i-usb.c
> @@ -441,8 +441,11 @@ static bool sun4i_usb_phy0_have_vbus_det(struct sun4=
i_usb_phy_data *data)
> =20
>  static bool sun4i_usb_phy0_poll(struct sun4i_usb_phy_data *data)
>  {
> -	if ((data->id_det_gpio && data->id_det_irq <=3D 0) ||
> -	    (data->vbus_det_gpio && data->vbus_det_irq <=3D 0))
> +	if (data->dr_mode =3D=3D USB_DR_MODE_OTG &&
> +	    data->id_det_gpio && data->id_det_irq <=3D 0)
> +		return true;

[Severity: Low]
Can this read of data->dr_mode race with sun4i_usb_phy_set_mode()?

sun4i_usb_phy0_id_vbus_det_scan() calls sun4i_usb_phy0_poll() after
releasing phy0->mutex, while switching the MUSB sysfs mode attribute
updates data->dr_mode under phy0->mutex on another workqueue:

CPU0 (system_percpu_wq)           CPU1 (system_wq)
sun4i_usb_phy0_id_vbus_det_scan()
  mutex_unlock(&phy0->mutex)
                                  sunxi_musb_work()
                                    phy_set_mode()
                                      mutex_lock(&phy0->mutex)
                                      sun4i_usb_phy_set_mode()
                                        data->dr_mode =3D new_mode
  sun4i_usb_phy0_poll()
    if (data->dr_mode =3D=3D ...)     <-- data race

Neither side uses READ_ONCE()/WRITE_ONCE() or a shared lock, so this
triggers a KCSAN data-race report.  Polling cannot be permanently lost
because sun4i_usb_phy_set_mode() requeues data->detect, so at worst this
causes one extra poll iteration.

Using READ_ONCE()/WRITE_ONCE() for data->dr_mode, or evaluating
sun4i_usb_phy0_poll() while holding phy0->mutex, would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206043129.1383=
610-1-wens@kernel.org?part=3D1

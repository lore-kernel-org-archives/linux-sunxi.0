Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318801;
	b=c+apFUDVY1Py2YYXw3Q96BhJkbT44Y50U+/qfVBUfb+kcdKo1pLYnrtvISc9Sm4Z0lSq
	 UX0g+m5zJqq7l51IIg5GW3XcGPBbIwh2KCt7F53Cj24aIQ35aJ4kBIMMWrKYVBvQlwjMm
	 CXnoN+Dx4I6PT+pHK7m8iWbY2jFltMPDBD+aW1vqHffdnCUoYyPK8CAB1kGrN+cLsIh6+
	 eYBf4b4QV17fLlfYjUhdRJR6s0icm4lWnwaZATNmZwKWoZ0Xy9AisdKHetL1A3CypBvfI
	 jgbG6ApHse8Yl1LTs+fNZrROHWjSSZsuofqGIotioNBj6ExYpjL8EcqfJpDFHHPDecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tvwV7YdArmOrWRCr73I6iKG6tffHc60tj3lUa54dK6s=;
	b=g+e2gh++eOvtoomq1S6ZJhrnSKq9kmsQuUzYecEnU34UMGkQeIQBMk2UyZm9lqV9Miib
	 F2KoyD3h2CFMJP3aEmz0qqtttuvZ7PbzC78YA4gBV1Qw3Ctj/ivGO5ED9A1Tng1yQKJ2q
	 MPjChqXSJjWn5diMheSFVTA0IkjjdH5qVeNg2d/uz6VtH9kC/RDaiYCglTI2nzHlP/HIm
	 VWGzqAI6abiVSKq1F28k/ThpTi145PtT1VstNHlZbeAaEtb1y8FVtaMCCbnId0cvNiH8o
	 KDYv40H0STCefylXMrnL/9v5Qa8DUtaEvrNDpEBOkvbMnRFIhDVYYdWICY8n7J4jP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WkwiE/XN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB935606A31D;
	Tue, 15 Dec 2026 07:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkwiE/XN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877D31F01565;
	Tue, 15 Dec 2026 07:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318800;
	bh=tvwV7YdArmOrWRCr73I6iKG6tffHc60tj3lUa54dK6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WkwiE/XNp49arpL699Ss7yrYPUnVViEuVkzhTMOg+InNpuajr/Orr1PDXEZrQYkyg
	 Sp4bR7zABls8XdooZZE/AcXj7029TVgfVH/5iqd0UXTVj/dN3UdMUI9VSB4u6kSmwN
	 rygchjz1rqxbztA7H/O76p0W+R706vAxtjAPJv/zim9szfg67hLSHX5YnLE7WIKM/w
	 0lzeFGLkfnKeI7uynqyF5x7USR0CIguPPxFeYrSa2mLtIE9l54hsxS6EMv5QFFdI4T
	 kejgeq5izFuiT9I7YaEoBYcroUaADIhBNptlLIGxyqwKF3ZkaMIbIiEUeBcqgWlt2H
	 2iHkB8IMlNmaQ==
Message-ID: <sashiko-outbox-270115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] usb: musb: sunxi: Unregister the extcon notifier
 in sunxi_musb_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261215-musb-sunxi-unbind-v3-3-b3c338e97f5f@gmail.com>
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-3-b3c338e97f5f@gmail.com>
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
Date: Tue, 15 Dec 2026 07:13:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: musb: sunxi: stale glue->flags and missing extcon sync
  on rebind
--

commit d3e696c714d9194a689006cecf9a2c05402856da
Author: Rajan Yadav <rajanyadav0307@gmail.com>

usb: musb: sunxi: Unregister the extcon notifier in sunxi_musb_exit()

This commit replaces devm_extcon_register_notifier() in sunxi_musb_init()
with extcon_register_notifier() and unregisters the notifier before calling
cancel_work_sync() in sunxi_musb_exit() and on the init error path.

> diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
> index c36e6a69f18f7..0eae788934ea8 100644
> --- a/drivers/usb/musb/sunxi.c
> +++ b/drivers/usb/musb/sunxi.c
> @@ -246,15 +246,19 @@ static int sunxi_musb_init(struct musb *musb)
> =20
>  	writeb(SUNXI_MUSB_VEND0_PIO_MODE, musb->mregs + SUNXI_MUSB_VEND0);
> =20
> -	/* Register notifier before calling phy_init() */
> -	ret =3D devm_extcon_register_notifier(glue->dev, glue->extcon,
> -					EXTCON_USB_HOST, &glue->host_nb);
> +	/*
> +	 * Register notifier before calling phy_init(). It is unregistered in
> +	 * sunxi_musb_exit(), as this runs again each time the musb-hdrc child
> +	 * is bound.
> +	 */
> +	ret =3D extcon_register_notifier(glue->extcon, EXTCON_USB_HOST,
> +				       &glue->host_nb);
>  	if (ret)
>  		goto error_reset_assert;
> =20
>  	ret =3D phy_init(glue->phy);
>  	if (ret)
> -		goto error_reset_assert;
> +		goto error_unregister_notifier;
> =20
>  	musb->isr =3D sunxi_musb_interrupt;
> =20
> @@ -263,6 +267,10 @@ static int sunxi_musb_init(struct musb *musb)
> =20
>  	return 0;
> =20
> +error_unregister_notifier:
> +	extcon_unregister_notifier(glue->extcon, EXTCON_USB_HOST,
> +				   &glue->host_nb);
> +	cancel_work_sync(&glue->work);
>  error_reset_assert:
>  	if (test_bit(SUNXI_MUSB_FL_HAS_RESET, &glue->flags))
>  		reset_control_assert(glue->rst);
> @@ -280,6 +288,12 @@ static int sunxi_musb_exit(struct musb *musb)
> =20
>  	pm_runtime_put(musb->controller);
> =20
> +	/*
> +	 * Before cancel_work_sync(), so new extcon events no longer queue
> +	 * the work.
> +	 */
> +	extcon_unregister_notifier(glue->extcon, EXTCON_USB_HOST,
> +				   &glue->host_nb);
>  	cancel_work_sync(&glue->work);
>  	if (test_and_clear_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
>  		phy_power_off(glue->phy);

[Severity: Medium]
Can rebinding musb-hdrc leave glue->flags stale and out of sync with
EXTCON_USB_HOST?

glue->flags persists in the parent sunxi_glue across child unbind/rebind.
sunxi_musb_exit() only clears SUNXI_MUSB_FL_PHY_ON, leaving
SUNXI_MUSB_FL_VBUS_ON and the host/phy-mode flags stale, and on rebind
extcon_register_notifier() does not replay the current cable state.

sunxi_musb_init() relies on phy_init() calling sun4i_usb_phy_init() to
re-run cable detection, but on SoCs where PHY 0 is shared with EHCI0/OHCI0
(such as H3, H5, and A64), usb_phy_roothub_init() keeps phy->init_count
non-zero across unbind and rebind, so sun4i_usb_phy_init() is skipped.

As a result, unbinding in host mode and detaching the cable before rebind
causes sunxi_musb_work() to see stale SUNXI_MUSB_FL_VBUS_ON and call
phy_power_on() in peripheral mode.  If a host cable is attached on rebind,
SUNXI_MUSB_FL_HOSTMODE_PEND stays clear and MUSB stays in peripheral mode.

Even when PHY 0 is not shared, sun4i_usb_phy_init() queues cable detection
asynchronously, so stale SUNXI_MUSB_FL_VBUS_ON can still trigger a transient
phy_power_on() before detection runs; similarly, an extcon event before a
failing phy_init() leaves host-mode flags dirty on error_unregister_notifie=
r.

Clearing the per-bind dynamic flags in glue->flags after cancel_work_sync()
in sunxi_musb_exit() and error_unregister_notifier, and syncing host-mode
state via extcon_get_state(glue->extcon, EXTCON_USB_HOST) after registering
glue->host_nb, would keep the state consistent across rebinds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-musb-sunxi=
-unbind-v3-0-b3c338e97f5f@gmail.com?part=3D3

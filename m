Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268299;
	b=dSwlToD2bTZnhhNZ2zkBEzs/heIDJ6EusbU8OWOajBHN7cTmqsK/AR26B4lNBgX6REyO
	 0U9bNjq6biaQuBnmzt0YCkLRT3yN9VAh2lIQL4jgSMW3pfad6X6Rc6tGvxrYcoUdZFhOm
	 jmKiffZES9/racUPoMut349qNzPNaPoULFrLSNbSToP8xAGnYMX/ktbqcIj+cscG7Q/DG
	 4V8D+A+PQvF0aA4LH8KoDpGXL5l3rBC5EdDEGAAdLpAyQrlkB53ZBCqWjbV/1iCERszF/
	 lvoj44uS0XsJlbRXl77Yo32W2Oz91zNP/keSja9B7QdmOrV8vNAICNGktd53pmiRhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=776CpvxRGQtq1HRrEDisXRO8bVNlrRSR7ssxlp3XWLU=;
	b=jKNoJTAD3C88MVv0QGVWqTiXfD64dUChKHK1fR4JoBTErEoiQUyObaoS8CSjiCUQkKCt
	 NxYBhrxheQSLaMRxfls0OBNJtGzr3ZYLW/RoD+H9wC/fxEgqwd0m4y8VY2TdCZLn08duc
	 WIrTBqoSV9uW++pH0MkLvEY4G6kZReo/XLU+s2UK6IATgNihuVApMgrb3dlXUfLnfPe77
	 nOVyIdgcQ0DIgNMMr6+QrLFJ8qcHqQ1Ts2ZWsNv0UhiX4JjIdUB9qqn1CevpVlsPSobj/
	 n0xWnPpLqvD9Uzk/+ySvdrJeD9fpUkGqqnwF8MOLT8qQc62SPp67n7v1by2mUj2j9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnV2nWuj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDBD606A6B5;
	Mon, 14 Dec 2026 17:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnV2nWuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52D11F01567;
	Mon, 14 Dec 2026 17:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268298;
	bh=776CpvxRGQtq1HRrEDisXRO8bVNlrRSR7ssxlp3XWLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnV2nWujNMZcp+dxbazRRX2rvCw3PUQpnP78/AGw7o5WJKTdd7Sh9GQqVjooBG/jI
	 jMAmhu/vjl+gukAnLpZ8odzf8gM2wx5hLRp8vD6Wqv/EGQGB4RjksmJVzgAHDxTiS1
	 cA9fj/d5xiMDxB5df6p7tLx4CrKt7m+G4b4kIA1JyFur8rDAhXyxXbR3WSN3PZ/CGv
	 Kc/B7k+WGcfXx1lzbhn1yhyEjuUnOPaP9JQm79hTN5W2j+x5Qqm8xnQKCnYo9JqjX2
	 oNCHa5M0es3Jc9QC54C3htjpfTpvIkqf5wDCIrC/9WbZGnJiRwnT1Ov5vOPT1efTf1
	 yYMklD0bdPSQg==
Message-ID: <sashiko-outbox-269121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: musb: sunxi: Unregister the extcon notifier
 in sunxi_musb_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261214-musb-sunxi-unbind-v2-2-a763be8ed68b@gmail.com>
References: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
 <20261214-musb-sunxi-unbind-v2-2-a763be8ed68b@gmail.com>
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
Date: Mon, 14 Dec 2026 17:11:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: musb: sunxi: sunxi_musb_exit() leaves
  SUNXI_MUSB_FL_PHY_ON set on unbind
--

commit 185ee6c48595628df151a3a5b74de3bc046c426f
Author: Rajan Yadav <rajanyadav0307@gmail.com>

usb: musb: sunxi: Unregister the extcon notifier in sunxi_musb_exit()

This commit switches the extcon host notifier in sunxi_musb_init() from
devm_extcon_register_notifier() to extcon_register_notifier(), and
unregisters it before cancel_work_sync() in sunxi_musb_exit() and on the
init error path so the musb-hdrc child can be unbound and rebound.

> diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
> index 285bb7d510a70..0f6eac9a159ce 100644
> --- a/drivers/usb/musb/sunxi.c
> +++ b/drivers/usb/musb/sunxi.c

[ ... ]

> @@ -280,6 +288,12 @@ static int sunxi_musb_exit(struct musb *musb)
>
>  	pm_runtime_put(musb->controller);
>
> +	/*
> +	 * Before cancel_work_sync(), so new extcon events no longer queue
> +	 * the work.
> +	 */
> +	extcon_unregister_notifier(glue->extcon, EXTCON_USB_HOST,
> +				   &glue->host_nb);
>  	cancel_work_sync(&glue->work);
>  	if (test_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
>  		phy_power_off(glue->phy);

[Severity: Medium]
Should this use test_and_clear_bit() to clear SUNXI_MUSB_FL_PHY_ON?

Now that musb-hdrc child rebind succeeds, glue->flags persists across
unbind and rebind because struct sunxi_glue lives on the parent device.
If the PHY was powered on before unbind, sunxi_musb_exit() powers it off
while leaving SUNXI_MUSB_FL_PHY_ON set.

After rebinding with VBUS off, sunxi_musb_work() sees SUNXI_MUSB_FL_PHY_ON
still set and calls phy_power_off(glue->phy) a second time when
phy->power_count is already 0.  That underflows phy->power_count to -1
and leaves later phy_power_on() calls unable to run phy->ops->power_on().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-musb-sunxi=
-unbind-v2-0-a763be8ed68b@gmail.com?part=3D2

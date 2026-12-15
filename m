Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318575;
	b=Y+/VCnZU7zKTXhZih2vNWvUL3HjTIC8UdaOw+fooHz+wVet7uHggCfrwZ5s5rp5TdApx
	 vm6wIRWKLHWeHLIJIYStI2h79CXod3Na5YAzEbGQR5vrdfwsyRunzuYMf018j0I10FNxu
	 MMFhNERD32aG36RlB6PHjurMiA8Z58tp978icNiQ3mfsdow2GmCfY2iuebJW9yDFpnTbO
	 3uQDcOWmiJ8vbNB1xpQcb3SwLMrv9U9dsNJbOYnCUYoMoQH5J+gv0iwW5iLc7nI04VKJN
	 kimq4z+hKSGfHfqqTNJEQqsC0hlGIt8TQRCIvqZv7ocD4C5QjzIQfGZC6RzQqGwBAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9x81RsZjEsui4YN6f/cwVp3++pNu/cGxlRDSm8NdWjw=;
	b=0hl9+W7b2DuCUL3oDouxc8Xxo8bpMje7+4CLUAeQ7Wgbl0i50gUOzvYbSnYOD7Nz1VP7
	 4JAA+4HYT4F8QE8x8aOWaSUQCdRF0zUl6FTL9e2n0o8OErS6R8ONX9kGJ/23jTwzA/3k7
	 R29R2TnkANUU9hQGVdtH4UxsZNDEx0ZHQOCY2pttSQEOFlrGuVAQPUj7nhziv3qKk5Hin
	 wCw8ID1J+kaDJhXTflq+vuevLPrO8zJeV9Fx40Fqev5iY6yPQhCqYybQm0wTXxwrjM+RU
	 IlWonvR7QrKnLeeDe+wkkQqYL8pINhEihlPcEX9pyyzL8F/cIj3Bo6srApC0FPQ4+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6ECQQkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A268606A31D;
	Tue, 15 Dec 2026 07:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6ECQQkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66F31F00936;
	Tue, 15 Dec 2026 07:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318575;
	bh=9x81RsZjEsui4YN6f/cwVp3++pNu/cGxlRDSm8NdWjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6ECQQkBsBPXGxmLKCTJD8Ha7h9vqQELOB7yhTOD8zbo2phaqnbvXJLAoQOlAkX6R
	 LlXasla7DtaV3sCYiSLgqs+UX/ZR72QCAvG8KvzZ7MKdgy0INNQZo7O+tmQ8mA+wD5
	 Z88pu6BvZjkMycbtTg/WVHJ1d/X/zaPwcsje+0O3VVtsTOi7eu4QBHY3hIBTjgMAdg
	 QGJhiaQmH5MjtXhRLmKsclQeo7Rap8vMjxyAnG7MVxvZinpvkiz+vBnHkzetGpBWG9
	 gqzUcUS7kKLdUfhDd4nsWB68x0+D22vE1UJ6o76ix6HLOySMqr+dQKwm+ffqwWp9Q6
	 Gep/nhSSu8PJw==
Message-ID: <sashiko-outbox-270112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] usb: musb: sunxi: Clear the PHY_ON flag in
 sunxi_musb_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261215-musb-sunxi-unbind-v3-2-b3c338e97f5f@gmail.com>
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-2-b3c338e97f5f@gmail.com>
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
Date: Tue, 15 Dec 2026 07:09:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: musb: sunxi: stale VBUS_ON flag causes spurious
  phy_power_on() on rebind
--

commit 83034bf7462e424cfa2e3983ff2a39f479ca37d0
Author: Rajan Yadav <rajanyadav0307@gmail.com>

usb: musb: sunxi: Clear the PHY_ON flag in sunxi_musb_exit()

This commit changes sunxi_musb_exit() to clear SUNXI_MUSB_FL_PHY_ON when
powering off the PHY, so a stale flag does not cause a second
phy_power_off() after rebinding the musb-hdrc child.

> diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
> index 285bb7d510a70..c36e6a69f18f7 100644
> --- a/drivers/usb/musb/sunxi.c
> +++ b/drivers/usb/musb/sunxi.c
> @@ -281,7 +281,7 @@ static int sunxi_musb_exit(struct musb *musb)
>  	pm_runtime_put(musb->controller);
> =20
>  	cancel_work_sync(&glue->work);
> -	if (test_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
> +	if (test_and_clear_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
>  		phy_power_off(glue->phy);
> =20
>  	phy_exit(glue->phy);

[Severity: Medium]
Can leaving SUNXI_MUSB_FL_VBUS_ON set in glue->flags cause a spurious
phy_power_on() on rebind?

Unbinding the musb-hdrc child in host mode leaves SUNXI_MUSB_FL_VBUS_ON
set because musb_remove() does not call sunxi_musb_set_vbus(musb, 0).
On rebind in OTG mode, sunxi_musb_enable() schedules glue->work, where
sunxi_musb_work() checks vbus_on !=3D phy_on before phy_set_mode() runs.

Because vbus_on is stale and phy_on is now cleared, sunxi_musb_work()
calls phy_power_on(glue->phy), energizing VBUS on a non-host port.  When
PHY 0 is shared with EHCI0/OHCI0 (phy->init_count > 0), phy_init() skips
sun4i_usb_phy_init(), leaving VBUS on with an extra phy->power_count.

Clearing SUNXI_MUSB_FL_VBUS_ON, SUNXI_MUSB_FL_HOSTMODE_PEND, and
SUNXI_MUSB_FL_PHY_MODE_PEND in sunxi_musb_exit() and syncing the initial
extcon host state on init would keep rebind consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-musb-sunxi=
-unbind-v3-0-b3c338e97f5f@gmail.com?part=3D2

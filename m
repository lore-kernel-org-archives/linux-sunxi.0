Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028559;
	b=q23MWB/u2hM3lxizB7ZGnDCOKlzd8IsoULYX8801nmeDIERvbTlJBbBBuJq11dBVnoUe
	 49sXT2godkwJxO7a4x+ORoyqX/MiUexnhP3C92oMKFmiH5uK3G1bkqN19XK6n4Lu0mSCE
	 gcowiEysBxKn8jGnVhQaPROtcAMGFHVYkmn/xLvi1JGoAQQ2UrYIuf6bC+NAA+9zeR2of
	 Mr4pbz1cvgR4qA93gb2/5payg8rGuKBBFDQCC5y964alPByO8RxXPp5fDY+5Uefm7eviH
	 2lqKKNOKNBYag8anGcKyTzgvbQ0N1ehiuhEOKYYsf0f8sUnqkDypmfdtz6rzgVese5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=R5MJSD/OdLBZV8OJxzjvx/D0d0GBVCR5BkG/OAcIVf4=;
	b=3IP1qJ5rXb3DZ5TBLXDgTusZFYP1AxKDX/gnzpubEHMK8hLYBrW674NVq4sI/OtyQOr4
	 j8OzVguHysiABnoLWhglLCWjqvDBf+jnAdcauz3fGuTzWjAO4ztB+gpaKgn1WhjtBD101
	 eYxTzSDfK5zUaQusNETR+oGoEvyzAK0Kn1JPPsVBGb0qzssQw2FSOvY8aDIJR8LB4r6/h
	 ciauAfDDIbYEgwKJqcakta2xFIKUZJtU0qY98ZLX+wjtHI5r/OHha1VrgKEGJB8QtqxDg
	 OIt9qwvZATi9+albTCQ5xgpKgvNzNfjJxgsYNwjXmmUqeeRuYGN7Ob7R/E0Zey5TneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB9X1zE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6B2606A31A;
	Wed, 23 Dec 2026 12:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB9X1zE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC711F000DC;
	Wed, 23 Dec 2026 12:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028558;
	bh=R5MJSD/OdLBZV8OJxzjvx/D0d0GBVCR5BkG/OAcIVf4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dB9X1zE+S/3pTBd1n7piGLJLQLv2jmF9aZqUkPWXHdV8tds5Ahv17XS+VDx/51EVy
	 P4O5S5/WtTL1LRoqXcVRkPFrWtT/eIgJ6MTja0ycqfJFVKeggoSaMbJX8hCbOXHLSV
	 7S3twd37p33oEbe41k2GOnMKfbSqzpAYOYhw8g18J2CtvxZpsi65KzM0Cli1iGdzPb
	 y0Ne7R0cBGw+v8kWcq5fEFkaPQBCTGBrGSXOzfwb1hOjOV8Tofk/Qge8cYe1g93fWj
	 jkqca0APIVg/lC7nvtFKeDCMbbJBbKjqmztcwW6QiujZbtNAGLBrLrOj9jf9e5h/rn
	 Kem6evWKh8usA==
Date: Wed, 23 Dec 2026 17:52:27 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: admin@roadbobek.com
Cc: Bin Liu <b-liu@ti.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, Hans de Goede <hansg@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Maxime Ripard <mripard@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 2/3] phy: sun4i-usb: Assert PHY resets in
 sun4i_usb_phy_probe()
Message-ID: <ayu7qCUQviBKwWhL@debian>
References: <20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com>
 <20261125-usb-sunxi-reset-fix-v3-2-855c43694f78@roadbobek.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125-usb-sunxi-reset-fix-v3-2-855c43694f78@roadbobek.com>

On Wed, Nov 25, 2026 at 02:11:17PM +0000, Bobek Brzeczyszczykiewicz via B4 Relay wrote:
> From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
> 
> When a bootloader initializes USB before booting Linux without first
> tearing down the controller, phy->reset may already be deasserted when
> Linux probes the USB PHY driver.
> 
> Because reset_control_deassert() alone is a no-op on an already
> deasserted reset line, stale USB PHY state can persist across the
> bootloader-to-kernel handoff. Asserting phy->reset inside
> sun4i_usb_phy_init(), however, could disrupt active PHYs on SoCs with
> needs_phy2_siddq (such as the Allwinner H616), where PHY0, PHY1, and
> PHY3 depend on PHY2 remaining out of reset once enabled.
> 
> Request exclusive reset controls via devm_reset_control_get_exclusive()

Why? devm_reset_control_get() is already calling
devm_reset_control_get_exclusive() internally. So this change is mostly a no-op
and doesn't belong to this patch.

> and assert all PHY resets in sun4i_usb_phy_probe() before registering
> the PHY provider so every PHY starts from a clean reset state before
> any consumer calls sun4i_usb_phy_init().
> 
> Tested on an Allwinner A33 Q8 tablet (Laser MID-786).
> 
> Fixes: ba4bdc9e1dc0 ("PHY: sunxi: Add driver for sunxi usb phy")
> Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
> ---
>  drivers/phy/allwinner/phy-sun4i-usb.c | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
> index f26eed0db17e..a62558124d2d 100644
> --- a/drivers/phy/allwinner/phy-sun4i-usb.c
> +++ b/drivers/phy/allwinner/phy-sun4i-usb.c
> @@ -787,7 +787,7 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
>  			continue;
>  
>  		snprintf(name, sizeof(name), "usb%d_reset", i);
> -		phy->reset = devm_reset_control_get(dev, name);
> +		phy->reset = devm_reset_control_get_exclusive(dev, name);
>  		if (IS_ERR(phy->reset)) {
>  			if (PTR_ERR(phy->reset) == -ENOENT)
>  				break;
> @@ -855,6 +855,25 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
>  	}
>  	data->num_phys = i;
>  
> +	/*
> +	 * Assert reset on each PHY before they get deasserted in
> +	 * sun4i_usb_phy_init(), in case the bootloader left them active.
> +	 */
> +	for (i = 0; i < data->num_phys; i++) {
> +		struct sun4i_usb_phy *phy = data->phys + i;
> +
> +		if (data->cfg->missing_phys & BIT(i))
> +			continue;
> +
> +		ret = reset_control_assert(phy->reset);
> +		if (ret) {
> +			dev_err(dev, "Err asserting reset on PHY: %d\n", ret);

"Error asserting PHY reset"

> +			return ret;
> +		}
> +	}
> +
> +	usleep_range(10, 20); /* hold PHY in reset briefly */

Why do you need the delay here?

- Mani

-- 
மணிவண்ணன் சதாசிவம்

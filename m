Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354601;
	b=C0mquOcmqaevO0tuYRHdBCpEExJ5RuloZL75Qt2t+CmABofMDWUu7PWllL+E8RDlGoo2
	 BwVZpHbRM/4vFnXS3RjMUJUPM4Dx8dziZDuJT0zLrQF/CIrY7BD+4IufqxTLmezPbK0Hk
	 G22t2shGBTot8VDGteBhu2NDzsL/ISLv3YitQKHq/kHX0aDTE5BCajbIyjUvy326R9f9S
	 g5xUtaQHNkeuD9ruCtq1tdBkkc9bOYDfy8UnnOJKZz9Qtlg0Eth3D2lncDNjUiQcpkuES
	 O1ZheIVJNrA3+EAZOC5th5XgXbTiFFI0odwRBXpvd1A15nToF1n0a4upwcL34tUL48Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Dvia8DZymqTwZjNQn4D642W9uXFgkYr5yGNh4lp1IxI=;
	b=WWbMH8h3+Kw6/OpA0csNbTPfak2bptpngjgOQMxwSV1l1qW+Wihcrweq8nIwcNI+HlEQ
	 F+Y96ObYhw+8j3718W06NYuU/mhqBg1AgtpzIgbZoFkOHt1dhDH1aUKz6Uqz03z1+v4RC
	 qH1rRtUjGYNtF4nBWduTPd0sYEJY3D8HH6UcaCx79DPmLZZp0NdNTXno3ZMOMflAd8jrB
	 I+oZyg4f8+WCdRruRBSJaYBZDH6Roepks5O87sMGzlFyXpcbffy4mKxrnucVpdG42SqK0
	 S/Zpl+5dnA7nKIk/8765p8GjyIlNEDclQ3Eg9svc+hF0r1kNKxyDbsQPW6785G4d00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vw2LFmzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015CF606A32D;
	Fri,  4 Dec 2026 03:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vw2LFmzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0629A1F000C2;
	Fri,  4 Dec 2026 03:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354600;
	bh=Dvia8DZymqTwZjNQn4D642W9uXFgkYr5yGNh4lp1IxI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vw2LFmzXardasZ97N8qXIxhj8bdjsm5fDtnsKx66H371xsDHuTtXVP+Vvs/uW6gNB
	 wT/EV1ZkgHwrFCX7S1Jt9Y69Q6TPmdZSg8u7L1eAvH6Andf/MMpSOcEYDwvXdALnIb
	 M+Szzcw43WctjfriFeiFOXC7ta6tBUhPhcGqAiZk=
Date: Thu, 3 Dec 2026 18:49:19 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: admin@roadbobek.com
Cc: Bin Liu <b-liu@ti.com>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Hans de Goede <hansg@kernel.org>, Felipe Balbi <balbi@ti.com>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 1/3] usb: musb: sunxi: Assert reset before deasserting
 on init
Message-ID: <2026120358-doorbell-isolation-91c8@gregkh>
References: <20261123-usb-sunxi-reset-fix-v2-0-4e51d3a64964@roadbobek.com>
 <20261123-usb-sunxi-reset-fix-v2-1-4e51d3a64964@roadbobek.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-usb-sunxi-reset-fix-v2-1-4e51d3a64964@roadbobek.com>

On Mon, Nov 23, 2026 at 06:54:07AM +0000, Bobek Brzeczyszczykiewicz via B4 Relay wrote:
> From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
> 
> When a bootloader such as U-Boot (for example with
> CONFIG_USB_MUSB_HOST=y) initializes MUSB and boots Linux without
> stopping USB first, the controller reset line is already deasserted at
> probe time.
> 
> In that case reset_control_deassert() in sunxi_musb_init() is a no-op
> and stale MUSB register state persists across boot. On Allwinner A33,
> MUSB stays wedged in a_wait_bcon with DevCtl=0x99, Power=0xf0, and a
> frozen Frame counter even across hot-unplug and replug.
> 
> Request exclusive reset control via devm_reset_control_get_exclusive()
> and assert glue->rst briefly before deasserting it when
> SUNXI_MUSB_FL_HAS_RESET is set so MUSB starts cleanly.
> 
> Tested on an Allwinner A33 Q8 tablet (Laser MID-786).
> 
> Fixes: 132e23775779 ("usb: musb: sunxi: Add support for musb controller in A31 SoC")
> Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
> ---
>  drivers/usb/musb/sunxi.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
> index a17b1c150626..5f63d519237b 100644
> --- a/drivers/usb/musb/sunxi.c
> +++ b/drivers/usb/musb/sunxi.c
> @@ -9,6 +9,7 @@
>   */
>  
>  #include <linux/clk.h>
> +#include <linux/delay.h>
>  #include <linux/err.h>
>  #include <linux/extcon.h>
>  #include <linux/io.h>
> @@ -239,6 +240,8 @@ static int sunxi_musb_init(struct musb *musb)
>  		goto error_sram_release;
>  
>  	if (test_bit(SUNXI_MUSB_FL_HAS_RESET, &glue->flags)) {
> +		reset_control_assert(glue->rst);
> +		usleep_range(10, 20);

fsleep()?

And check the result of reset_control_assert()?

thanks,

greg k-h

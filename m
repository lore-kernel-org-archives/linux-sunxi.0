Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.181.215.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471699;
	b=dQLu/A7MC6Ry3XM0RLOMDRV1ErMqj92ryr3uyjHiJKVAPGA4K6doO4osHb7qnQkL11XA
	 iJ3QVIYbKM6MDg7FSwk4TSg2QQN9VsBTiZOhECGP/VK82MBqZESGmrJ4ZEOasMjoqPIhw
	 TMU3gNKx17mZaYgNH/XNerQTfAX8BwewsA1xH9zhX3oPwyMPYsYfdgr0GLRTnrpuvaClL
	 nbi/0Jb9+C7zhGQaN8O1RozWKy3a1T+lmB7WH+ZwRS5aRrQABYQWLiR+QGLzDrKdCE3PL
	 1RjLmIJdz+kCO12OmPEd0ZpYn7zBId42dLfsXiMJ7gaa8OozoMP2mrPS8GYGPVa1whQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471699;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:X-My-GPG-KeyId:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JimwLdCQzo6PIt50aVNLi1ueKfp8FqUZ8kcWLLkiM2I=;
	b=FMktlY9yY9Yh85SscTC0wJ3dxr0I1+Dd9rMaUvmdRY+Ug3f4ILLv642/FUxS7YWGFFYE
	 +eWqmoj2TlB5c89p56AbMjXqlCPkpkGWufkqsMqUsAKzT+rXexfyVWl5ZdGz82a55QT7t
	 zgrOuDbR1dAQ0CC1vMEy28IU6BsBtm9383Lw7mxItv1vEomeNn7uL/Si+1aNXlaFNOGo4
	 wUsqT4JPcQAOXf5kk1xwtVdmj2yUMbkRjClXie7yHdXyalUZ3BXNHZ+4qHqLCVbOH8Zb+
	 npOiivTrn5+hkuHAYaP50M1PiPhqjK3CdNgH5oFkwO54AEYAfvoIIrDbOt5th5XBR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xff.cz;
	spf=pass smtp.mailfrom=xff.cz;
	dkim=pass header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=Okffb2zK;
	arc=none smtp.remote-ip=195.181.215.36
Received: from vps.xff.cz (vps.xff.cz [195.181.215.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D34606A322
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 11:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xff.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xff.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=Okffb2zK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xff.cz; s=mail;
	t=1796471688; bh=4oJRESra5KLy5cp0kaZAK/6QuF3odg6CRvDneYWQrJU=;
	h=Date:From:To:Cc:Subject:X-My-GPG-KeyId:References:From;
	b=Okffb2zKMYoCJrllJvkWPrRcfkS2dvHzdOt6qBbfNbtsumKt2T4Hawz7Gy381zlqq
	 ulJhaomHCn1naQu8wnKo02QF65DQnWOOpQlE/5TCXlL0vDV7B0edyHUx7c8vVLcpPs
	 9+kXI+Hx7uNgwqDCLQYzVFASzEJTRgyc2xw3Ynos=
Date: Sat, 5 Dec 2026 12:54:48 +0100
From: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Cristian Filipescu <filipescu.cristian@gmail.com>, 
	=?utf-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 7/9] arm64: dts: allwinner: h6: orangepi: Drop unused
 usb0_id_det-gpios
Message-ID: <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
Mail-Followup-To: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>, 
	Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?utf-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
X-My-GPG-KeyId: EBFBDDE11FB918D44D1F56C1F9F0A873BE9777ED
 <https://xff.cz/key.txt>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-8-wens@kernel.org>
 <20261205120946.6c6c953e@ryzen.lan>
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
In-Reply-To: <20261205120946.6c6c953e@ryzen.lan>

On Sat, Dec 05, 2026 at 12:09:46PM +0100, Andre Przywara wrote:
> On Sat,  5 Dec 2026 01:12:57 +0800
> Chen-Yu Tsai <wens@kernel.org> wrote:
> 
> > All Orange Pi H6 boards force usb2otg to host-only mode because USB0
> > VBUS is hardwired to 5 V. In host mode, phy-sun4i-usb never reads
> > usb0_id_det-gpios, and because H6 Port C has no interrupt support,
> > specifying PC6 or PC15 only forces unnecessary periodic polling (in
> > addition to conflicting with eMMC on PC6 for boards with eMMC).
> > 
> > Drop usb0_id_det-gpios from sun50i-h6-orangepi.dtsi and remove the
> > board-specific override and deletion from Orange Pi 3 and 3 LTS.
> 
> Shame that the 5V supply line is hardwired to the micro-B(!) port,
> but that's from the era of micro-USB power supplies. And we indeed
> declare the port as host-only already, so ID-det GPIO is pointless.

You can use/power Orange Pi 3 from microUSB port and use it in
otg/peripheral mode. ID-det is not pointless. It's how I do recovery without
network. ;)

I have adbd running on the OTG USB port, and this would break it. I patch
dr_mode via fdtput during install. Having to patch usb0_id_det-gpios back in
would be way more annoying, since it's not just a string.

Anyway, just saying that there's nothing inherently unsupported about
having otg enabled instead on orange pi 3. Just don't connect anything
else to the board.

It'd make more sense to just enable dr_mode = "otg" instead. Maybe with
a comment. In any case, connecting power supply while having board powered
from microUSB is risky regardless of dr_mode value.

Thanks,
	o.

> > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only drop
> > usb0_id_det-gpios from usb2phy.
> > 
> > This patch and commit message were drafted by Antigravity (AI coding
> > assistant) based on the board schematics and user direction.
> > 
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> 
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> 
> Thanks,
> Andre
> 
> > ---
> >  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 4 ----
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 4 ----
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 9 ++++++---
> >  3 files changed, 6 insertions(+), 11 deletions(-)
> > 
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > index 0d1a899a7446..a571fb1adf89 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > @@ -109,10 +109,6 @@ &mmc2 {
> >  	status = "okay";
> >  };
> >  
> > -&usb2phy {
> > -	/delete-property/ usb0_id_det-gpios;
> > -};
> > -
> >  &usb3phy {
> >  	status = "okay";
> >  };
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > index 1b2181ce603d..27bba0455093 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > @@ -106,10 +106,6 @@ bluetooth {
> >  	};
> >  };
> >  
> > -&usb2phy {
> > -	usb0_id_det-gpios = <&pio 2 15 GPIO_ACTIVE_HIGH>; /* PC15 */
> > -};
> > -
> >  &usb3phy {
> >  	status = "okay";
> >  };
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > index f77a6c496a75..7e97d72a7bfa 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > @@ -286,8 +286,7 @@ &uart0 {
> >  
> >  &usb2otg {
> >  	/*
> > -	 * OrangePi Lite 2 and One Plus, where this DT is used, don't
> > -	 * have a controllable VBUS even though they do have an ID pin.
> > +	 * OrangePi H6 boards don't have a controllable VBUS on USB0.
> >  	 * Using it as anything but a USB host is unsafe.
> >  	 */
> >  	dr_mode = "host";
> > @@ -295,7 +294,11 @@ &usb2otg {
> >  };
> >  
> >  &usb2phy {
> > -	usb0_id_det-gpios = <&pio 2 6 GPIO_ACTIVE_HIGH>; /* PC6 */
> > +	/*
> > +	 * USB0 ID detect (PC6 on One Plus and Lite 2, PC15 on Orange Pi 3;
> > +	 * absent on 3 LTS) is not assigned because usb2otg is forced to
> > +	 * host-only mode and Port C has no IRQ support (causing polling).
> > +	 */
> >  	usb0_vbus-supply = <&reg_vcc5v>;
> >  	usb3_vbus-supply = <&reg_vcc5v>;
> >  	status = "okay";
> 

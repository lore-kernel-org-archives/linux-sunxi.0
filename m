Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844919;
	b=wnU9xWW3VYvNLo35csZM1Zf0mVLxgv4gnYwFtUnWfiIz2kJRXyL+6Vv4e+6F4IumXJRd
	 qz03tRn9Sd69Nra6mdOxWGLEomQebZvXXMs4XHBfDhAD7ZvvIxOTfTx9Xi8zBKWnO4r3/
	 FXIW/Ybm2IrJTREmhdjQsc+vpNCYnIAk/ubaY4PInz2DfXT8+g0ID5RZPaa803G207mb7
	 XNlYvoROWfcXk5RI5+hSaCuIOzlJM3c/OpuH4H75lTkWXgp48LN+e1Q/BRSdBPE76dH+c
	 E+4vMahwb8KIji+9LBmzlD6seaUJSO95CqTDWNB1wWyzD02gmcYqYSJ9f0UhqlyQH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844919;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=enHlP2cNvufkQk+xInwwIW5EZPJilGTHLqVUA8Y3eqo=;
	b=xX0ekuaiyqHzSatf68AFu07oTqoRSFlPslb8wC17rtvDTJjl8DC7dtRNtxL+hPMHnX8n
	 TwsESjVZLyhLOcWWfe05BUIg8jsik4WynvxduR8fxmFzLYu34JhDoI7T1v2SblMysDa6G
	 ycizcIzlIfC99rWzs3yrw11bT+EyqKG4Cv47lx99s0ImlBi5M3ASnEl8i1WfrrxpBDSxR
	 1gpHm1vUqOTlzHVvSUKDfqm+q1Cybs/l2eNR/EdQx5Iaf+51bD3z1Av2FyNjz4TUs4mhb
	 U1aND/OxfRSFZsr7y/yyLkvMpuzmM/X89Xq4gYsKZGD3kew1nhZOT4YXYyWs0uhC9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G9C9FYle;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4A9D606A33C
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 09:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A9D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G9C9FYle
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0006E1576;
	Mon, 21 Dec 2026 01:21:54 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6CF153F85F;
	Mon, 21 Dec 2026 01:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797844917; bh=enHlP2cNvufkQk+xInwwIW5EZPJilGTHLqVUA8Y3eqo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=G9C9FYlek/uGFkpyys/VTvM5O1nvXQ6UwXog+Ywthyn0n7eADTuhLnQ8s4zbiKcq3
	 8qNRjRDoA/lKDHX6DepnFWZ5ogux+cJ0EAB1bzDidDx4dYUGOTdEOEpzTuNWT167gR
	 VHMCC2whxL2USgzmcs00reQuZk3lw27Pz7Zc1BL0=
Date: Mon, 21 Dec 2026 10:21:22 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern	
 <stern@rowland.harvard.edu>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Paulo
 =?UTF-8?B?Sm9zw6k=?= Rolim Braga Filho	 <paulojjj@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>, linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
Message-ID: <20261221102122.64f4fbe8@ryzen.lan>
In-Reply-To: <86bc7221653b19ef4d6e9050cc0ba6b07ea81302.camel@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
	<20261220223254.3478569-2-alastair@d-silva.org>
	<20261221012958.49b9dcef@ryzen.lan>
	<86bc7221653b19ef4d6e9050cc0ba6b07ea81302.camel@d-silva.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 21 Dec 2026 11:41:15 +1100
Alastair D'Silva <alastair@d-silva.org> wrote:

Hi,

> On Mon, 2026-12-21 at 01:29 +0100, Andre Przywara wrote:
> > On Mon, 21 Dec 2026 09:32:47 +1100
> > Alastair D'Silva <alastair@d-silva.org> wrote:
> >=20
> > Hi,
> >=20
> > > Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > > controllers.
> > >=20
> > > Each controller uses its peripheral clocks, resets, PHY, and the
> > > MSI-Lite2 power domain for MBUS DMA access.
> > >=20
> > > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > > ---
> > > =C2=A0.../usb/allwinner,sun60i-a733-ehci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 78 +++++++++++++++++++
> > > =C2=A0.../usb/allwinner,sun60i-a733-ohci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 73 +++++++++++++++++
> > > =C2=A02 files changed, 151 insertions(+)
> > > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwin=
ner,sun60i-a733-ehci.yaml
> > > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwin=
ner,sun60i-a733-ohci.yaml
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a=
733-ehci.yaml
> > > b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.ya=
ml
> > > new file mode 100644
> > > index 000000000000..51d46b576b2c
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehc=
i.yaml
> > > @@ -0,0 +1,78 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.ya=
ml#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: Allwinner A733 USB EHCI Controller
> > > +
> > > +maintainers:
> > > +=C2=A0 - Alastair D'Silva <alastair@d-silva.org>
> > > +=C2=A0 - Chen-Yu Tsai <wens@kernel.org>
> > > +=C2=A0 - Jernej Skrabec <jernej.skrabec@gmail.com>
> > > +=C2=A0 - Samuel Holland <samuel@sholland.org>
> > > +
> > > +allOf:
> > > +=C2=A0 - $ref: usb-hcd.yaml#
> > > +
> > > +properties:
> > > +=C2=A0 compatible:
> > > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun60i-a733-ehci
> > > +
> > > +=C2=A0 reg:
> > > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > > +
> > > +=C2=A0 clocks:
> > > +=C2=A0=C2=A0=C2=A0 items:
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Companion OHCI AHB bus=
 clock
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: EHCI AHB bus clock
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Companion OHCI 12 MHz =
module clock
> >=20
> > But having just three clocks would be supported by the existing generic
> > binding? So in this case Rob's comment on v2 to use a separate binding
> > wouldn't apply, since he was apparently aiming at not wanting to
> > support more than 4 clocks?
> >=20
> > The fact that patches 2 and 3 do not add anything to the driver code
> > except the compatible seems to support that.
> >=20
> > So can't we use the existing generic binding, add the platform
> > specific compatible, but keep the generic fallback? This would also
> > mean no driver changes at all - as we always did in the past with new
> > Allwinner SoCs, at least for the host controller part.
> >=20
> > Cheers,
> > Andre
> >=20
>=20
> Yup, your right.
>=20
> I will wait for any other review comments on v4, then switch back to the
> generic bindings with the generic-ehci/generic-ohci fallbacks and drop the
> driver patches in v5.

Thanks, but maybe wait for a few days to see if Rob has something to
say.
And anyway, we have just entered the merge window, so hold back with
sending new revisions until after -rc1 is out. That gives you a more
solid base to rebase on, and avoids the flaky linux-next base and list
of prerequisites.

Cheers,
Andre

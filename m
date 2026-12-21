Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813681;
	b=dg0vDLRbPYpFn5KYc7FbC+SpBSnG06+0yblqc3qVRddtz5rjuO00zmXFzqfGI7T4fZOa
	 J36GLsO4wioO3Tikq+AKNRLW6wvG6yj6MrHfdarhZsTT1NSfy+RgRldDOJ7xUJ3gWlrgo
	 taxSevkl1qol7xt9UZLMq98P3aNepyaaVcUZ1d5brUGYikmXTIkViJ2aolgf0nlhjOvYO
	 jRFCJ1HAigaB4x2I1C2oEZuL8pgWH0hyYRfbKdRZEiLQJIx9dDTXfGi2GBne6QC63hzLD
	 sDF7dmcJ9Zu0PR9EfX+GWFDXUZzDZhAi1JxNZildY5ZhmqlJw+Zk2WE8lSiIkZ+8aXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813681;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zkqXHvY28LYooX9GGG92orwp/I4h832YSw3bR53BCbc=;
	b=WF9HSSpAAZn4HZJDeASy1Vxh1zirmcfESwBglHahq3uoB3bGeyots7cjTeHAsZ29qJWg
	 sbVal97Lip/7EE4Or7pPWN/uSZ4uvSlQeHm2/4BlM4naC0ONp6eIXhk2U3v6qkEZshwGA
	 I8NHPQrhGWMnePMVOrU25UJaHF7zAR+pOacjyz2OVaL1DGa5ewmF57vCPK19vjD3ZdpZ5
	 u6SSGl3ztDT6LCrDWwd2WckT+cmRxjNlMgZBQTTp4BUrMyT7XRdNUKNOxSrBHF3HUfvIM
	 EQzMFJsuJ/eKsVA0bgbU008MIaholki0gKfDBJFXEsTznDvbF9am464gx6celjR//Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ElDytkNL;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B9606A31A
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ElDytkNL
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 8C01140105;
	Mon, 21 Dec 2026 11:41:15 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797813675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=zkqXHvY28LYooX9GGG92orwp/I4h832YSw3bR53BCbc=;
	b=ElDytkNLsCAueZVW6CUs0F1TF0Ttu5XwOVBlYhd6QBw0DQYrtcmTAlAfgnM76dRnqzL6q2
	zz1ULkLL3S2oQFxlNBc+ZRb7URgaK5lMQ7i4+EAGEUt990eAMaZ/Jt36gEN9KtxysInwc0
	PX/9LZSCDmVY3/3m7b8U6UNBGmFQ896dApWGallkrtKrYdtCxxuP3R3o6Z00ucgdwPM0Mm
	dR8L5FLmTf84QnGR24/8dbMrBtY+Z1wo2bhdNb4ehjr1zGjp8GH+3h7Vj2dv7Ua6Hp7g50
	+iTi3UP6puHYdd7OIs+uJvdk+Ergx8zy16IDklnACvynod86Qr4Pyvf6/PMq4g==
Message-ID: <86bc7221653b19ef4d6e9050cc0ba6b07ea81302.camel@d-silva.org>
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
From: Alastair D'Silva <alastair@d-silva.org>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>,  Samuel Holland <samuel@sholland.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern	
 <stern@rowland.harvard.edu>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Paulo
 =?ISO-8859-1?Q?Jos=E9?= Rolim Braga Filho	 <paulojjj@gmail.com>, Arnd
 Bergmann <arnd@arndb.de>, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 11:41:15 +1100
In-Reply-To: <20261221012958.49b9dcef@ryzen.lan>
References: <20261220223254.3478569-1-alastair@d-silva.org>
		<20261220223254.3478569-2-alastair@d-silva.org>
	 <20261221012958.49b9dcef@ryzen.lan>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-21 at 01:29 +0100, Andre Przywara wrote:
> On Mon, 21 Dec 2026 09:32:47 +1100
> Alastair D'Silva <alastair@d-silva.org> wrote:
>=20
> Hi,
>=20
> > Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > controllers.
> >=20
> > Each controller uses its peripheral clocks, resets, PHY, and the
> > MSI-Lite2 power domain for MBUS DMA access.
> >=20
> > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > ---
> > =C2=A0.../usb/allwinner,sun60i-a733-ehci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 78 +++++++++++++++++++
> > =C2=A0.../usb/allwinner,sun60i-a733-ohci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 73 +++++++++++++++++
> > =C2=A02 files changed, 151 insertions(+)
> > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwinne=
r,sun60i-a733-ehci.yaml
> > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwinne=
r,sun60i-a733-ohci.yaml
> >=20
> > diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a73=
3-ehci.yaml
> > b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
> > new file mode 100644
> > index 000000000000..51d46b576b2c
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.=
yaml
> > @@ -0,0 +1,78 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.yaml=
#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Allwinner A733 USB EHCI Controller
> > +
> > +maintainers:
> > +=C2=A0 - Alastair D'Silva <alastair@d-silva.org>
> > +=C2=A0 - Chen-Yu Tsai <wens@kernel.org>
> > +=C2=A0 - Jernej Skrabec <jernej.skrabec@gmail.com>
> > +=C2=A0 - Samuel Holland <samuel@sholland.org>
> > +
> > +allOf:
> > +=C2=A0 - $ref: usb-hcd.yaml#
> > +
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun60i-a733-ehci
> > +
> > +=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 clocks:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Companion OHCI AHB bus c=
lock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: EHCI AHB bus clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Companion OHCI 12 MHz mo=
dule clock
>=20
> But having just three clocks would be supported by the existing generic
> binding? So in this case Rob's comment on v2 to use a separate binding
> wouldn't apply, since he was apparently aiming at not wanting to
> support more than 4 clocks?
>=20
> The fact that patches 2 and 3 do not add anything to the driver code
> except the compatible seems to support that.
>=20
> So can't we use the existing generic binding, add the platform
> specific compatible, but keep the generic fallback? This would also
> mean no driver changes at all - as we always did in the past with new
> Allwinner SoCs, at least for the host controller part.
>=20
> Cheers,
> Andre
>=20

Yup, your right.

I will wait for any other review comments on v4, then switch back to the
generic bindings with the generic-ehci/generic-ohci fallbacks and drop the
driver patches in v5.

Cheers,

--=20
Alastair D'Silva

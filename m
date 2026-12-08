Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764687;
	b=lqqowVriG2JQ4ojCDh8acu0yBUVar/9G/YenbVenHHmsiUoWvxasjfJ1orVkSFKZQ+sh
	 gRrqg6Iyx3nnIZ0KhyjezIfWRCREea8Aquj80RadclMDOonfeaA4TVBOKZRDAbV6aoXet
	 5hrgXG054zGu4smUdEK5b9gOjkOARcoz6C6CwLyqOke1OA+KeSll3M4/aRIrFd9KZ5W/h
	 q2Y8qi6EdqC2H6bT55k2KxnAbWO3amRGSqVe4ZPg2meZro7nXIp88CMb/eXDdkKvBn/5q
	 asi0r9EirlLZxuynDx+2ZVEH4si363WBLjd9oZbVlWEkhNiPKib+Qu5NwmIlckKPFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764687;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=bh27L4EE43ohx9MDqWvrmN4yCR6MWyOzU+MFVR/Q1pk=;
	b=5F+t4c6bztC+OX3ErDtoFCIgz2OszBPNAT3p21x9xH8mXCaAHioCezfSNxzqL5iXbPhN
	 3Ecc+MZEV2Ii5/fL7XvZgaKRvVqPMfEUo6oIsb/1jG8lD2YTOiu7XulGYY8KcaUEdVGE5
	 qZDoJKzhqTMM2u2XkKPT7PDI+HyxWSQxwopX3wGkPrgED/2LQ4auQNFx5nWUU1vhMYQbI
	 XKwoptgwUpGa3skshlpkTkLmrs6ZclaM119IH/WeqzVOvBIT4BQ4c7fsx3hj0IDdq1Hkf
	 Gwn7wXfbkRNASd3nYAGt8cTcSq09dyc4k5LTnKcIEMG+d2WFVvOGxWmq1N/YPVw6WYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=OS0ek5Jd;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C12606A31D
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 21:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=OS0ek5Jd
Received: from turing.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id C00B740175;
	Wed,  9 Dec 2026 08:17:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796764675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bh27L4EE43ohx9MDqWvrmN4yCR6MWyOzU+MFVR/Q1pk=;
	b=OS0ek5JdRvjqqXQeWVZNlZZdLkZQZdqg78gZQJu5nhvZ8hcUFEkmRreSf65opi1s8VdPN/
	4cqfK/VWIMaHVAGeO3kt4VmMhRyBaWm6A75Ir8bm4Pbnw0GyLac5zT9acZimKUmboB6/em
	LZXW5R6BJEfdgf446AZTulbWdz4yPNOOpHrj/JF3gLiZajalKiNEHBR2RM2IA2/YkQA/wk
	WL3iMgcxLQfNxIELFwNyyf42xF50mpJjx8lLMkGwmLCj5CEnLbkgOjYv5PVcJ7aHeMp0ru
	ifx1bLAW7Jqlx9QBRLH+YkU+q5r2xq5+w5lYCgUZEfXsLp73jHrZjI/GkrdleQ==
Message-ID: <632bd6e9e0945284abf2868c14853baf6c6928c5.camel@d-silva.org>
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0
 host nodes
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman	
 <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland	 <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara	 <andre.przywara@arm.com>, Daniel Golle
 <daniel@makrotopia.org>, Enzo Adriano	 <enzo.adriano.code@gmail.com>,
 linux-phy@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:17:54 +1100
In-Reply-To: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-6-alastair@d-silva.org>
	 <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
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

On Tue, 2026-12-08 at 07:42 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> > + usbphy: phy@4100400 {
> > + compatible =3D "allwinner,sun60i-a733-usb-phy";
>=20
> Following Rob's comment on 1/9, I've prepared a revised binding
> (not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
> fallback.
>=20
> Your DTSI already provides the bus clock. You mentioned in your reply
> to 1/9 that you would keep the D1 fallback. The compatible in 5/9
> doesn't have it yet, so could you add it in your next revision?
>=20
> =C2=A0=C2=A0=C2=A0 compatible =3D "allwinner,sun60i-a733-usb-phy",
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 "allwinner,sun20i-d1-usb-phy";
>=20
> I checked the A7Z and A7S DTBs against the revised binding on top of
> Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
> added, and both fail without it. This was a host check only.
>=20
> The bus clock part of the revised binding follows your 1/9. Would you
> be happy to be credited with Co-developed-by for it? If so, could you
> also confirm your Signed-off-by?
>=20
> Thanks,
> Vinicius

Hi Vinicius,

Yes, I will include both the `allwinner,sun20i-d1-usb-phy` fallback and
the `bus` (`CLK_BUS_OTG`) clock in v3 of the DTSI patch.

I am happy with `Co-developed-by:` for the bus clock binding change:

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Once you post v3, I can test it on the OrangePi 4 Pro and send a
Tested-by.

Cheers,

--=C2=A0
Alastair D'Silva


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077194;
	b=4k+yxv6MruhgoiltiPkqy1p3WCrY3P+X0CjvqlKRBbG9XJJr3zzQQlUOMa1wX2AaGnrq
	 n0Qc+6U1gacwOYKZbV/12Ouu1IhDvlpazdDh7Lyh1DpUKx8ydg4sPX51DD2IdVv8nc+3V
	 Tnp6PTw3BhkNBvSNXopmWIaodKbkFfAB3/+zjNERaWxaM9n0LRYLiY5Q23x02XBPuF9tx
	 Cqzg/mw8a8R/odc27n6lqLstZslDbgTReegrXhpW16AEHgKRSj5XtBfgPhkOceE5lsMER
	 y4w2rb/Jn8mT2CwjTVpwN4iB+miUc/js0yOhV7H0HHk40hEEgS+B8Hk6LCbPWyZVrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077194;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WRMJ0hCoBJGmxDzwn7hr0iyla9eTlM8L3vQ09nnJTfU=;
	b=isAGNzMdjkoPbwfpG39teia5QrD6ByMOru7XTQ72BJvGl1gbljRsItog3qeoNwEoWmSa
	 urM16QzdT8QYMI1epilq33S+CB8uv8GGx/hdfaM+MQ7p24dcmh6YwojNIMSt50o15cAZe
	 F+rONoyrXxzcxYnquQvvcZUq83CED/zBzXqlAP/aZUw9+/+OWYhTyJrXcfjcXDSEltrLy
	 /IDujU7a0agEDDHNv0x8syOtlSWSymCFGT5Av3MFEm9Yz7t0fyron5jP7LgaeUCwy19Lp
	 pj40lEidqJpD/JeK1uXTiIBP6ZjL1eNPVDkoVxRwQCDNJBdwcXk7asMuh/3AutUnTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=smh582oe;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7913606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 22:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7913606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=smh582oe
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 55C49409F7;
	Tue,  1 Dec 2026 09:19:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796077188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=WRMJ0hCoBJGmxDzwn7hr0iyla9eTlM8L3vQ09nnJTfU=;
	b=smh582oeL6gy/SCUL+GumhtDmrmTcCVn9k+ciSmHsw0VlsyJ4FWfRHwequ508/X5BPAk2c
	KfBMIXXFKxbDHk2iGE5GwkMSMxOFm0Ay3ymCtJ5pxiO9XjF5HBshp6icbUD33DP56YNt23
	XS/gY/qVpK1tdOJcPbYwHtpPBt9dG41HPnYaiGFJXiQGRd/iBSqnb6H2UZV/2xSceMK5wq
	ODn4YgbcJGNHFkb2YNVV4820ZAsEYgloHW3iMNwA2yeC0LZM3iCWE2c6Ox5JVPfN9WFbCm
	cOmsOD91Twr1TepRlwDyFOZVLvIegGJMttLByZBFU15CDGJmetO7MY7AOuxAeA==
Message-ID: <8ce9de46ee10587971e73c285c0e90e95ce74e92.camel@d-silva.org>
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733
 support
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
Date: Tue, 01 Dec 2026 09:19:48 +1100
In-Reply-To: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-5-alastair@d-silva.org>
	 <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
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

On Mon, 2026-11-30 at 08:25 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.or=
g> wrote:
> > Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 =
out
> > of reset and SIDDQ while any PHY is active.
>=20
> This overlaps with my A733 USB PHY v2 [1], which adds the same
> compatible and of_match entry.
>=20
> My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
> Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
> doesn't include that early clear.
>=20
> On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
> warm boots with a separate local PHY tuning change, and 1/31 without
> it. The early clear had no failures in 60 warm and 10 cold boots.
> I haven't established why the order matters, and the comparison
> within the interleaved run wasn't conclusive.
>=20
> My driver patch has Manivannan's Reviewed-by, and the binding has
> Krzysztof's Acked-by.
>=20
> Would it make sense to base your changes on my v2 and keep both the
> early SIDDQ clear and your PHY0 handling? I can test the combined
> code on my A7Z.
>=20
> [1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pe=
drosa@gmail.com
>=20
> Thanks,
> Vinicius

Hi Vinicius,

I re-tested on the OrangePi 4 Pro and confirmed USB1 works with
`RST_USB_PHY0` asserted (`0x02003300 =3D 0x0`) and PHY0 `SIDDQ` set
(`0x04100410 =3D 0x00034818`). My earlier `needs_phy0_siddq` workaround is
not needed.

I will drop patch 4/9 and base v3 directly on your v2 series.

--=20
Alastair D'Silva

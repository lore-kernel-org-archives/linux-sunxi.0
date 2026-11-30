Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080075;
	b=ijdxTzstR8J98ftZuONX8uDeqzSk5SSceO5S6085YgIOp1mG2slrICQx4pPsqdnjuKzV
	 ha7Ag57UnSJJyK2uvjHLNht+jZPaXn3cjwJHpiwOlw5ZOxclaL0Lx0XhAg70T1LLigdfr
	 Uxv1wBk79IHqkG4JKtUU+Le0fTZKUxqTZgYssJvEqkaaqIp7gWeC28X+PDil3ryT/0PmM
	 kEPBeOBktDkuCNuDjVvIjkB3hBXo7efR9Z1cEHOsBg6rGXuz/ynuNacB65yzI5kuOBMOz
	 h9cqL65zwxn7w5R0Q8zJ6SkiBGwTrtxXs5YhOFZEJrZqHFxoCkp2xoMvillVXLQECyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080075;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=c1mIpYdfKawDaTvkXH/PLlChfmfNXCgtmMW1R8/Av00=;
	b=MORSEziufspOpQP09dAoS8GUaN3UKsB1ZNBTp7tpWDpXoKh+nNz0Zq+7bXsa+rj4PUJG
	 MmT5wW7opFOZyJtGqG9wJMJrnacEpPRtJb7lRXNaCyRAHXbgDBTbjEo2gtxDFwK0QeqHZ
	 rvPtq1qrljSZLnxCWHf+ZnyD+uyI/GQ5kjhkzfqUI6Id6wwgAV4rOSLGbd7C7pEmpKbM5
	 eJX5Yq0JBI/I/T0f5yK63cBEt6mc10hBF0YyBjYdhGJh+wkzgkQC2EVcF36fHgqB6nKrx
	 0geNwmX2H8M2UtF2Lp2tdOgAd9w+Wr0AfalHbg77U7nAOZlKU2KOEBOfXLU8e7n+5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZfvImNRt;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E770D606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 23:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E770D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZfvImNRt
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 405AB4015C;
	Tue,  1 Dec 2026 10:07:49 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796080069;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=c1mIpYdfKawDaTvkXH/PLlChfmfNXCgtmMW1R8/Av00=;
	b=ZfvImNRtip2nuZWY2PNq6DxrQ9NZVUCipz2XCJF77EyuDwpg6boRGu48z2iB7SJDpi6JwQ
	XHBzsZSx1d7FdNNnAQK3JF2RAJekbVkSzIK74wWCiCW70CMjNdO3LzQ0Uk/pmneuzDPuby
	dT/ADBtxvlWxeXyAfM2m5Y0jye7ifVQMoCZ1Xj5cVhHeRiccJ8dQqNo5fFao1WMf7K6NIq
	ha64JIHUBPGmA2mKHHeoFfrsmMPzniRbLhqnB9yvL2BW153qQHkbF6im0L/WBfvF8u4DZ6
	x5vUHs6mTmsMx+hDNzxaUKPmSsKpGfcWQ3yx6fZZd2w4vQRjOB6cPpLveuDDyw==
Message-ID: <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy:
 Add Allwinner A733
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
Date: Tue, 01 Dec 2026 10:07:49 +1100
In-Reply-To: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-2-alastair@d-silva.org>
	 <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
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


On Mon, 2026-11-30 at 08:24 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.or=
g> wrote:
> > The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addit=
ion
> > to the two PHY reference clocks.
>=20
> My A733 PHY binding v2 [1] already adds this compatible with the D1
> fallback, and Krzysztof acked it. Your patch adds the same compatible
> without the fallback and requires a third clock.
>=20
> On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
> specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
> left enabled by firmware, so this doesn't establish that the clock
> is unnecessary.
>=20
> Is there a manual reference or a test showing that the PHY needs
> this clock explicitly? Could we keep the D1 fallback when combining
> the binding changes, if it's still appropriate?
>=20
> [1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pe=
drosa@gmail.com
>=20
> Thanks,
> Vinicius

Hi Vinicius,

Thanks for pointing out your v2 series. I tested `CLK_BUS_OTG` gating on
an OrangePi 4 Pro via `/dev/mem` (`0x02003304 BIT(8)`):

- With `CLK_BUS_OTG =3D 0`: `phy_ctrl` (`0x04100400`) and `phy_ctl`
  (`0x04100410`) read `0x0` and writes are dropped. `pmu1` (`0x04200800`)
  is unaffected.
- With `CLK_BUS_OTG =3D 1` (even with `RST_BUS_OTG =3D 0`): `phy_ctrl` read=
s
  `0x40000000`, `phy_ctl` reads `0x00034818`, and writes succeed.

I also booted your v2 series on the OrangePi 4 Pro without
`clk_ignore_unused`: `bus-otg` stayed gated off (`enable_cnt =3D 0`) and
the onboard USB 2.0 hub on USB1 enumerated at 480 Mbps.

I will rebase v3 on your v2 binding and keep the `sun20i-d1-usb-phy`
fallback. Since none of the four A733 boards enable USB0, we can leave
`CLK_BUS_OTG` for when PHY0/USB0 is used.

Regards,
Alastair

--=20
Alastair D'Silva

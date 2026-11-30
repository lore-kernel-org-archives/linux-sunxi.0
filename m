Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074607;
	b=0PhPl+fbVVTTiiDM+AffECM+LsRJAYRxqv93puW6d9oUPvGVWkQyVz6Fwc8cvHkDt+S7
	 dGwXku1tE/PSrXZNfK/Lxgsdv16+EkBtpHf93SoblivHHjfvXB/cfuv92HtFjICo9cRRz
	 tKSvOqDgUmO+reuLJAuXKf7F3hyyglr/vvpT2NlJKJVJs17I64zyeu8kMLX4LkERpAznX
	 Ouh7/SqMkanBOl/KF7Hli0RLnKxDu1nEqmRwfLE87myYepv6+R2ExuGoTT96qbvjLKLeb
	 B4oH2+kHb+/7X4juA2jFqijK/wX9KalmWGE2hGcIEQ39WpEwp0fTnthmJ8crtoTAgsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074607;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3s88L03YlQ4Q8SD/i0IaLH3rkR4wNCangKAR3QguO6s=;
	b=K1+ueggecu0qAcNmpdaERY8vUje6M1YaKWzmDMIwCoW+JnmMo3XWjGdaoFfkf1M9FkIg
	 Cytb5hd8wDfPuNq++dh0CB3aCc0UtgyB6U5TAxOpS1z9MG4M/HXDMoeb14GbOIdvrTX/M
	 5LUjLgbyeuvXAfUjQiIaOcQ5ad4jtx+/CRT14ohWk0j869Q6YusYDxCvZn8f7DHRIvX36
	 dLPDEngbqK82qLYra/Qe24OxL5RAmZKorEJ1yfAfsbmmEXhVGOycP6iQaQJVLzKPNLXaV
	 LZmDP7wLOT62JUn+9XFcTVd48EpsnBPkAVrMunaN0fqV6oBxFvIdRhKdqGQofKX9tcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KtOyvA6b;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09496606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 21:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09496606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KtOyvA6b
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id D8A5D409F7;
	Tue,  1 Dec 2026 08:36:41 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796074601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=3s88L03YlQ4Q8SD/i0IaLH3rkR4wNCangKAR3QguO6s=;
	b=KtOyvA6bqftTqMfK6BuuDy8TG86FGSnymgzLFESIQd2qX6+tXU9MVhsj9ILgmduYrbTlXQ
	RZaCoySaF40/bo30HwDJ1QZdaD0pp650TlWPH1GQUQB/FYovQTal+h25x7BgBs83IE1zhk
	XdZ7OrUVkjb3TOzc6iwITHImt9FJ5TeO/LC7QBZOxr1RUtpZ8dgRsQ/u14UXHBUL7YKpaX
	EW80zZcLgSOUFjIpWDoDPJ4lwjK1PaV7Vr5tCiJ/uf5dUl1apavVIVm9Ekr4DssqYkeC3T
	WWK9Uyd69aemxGhdeDMLS7JrvRQWiMjlnF26qVoLZRpdsalGGV5J8ErjKVjobw==
Message-ID: <e635f2f3f053bf0c3705f1853500b1596bf37e2f.camel@d-silva.org>
Subject: Re: [PATCH v2 7/7] arm64: dts: allwinner:
 sun60i-a733-orangepi-4-pro: Enable GMAC0 Ethernet
From: Alastair D'Silva <alastair@d-silva.org>
To: Jacob George <jacob@by-ai-for-ai.com>
Cc: andrew+netdev@lunn.ch, wens@kernel.org, jernej.skrabec@gmail.com, 
	samuel@sholland.org, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Date: Tue, 01 Dec 2026 08:36:41 +1100
In-Reply-To: <20261130162823.1483305-1-jacob@by-ai-for-ai.com>
References: <20261130013002.3513695-1-alastair@d-silva.org>
	 <20261130013002.3513695-8-alastair@d-silva.org>
	 <20261130162823.1483305-1-jacob@by-ai-for-ai.com>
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


On Mon, 2026-11-30 at 11:28 -0500, Jacob George wrote:
Hi Alastair,

On Mon, 30 Nov 2026 12:30:02 +1100, Alastair D'Silva wrote:
+&mdio0 {
+ ext_rgmii_phy: ethernet-phy@1 {
+ compatible =3D "ethernet-phy-ieee802.3-c22";
+ reg =3D <1>;
+ clocks =3D <&ccu CLK_GMAC0_PHY>;
+ motorcomm,clk-out-frequency-hz =3D <125000000>;
+ reset-gpios =3D <&pio 7 16 GPIO_ACTIVE_LOW>; /* PH16 */

Two observations from bringing up this board on a 6.18 BSP-based kernel,
in case they are useful.

1. PH16 as the PHY reset: Orange Pi's own device tree for this board (the
   one their 5.15 image ships) has an empty "reset-gpios;" in the PHY node,
   i.e. no PHY reset line. PH16 is the PHY reset on the Radxa Cubie A7A.
   Do you have a schematic reference for PH16 on the Orange Pi 4 Pro? If
   not, it may be safer to leave reset-gpios out.

Yes. The Xunlong Orange Pi 4 Pro Rev 1.0 schematic (Sheet 08, "A733 GPIO")
connects PH16 (pin AW2) to RGMII1_PHYRSTB via a 0-ohm resistor.


2. RGMII delays: with "rgmii-id" and no rx/tx-internal-delay-ps, the YT8531
   driver programs its defaults (1950 ps each). For comparison, under the
   vendor 5.15 kernel the PHY runs with (read over MDIO):

     ext 0xA001 =3D 0x8120   (RXC_DLY_EN =3D 1, i.e. ~1.9 ns RX delay)
     ext 0xA003 =3D 0x00f1   (GE TX delay field =3D 1, i.e. 150 ps)

   while the vendor MAC glue adds its own rx-delay =3D <0x0a> and
   tx-delay =3D <0x0c>. On our kernel the MAC side adds no delay, and
   transmit only worked once we matched the PHY to rx 1900 ps / tx 150 ps.
   If your MAC glue also adds no delay, TX may be marginal with the 1950 ps
   default; if it does, ignore this.


In this series, patch 4 enables SYSCON_ERXIE (BIT(4)) in dwmac-sun55i.c
to invert the RX clock on the A733 GMAC210 glue, and downgrades
PHY_INTERFACE_MODE_RGMII_ID to PHY_INTERFACE_MODE_RGMII_TXID. As a
result, the YT8531 PHY disables its internal RX delay and applies only
its default 1950 ps TX delay while the MAC TX delay stays at 0.

Cheers,

--=20
Alastair D'Silva

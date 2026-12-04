Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404802;
	b=TM+peI1YM4ZsA3GDIxqMl2O58wsFJ18/tpurz9B5o5JHddOC/GS2M/CVy4OBD9Jwn6fF
	 O2AZwYSecKjfx3AelLlh3nHv0/wZrnBbm5yo6NZ0HR3XWmVcGj2OTfSZ+Dzyf9MVJTvXJ
	 JdWndn/cDM5Vxduc2uIHteXXQbMWQFNugX/dTWfBMN2vWK9XkR8RRzwqkBEytQ6oc5yJi
	 SQjnAQWAHGECXz6qYZPjXwGB6XsTAzfJKTKCNtPUqfBaVZvIb5FCKMapYbWCMpYc4GT+P
	 /MHFdTG1IPLdoYnXZPBVIvsPNwZTdVpBoHxn24fongLfuNl7Sji1ilckaWXEfQnEF4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9mx3y3LG87BfT/b1lMvHWikFWLABpE632PqNFc9P3L4=;
	b=X7x2tD5EWhv+LAbQp9N7X7lDjYCEOZmF4kWIehB/LAea4aAEq/dpFOuuWbu/GcXbPDdR
	 jB2wkJXTbkpgG+fKxVbMyFQPoJ0oqFtPEhVB2LxLSEhhfg7lQYuDQUTJucyvjo1Yjs9Xd
	 Jz7W8N/6ynSn/N3i2BfR+EzKp5l1XhZT7QQc+M9GNmOjR6SFjB4K1k5vLPZWiS9x088tL
	 qseHKo29ZdtRf0RflVt5qNLTe/MH9pcqsql5aWQvaZz8y8ok4kRzAu4q5LRezZLzPdYdl
	 2fzC8pZsRAO2MrNuTK19S8pJdNp8rtr2EvtOzPH/g7jBw8vsQS4eP5bcdnhlyM1Yw8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZlUC4MM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FDD606A32C;
	Fri,  4 Dec 2026 17:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZlUC4MM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B4B1F0093B;
	Fri,  4 Dec 2026 17:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404802;
	bh=9mx3y3LG87BfT/b1lMvHWikFWLABpE632PqNFc9P3L4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZlUC4MMJDkRn27KC6AnZ4wLivZLm+1is5qCuXT6C727WdvKjRgd86HGAXGeC/Nst
	 VO89yty8pQZSku3aWtBeqYZo3wMRuZ8FE0Cph5vRAMWmdFT3/nzPBr8MKkscpxok+l
	 MKL7gYUbSQYznthinMO/1zkTIQMk2rjA60ItzXSDRWg1kZ//yTG71FlybueeEnD0IV
	 ArOQ2LGeSYPmgCoCyR2U4+L03OgwSqtosnZCcseYwV33MtwksafomYDGS/RILuxe3y
	 NURbuRmF4ZLEq6BY9eFHzTJfQrpkAfwaCKtFyK6ffRX/1auJapdB5M0QaWmI6NW9k2
	 aKupA5AU+ryXg==
Message-ID: <sashiko-outbox-250294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG
 supply in common dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204171319.745792-4-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-4-wens@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:20:01 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: allwinner: missing Fixes trailer for vcc-pg-supply
  fix
--

commit a2aec0b33e919ee60b854b64cbd307ad4a85fe2c
Author: Chen-Yu Tsai <wens@kernel.org>

> arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
>
> According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
> vcc-wifi-io regulator.
>
> Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> and One Plus configure Port G for the correct 1.8 V bias, and drop the
> now redundant override from sun50i-h6-orangepi-3-lts.dts.
>
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> change pio vcc-pg-supply from aldo1 to bldo3.
>
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

[Severity: Low]
This fixes the wrong vcc-pg-supply assignment in sun50i-h6-orangepi.dtsi.
Should this include:

  Fixes: b928fd4674fe ("arm64: dts: allwinner: h6: orangepi: Add gpio power=
 supply")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204171319.7457=
92-1-wens@kernel.org?part=3D3

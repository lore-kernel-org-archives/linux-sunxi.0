Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834245;
	b=bjdTFYrkOQYdG91TD9NsKZzogg76sIv478AF7ZhlV/nMAGtXai0Y7ymmoAE7Qu9ZKDyj
	 +CxV81hstG2MwW7j6Jxl/Ltk+QDR7IAOA1rDqzBTmEf7cY7obegioIMFNo4w0hwh7Z5NR
	 mcScU14wdl48MYRvxnprSqf9q0VA9JcI1SqGpwhPCicfOmfuKV9h4CHYPJxdCp6U1YVYW
	 PmjA2QS9Q5SRHDlr9jfpkB3OKCVgR+KkXEofCwePNF+VVcJ1iNg21rHrK+SAgwCpQWDtg
	 9IT7KR1osdtMvB7m/DmoGGC38ahUGWmXIuVGs/PhGkEh59MxUOeBTBw8Uic0FenCkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
	b=J6uiEEegKNpbY0QJ5QUdcoSGv2OvYOSao8yVSBlKYtvY0JAPeZ0sNv7DI8oUVaeqZTTE
	 HwAnycQjoDZtKPQdneo4XSxejhqzvEwtsRScma7x/4bXby6UZapCeqOImCwoR0ohDUXfC
	 z7zYd0h6kqIhTth7/paC6OJUrvyMKhhS57KUZkQm/Z7FhgT7eIrqLncmaEh5lpbg1M8QI
	 sbyuNvZPhcGCDsFMU4UjwVXQRaC4tkYfYkHW7/9Z8hKiftSgQDtZN1t+F7o20aZRS4Pt0
	 2AMiijWNykUuh/hyzmT7R1oG7unhPHB69Cl+JTOPepe+CESLnBGjbanyzomN0D3x9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/mjY5RM";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F65606A32F
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 16:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F65606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/mjY5RM
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9465015e9.1
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 08:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834243; x=1797439043; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
        b=c/mjY5RMfiMxfCGSgMcQkjtG7NRj1ZSQRzjLnaihLCnPO9q+sM5R2VTFGtnQHMcee7
         zJlK0JwaT7+Ks1jjaIo9AEeHlr/av/ZzgKcpjV3CkAOoCSjeIIXR9jEc/M7gM7FA1iyb
         nvS80udpPUehvXmQB/SectsjoweTaLmkLXnWJYKROPK5FHNE0iXdjXbpFrxgM8xC3I3k
         5L9Jx+/NlOi3TedimSCD0jFf+VFcJKrZi9PCAf1ZB8cd+VKF7QaRzcrmU85wcBiMME5c
         bZcyPqDbwe8NARjhcGR9Dv6hHNsosCehvP2iNbAaXbow1jaMUsvSJFOgPbJnlsGsbWYF
         zkVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834243; x=1797439043;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
        b=At/hOrQY6rh/LiZEgRxE3bd2T5W2ITDf1B+TNvtWdcv/MXP8bOQjhF8qM7kCN5oO92
         wLnkxReebMpb2lcXKS9S0Dy/oOuFCvuVPrrOt1Q4GxNiOPTCtl5om92pYzbNqwjaSd1z
         lmZ3kSxUHvV5NkNyzg9ohfS5OgC+07ZFBBSDeG7lEhC6r67s1HraVrh1pxvDm7Fe3Rw6
         KXgDbVg1qTBmRnoBUKwg8WQfokHmqCTid47rtHO0F3vGeiEMNbO4+Zgwu4g4/xKffZP1
         8+phg3CCwSegL8mo+/+r4AWha0rdX0UaAhRK529LERg6qy2oTHoL4cq0T3eoX6CTQvLc
         93wg==
X-Forwarded-Encrypted: i=1; AL+hErHFkGJYMS31n7ahqeJXpgPtOpkyRhZnwiQgHvlCI4VO/eJATNKRCKXko2jdMZh5sJz/tf2DLRdKXx76Jg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9g5ZmzIdzer/Gvr46W77Q/G7bHJ9DqVi+2Z1G4lbIjj6YUUtBC
	0emk1NfpGVkzDTJTSs/Qc07VdM9DxC6zwi0dySD0jEfOJunQSYgky+5g
X-Gm-Gg: AZFdTZcgef6um451DyVD42x50qp5xnHBXNXNmXYBi0k67XQSOH8DdWbh54fUbY1n1fe
	T8neoUcMY2GyOAfyPPzzGf7WuRVO7aFFRKyulmDDoGADp/jrIEGwTf9ETf+oZhrrS5PiyLnKrNN
	oRfEemG4wpN3SV/cIVblj1lgB2U1PdKeJdL7r+CzQB+nLbDGayovpmA2e5LqSMqf/KM+GCXutPp
	+5m6cLgtlXtyy1leheLwddCgN95J5iBg7XuW5RcCyGOJxoiuek2vC+FRF7kLlcyFa6/kzTioW0Q
	2t3FUZkM1WQhq/O/YHLHsRCSfBvXQqxG44jhnLYAFhLS77YoRDmgBW1T4zmCLvQvE9P4RWVvcVH
	7QeYIq+mTmoFKvZriIwmnK85hGWBk7w7u/3yYNUVBwrtu81OPHEU8zWz/ZM/Uvm+l9jnwGwmUDz
	FPF5a8KoszrrrbwlFTckLJV8ukVFEgnQU5B62oI3fPNW8gTj7MLrhE8tocG3F3WmPbtrbtUukmY
	azfEl0H5rXsjWh3pXtAXU618HrQs+gE/VIYT5gWBgKSFMLzKC52tlVL8NBmw251jEvx5HsQk8o8
	4UdQeSHcE2BppFAI9wni01Ke/eZjykokOBi/FgDKXub3/D4KrU9BDr/QY7y5kSfjDWTIL0fliNv
	Nx6eupxT6B16Rh8beoAur/QBMsF+dFdmeT1Cn+vz3dBnk7beMQLF2nxY2MII917MGlDfvAAYhP3
	6SK+b0NglYQUYlylH/Ns7cykSCeCjiQJVV1nijU8ilX0vj8IT6gkCr4jtwgbPAUgkGjTHXU7nEi
	DwvJ6nXppCZztMAzGnbc8qFZK0ieqYg6VXLSlgnn1dUlL+IC/lGLApL
X-Received: by 2002:a05:600c:6296:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc0ed24eeamr56860915e9.18.1796834243428;
        Wed, 09 Dec 2026 08:37:23 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7477515f8f.17.2026.12.09.08.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:23 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject:
 Re: [PATCH 4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to
 common dtsi
Date: Wed, 09 Dec 2026 17:37:21 +0100
Message-ID: <Na9TaYv4RByvojmnBrPOZg@gmail.com>
In-Reply-To: <20261204171319.745792-5-wens@kernel.org>
References:
 <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-5-wens@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne petek, 4. december 2026 ob 18:12:54 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> All four Orange Pi H6 boards (One Plus, Lite 2, 3, and 3 LTS) power
> VCC18-HDMI from AXP805 BLDO2.
>=20
> Move hvcc-supply into sun50i-h6-orangepi.dtsi and drop the now
> redundant override from sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only add
> hvcc-supply referencing bldo2 on the hdmi node.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>


Confirmed on all four schematics.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 1 +
>  2 files changed, 1 insertion(+), 4 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index 4c500ccc34ba..7e3c8e88d5f4 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -82,10 +82,6 @@ &emac {
>  	status =3D "okay";
>  };
> =20
> -&hdmi {
> -	hvcc-supply =3D <&reg_bldo2>;
> -};
> -
>  &mdio {
>  	reset-gpios =3D <&pio 3 14 GPIO_ACTIVE_LOW>; /* PD14 */
>  	reset-delay-us =3D <15000>;
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index 0fe3e417f134..f1ce38fb3e04 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -88,6 +88,7 @@ &gpu {
>  };
> =20
>  &hdmi {
> +	hvcc-supply =3D <&reg_bldo2>;
>  	status =3D "okay";
>  };
> =20
>=20





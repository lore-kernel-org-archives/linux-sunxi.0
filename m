Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833841;
	b=vJtlXsG/jG7lyzc/7FxQ9wIFgfAmoNC+cMxzGktReiAzWi+TpKP5u//YKSexoMwpce/a
	 cpS/gXI0KDRzOm6lc6wnUcpF8q4oLrZ6mTTN6KdGhlAfG/QBKyEJMATiSYgM8gFngmP7W
	 ypr8rzZehGRQR1YrGLuN7nNdJbiT3mI3jba3Sfifo0h9O+YX7E5L+GeOMoh574N07PTIf
	 swPXdJAf+vpFhIzQAdUlpSi3rYu7Ev8PcsYWVU6OkXJgC8YZ+qknc15+PEt1xNLCtg+v/
	 zprWCD/LujkPHf4FJd2ejSCtCjNFSNgDURVR49lTWnFojbE5i+iL6KpIcZK9/aw0w3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
	b=rZijMJITlLV4Yt5dfFFNr46ZHQ0V8fUeGqaRXEhJ4I53/JAF4lubZBCz08TJfuunyA6p
	 5csNQ6XWHv13WPL3l+RGd9o6bFdgagzSUIDASmDE1rn2cv48Slw0b4wyKwMnb/f1oV4st
	 RVY2roG7Mbjt1LqQkzo8dN8ZXa9HfZ9NdtA6pL5Yoaya18RRNRhh43bwVavsjxaZILGmW
	 yg1qGYOFRlo7Avryjk9oOTYGN9GmCZUQ/cyWN+bEaednWBykbQwbgeUnrSV/qmLtlMtkJ
	 OK31m9NgNWO5t0Sy/WvUCLZuIyvW0UcyfbQet+7il3modcDv/UbIjSqXGvm11vnMlrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTBz4vGo;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E993606A687
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E993606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTBz4vGo
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso663412f8f.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 08:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833839; x=1797438639; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
        b=JTBz4vGocLzEv2F/yoFUdJ2eYMg9RA7Od6vbJfixwH2xtCP8SyZq4qBkiz9sXMdLcm
         D7H8ZZKYLpfZjrMW0RMrnQ3dpjePPD4nlk8hJ8Sb0ib+bhMmqaomyULLjZZ9SxydAi0V
         7dRLBxZDBegV+C7c1iS1HoAvFVVZ3frr7XqaltMAOZ7NXWrIoIxzwsf7ipQRfaSz7ZUC
         L+dE+qe69KVkF2UoS/8hKWtIlH9s03IfIpB0B0aEMYnsOlwF3oT+7BsdAegBISeXR/d7
         FpXPPSr2ina2xQJexM1WGEMcMCQuXpIb73MeZia7ZYJax/l0ufq1E+G5Vgc1XFp38XVn
         JhEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833839; x=1797438639;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
        b=M1wXUFzkUYj9yP873E01duatQ7NBdMx/0mhLSOsCgaer0Mi3ln7jW99ZzraVPmWuJ3
         OC9j28iEMecgD7ABSe2l1koesItyxAxElY0dt0x7FoUhHhdTrpi1apdoh1QOirb2spGM
         /PLeYOa3TCUcU5aXURxHxSjTMZLLm/bdQktAnwT2gyWYTAo+RCCcy1XXkuaOpYDFh7VN
         pgHC41ub4bs0X29T3na5d++TwYnW8fjthRICBZ3yD+bpLJmqGhOBbDYKFVXSpY+gJ4/p
         jIO1Hxgla/JeKn9s4e+Qfl4bkjuxx94PNI9s6iGjRI9iSXL6FgxT9mUrKZyTVYZQNd85
         sIaQ==
X-Forwarded-Encrypted: i=1; AL+hErEGjZ3AoD6VqTGwQor/rKm2Rpg+WkHE5VxdCxP6u2NR7uqruTdV91MimlSxiERdC6fIrBXhm62eFOm+Xg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfKjzY0g3JjuAeU8Qng+IeDSR0Fr9pzcvT4/6tBbOV2rR42yZ8
	QX8iOhjWNZVWyJf1H3nbW6XydnfBHX0Fk4BCtkum19qZ4607SB/XnUCi
X-Gm-Gg: AZFdTZeiqPEhgyiWqJy3frZFhL2BAsJZfxc6AieBmr2Z9qz7aZDmQYSbN9/2S0AUlBC
	92Zeqph5YgzTKq/O80JddE5DR3UvaQtVLvvm5eqNOVBf05T6ZvszPEFgLV0lDgbjB1HTm2oskc7
	M44eLIYz58KOpspJWhn4VJH82UnMekRhoYA+SojVY5amK1ZLv9NciRbFqddEcev8nA02h5ju8Yu
	R8lOY75qf2/gy7hr+maiPn8cfMnaZUo310l8ateaKDbSNWJtUeoxSl0REPH7NLDy+mjgYFw2z5h
	jpHLBVC1RlOdf4SkMxwNg9p6nv+OpyqMa72l63u6PCrwNWhnEF18muHdfGrDjJRyIiuZEVKdRtG
	XiZWKHL1ZjsgBbB/0j9VAboGIuo0E023lOHawAS18OrTPNfobr2m67Sod8xQzqgH8SwENO2wlfQ
	DJj3538ZdqOTSgbCV3zOXcNW3HYQtK0EprgtzHEWob/ZUpS1w14F3Qn6rm+So4FecOaGqh5GRG3
	9ZUGeenNkNcZbn5u7xHWNr5VTuz1d9T6B3RXCzG4eOEZcglrekoobmnsH/SiFw3gFbpWi4xirO/
	ZpNaVZqsMDuklVDwsLdYyF8GTeJxnKRXT9smbGnZ2fDpUxvz36X4kSa0tOlFzOv7whPVBS6Hw3L
	TjWbr4E1BOZ63HIoGfCA1Q0sdABxwlPUcGKNxinMlmjdVBGKaV4ffmhdb/cpcjb+7pnKK7I5iRj
	RCTj9/TPGwcWgnZeC82r3cfdlFyHHjwHy2uVgAYOf3LThnTtvfb1qaFUmRS4hWkJ+dTQrf5UQqw
	gDkL0Ra4/uDpUC27UW9M7g7bSBk4BWXxcFCy9+CliMF31XUaqu2curV
X-Received: by 2002:a05:6000:4411:b0:4d3:8d53:3309 with SMTP id ffacd0b85a97d-4e0483c315bmr4323498f8f.31.1796833839247;
        Wed, 09 Dec 2026 08:30:39 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5dc3sm6422699f8f.14.2026.12.09.08.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:30:38 -0800 (PST)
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
 Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in
 common dtsi
Date: Wed, 09 Dec 2026 17:30:37 +0100
Message-ID: <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
In-Reply-To: <20261204171319.745792-4-wens@kernel.org>
References:
 <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-4-wens@kernel.org>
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

Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
> vcc-wifi-io regulator.
>=20
> Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> and One Plus configure Port G for the correct 1.8 V bias, and drop the
> now redundant override from sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> change pio vcc-pg-supply from aldo1 to bldo3.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.

AI attribution should be only in cover letter.

>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Patch is correct otherwise:
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
>  2 files changed, 1 insertion(+), 5 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index 06d872a78ee5..4c500ccc34ba 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -125,10 +125,6 @@ &mmc2 {
>  	status =3D "okay";
>  };
> =20
> -&pio {
> -	vcc-pg-supply =3D <&reg_bldo3>;
> -};
> -
>  &r_pio {
>  	led_green_pin: led-green-pin {
>  		pins =3D "PL7";
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index a6e9731b4e2b..0fe3e417f134 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -116,7 +116,7 @@ &ohci3 {
>  &pio {
>  	vcc-pc-supply =3D <&reg_bldo2>;
>  	vcc-pd-supply =3D <&reg_cldo1>;
> -	vcc-pg-supply =3D <&reg_aldo1>;
> +	vcc-pg-supply =3D <&reg_bldo3>;
>  };
> =20
>  &r_i2c {
>=20





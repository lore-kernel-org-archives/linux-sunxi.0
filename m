Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834314;
	b=quK11ueWvioyYtTYlor/vULFSQqk22pcSHsSf82vdyzbqkZ38h4P85jUKosQYSPdeIeG
	 fZKYUqxL3rV3/IOltojzw+S0s7WfSWl6S6xol7dlC6PXWyeQaFelm02yNsmDCyjjIX6Su
	 8ygoW15jVyOxfxDP2jbvATVwl3DHguhsYOWJ3Vln1RoyIJTqFVoFbWdxoKMlVsG9m/T9b
	 ARQ9NGMkr7pnO+93Tc0LfuEDYcvZ6dy/jZf02R3Vl13vstFQPgB05V3tGsBWxoLLmCU51
	 ztr0wgW7pa3Ikb9XHZ0YdYdWyF2W9dJasL0J5Hv/32BixRFBDjRdBVneXlRer+salWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
	b=ey7B/vW3sIHnHXgLtIQnShEetaH0TqbwRdFCloOb0+/kqkUqk5GDpauuGvtfo8aYaOD9
	 P/wVV+AYOflNUzZGtVKx4VGBti/vfRFlSNtLVuzL6vqWxoUmapZ2Qq38GApn7CtmwIa5q
	 BDFsjbM2qXrEf91b7lPoOi9X1W7T6bbD9aVmf9EPgfkPy+4TjBxm45sPQ1zgLhZ3NDJt4
	 CNXV1IlWTokCo/AJ2SKubfkFcKqMD71TsdGqHx5r2zai9Molpc4ZoUR3BbTt/Cu+Lo2l1
	 +TVFOyRH0hAxC5LMh1GAJtIOAN7tgvI6COTppat/NnluszOlpixVg9BgH93I7bivd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AenYfUUs;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F9A606A33B
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 16:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F9A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AenYfUUs
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1218306f8f.0
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 08:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834312; x=1797439112; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
        b=AenYfUUsXL7YKxoe3NEzh3FgP4LiOufbPpPBohedu6PIU59csCDv2jfnR6LBzumFLh
         5yrUKH3ztyShQoya+o8bLoF8Rwp+m0x2JtD0i0JZUcbC0LVVNGKItL4REPmmXffWSXs9
         b1V1/wdsV1vZwMtgnym2o9+NbT94DMnHvVefMUi4ZW4BPa3xR2s8GiKcbEmJJdDWZeUO
         eslujZ1YisZ+jTBwFPLpQJX8eUPgRaa37j7QVKUu8OkHhki36fGBJBkGn/L9vaKen0oa
         Y0Jlmt2GOey7m4gqvbQRC7vByrvsLQ3/DbAT5r50Y9/K6CBwisM7UquuLtKQjKuofzfO
         vlOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834312; x=1797439112;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
        b=GdvnFj1RPICPnvRt9skWUxx/0km9xTiu9yCrByBFs63vcP3eFyVPRbCvPykfhL9cGU
         CYeIpX4j6I3FVwxvX8ThSeD6njPsFMaZnAh0JwvQy+4HOrYlRBHiIUN0MVMgZKGBjxxa
         C5HImNSwOn16/4L+PGFe4IoqPh1mK63LI8ISArgx4/PSWqMA4RJp53l8dGenMitUSEpz
         xUlMmuDbZ8vSIgnaXa58tWzvPjofdM0t6y8H8lVs5XY6ujBATCVh3ch/zXWxTjuII2uI
         itWX91JkJPjjbwJMgjmrrZEYBlYbAaTEk/emM8VnW8akbyk2CyLtbnoA3+MFtWCg8Xxu
         S1/Q==
X-Forwarded-Encrypted: i=1; AL+hErFFzsZtb0cDuLosqNqCY/Z1tSDhKmQqk0QpBPmnQtLUteAnv/c+7jZj+OMNgVaw+GNgo1VJZN5K7hhPUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEOULMmL1W9ESgxJOyphOsIMUFQALNUHPjMsEwSRKXBhz8aX5rm
	QBbMHimaOdkHftD1oGYsYxr7xC4y2buWZYKsEh8EATe9B7J0kxYcX/vm
X-Gm-Gg: AZFdTZfZ+0DsnRP076LLq7tUbCav6xj0f5T8bpNqAejKp7wtwkZEBIGhubR2L0K/7Ln
	EQWZGXN8isyeeo3E5v/P5Qb+vZlXCm6jirBfuOFYLfhK9MnkuOwgjoL1pvwdR6P08gD5vBl9UoP
	dW76qSrm1FiaJ/CjhmvOCFdhWQWE5H2MnR1gPjkrYb6ehJ4GzBjQ4DI6JO/tKWdXaSuqN/bzy5D
	ARiD/gwKhmQGLSSRPfEbR1ZzWrQKahewJIjmdHW7eiR6I83cbipK12gLIGantaY2KW7e7QT5JpT
	x1q6KKT2nCNrWTcBctj+GHsmiD7sj0wmnRNoi/ouy4iffbkBRrIJQPt02IQMARkNp7j+wMH8Eg5
	nK/tZp5t7nq89g0FFoU8po5IzEJd4bAPmAKGpJv9s+O/DMwdiZ/HHOA6P9d5/rSec/DWLhFf1Fl
	dvWq1a40lMwSjVG3+4jWAC6DJO7K9AjQATqIfAmFJLKMOfyBlVFaiF3soE6vJ82kLS8hJGbxa+9
	37LPN657pPG7/lsUWRYjx0TA1tVP06ZMALhC2eqM+QTqPcRf9FjQrBLRgrD8umllBCzRZ/e+FfR
	sdx7TjIAX9jddiZK2EbPzoORQ+wNF0SfcOhEplqywJtlSKmlOtMPCaIS4ctxDzO07cmOkdvsnsS
	NgBfmNxuje5AfmHCgQ6uKuI8ayjD4x8p2wBVBRfMHkJ7JFplxazpM1ROpYsuk19+syWs4NSsS4n
	jvVzwBbRccvQ/14+5pSpZtzvgMdj1J0ZP7ZRb60JMow9pX/ddI16AvRHUMpd8kSBqQQ0Mevr1Wq
	P+1d8M96waKu2A/JpTARE4Ig69rSiVSmBmQMEU4inDI49Ferzm/ipREgnu/3C39RA==
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr4605922f8f.16.1796834312186;
        Wed, 09 Dec 2026 08:38:32 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm7076950f8f.21.2026.12.09.08.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:31 -0800 (PST)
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
 Re: [PATCH 9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi
 3 and 3 LTS
Date: Wed, 09 Dec 2026 17:38:30 +0100
Message-ID: <CTCXulZcTLutepWLHyLF5Q@gmail.com>
In-Reply-To: <20261204171319.745792-10-wens@kernel.org>
References:
 <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-10-wens@kernel.org>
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

Dne petek, 4. december 2026 ob 18:12:59 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> On the Orange Pi One Plus and Lite 2 schematics, AXP805 ALDO3 is only
> connected to an unused DDR4 VCC25-DRAM net (both boards use LPDDR3).
> On the Orange Pi 3 and 3 LTS, ALDO3 is shorted directly to CLDO1 to
> share the 3.3 V I/O rail.
>=20
> Mark aldo3 as unused in sun50i-h6-orangepi.dtsi and define it (3.3 V,
> always-on, named "vcc-3v3-2") in sun50i-h6-orangepi-3.dts and
> sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> One Plus and Lite 2 drop the unused aldo3 regulator properties, and
> Orange Pi 3 and 3 LTS only change aldo3 regulator-name from vcc25-dram
> to vcc-3v3-2.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 9 ++++++++-
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 8 ++++++++
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 7 ++-----
>  3 files changed, 18 insertions(+), 6 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index a571fb1adf89..67fe3adc47dc 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -46,8 +46,15 @@ wifi_pwrseq: wifi-pwrseq {
>  };
> =20
>  &axp805 {
> -	/* ALDO3 is shorted to CLDO1; both inherit regulator-always-on. */
>  	regulators {
> +		/* ALDO3 is shorted to CLDO1. */
> +		reg_aldo3: aldo3 {
> +			regulator-always-on;
> +			regulator-min-microvolt =3D <3300000>;
> +			regulator-max-microvolt =3D <3300000>;
> +			regulator-name =3D "vcc-3v3-2";
> +		};
> +
>  		/* DCDCB is polyphased with DCDCA. */
>  		dcdca {
>  			regulator-min-microvolt =3D <800000>;
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arc=
h/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> index 27bba0455093..435460af174e 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> @@ -42,6 +42,14 @@ wifi_pwrseq: wifi-pwrseq {
> =20
>  &axp805 {
>  	regulators {
> +		/* ALDO3 is shorted to CLDO1. */
> +		reg_aldo3: aldo3 {
> +			regulator-always-on;
> +			regulator-min-microvolt =3D <3300000>;
> +			regulator-max-microvolt =3D <3300000>;
> +			regulator-name =3D "vcc-3v3-2";
> +		};
> +
>  		/delete-node/ bldo3;
> =20
>  		bldo3 {
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index de8f570249d7..668fe0f4fd2c 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -167,11 +167,8 @@ reg_aldo2: aldo2 {
>  				regulator-name =3D "vcc-ac200";
>  			};
> =20
> -			reg_aldo3: aldo3 {
> -				regulator-always-on;
> -				regulator-min-microvolt =3D <3300000>;
> -				regulator-max-microvolt =3D <3300000>;
> -				regulator-name =3D "vcc25-dram";
> +			aldo3 {
> +				/* unused */
>  			};
> =20
>  			reg_bldo1: bldo1 {
>=20





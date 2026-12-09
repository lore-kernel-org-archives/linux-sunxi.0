Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825778;
	b=QxXaPutL3SOsr0LzmZi8X1aP6HVpXjSV+O7k0sOLSoSVRnGH/oHORjBZuzZvtOyfRDoZ
	 lO2rd0kkY8x9+TeBbbx9ufjDwm/l64RVHAmPsreLA1xwnaN6KVz/uFluObwZtaIEz4A09
	 d0rgLJLmuATAnRceEWN2Ubpsk3q/1dLwK2ueTxB267vdf/Akz60bHvNLwluT6xZG7jXQg
	 T1gDvn8uUtapson+owq1E5ZmS7MKIjIF/p6kgbFVT4BSk/rpixUc4TqD9YAPCv9N5+q81
	 1d2NhaHElkO/wWZ75YpL95NbuxUkh3yuf6rNrQddC1w3kXT9L7DA0m1ebHCq/GYzWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
	b=fg1mTd+ZAspoU+j864949vPYy0yLQmk/tvMtUU2jGgyQZQRpD9laLCtCBk76yznjBbll
	 dCDb/Ge//UWHtMHufYflp5A/S1OKeGj9wadpjOsqpMTR/neR4rrhcQJeAZui2xk6XoMIU
	 GcqQ0R6qH10Kvn+P6ktZTD6XS09EI/sT4ASrahglMPyA1W3O+gND4NQTdIAg82o4AeTPz
	 BmbJaO9DErLXnKWMIzmOjqSwR/soayml+fiYKc3+b2RIAZczfUjM9vQvzgjo39UwBt48w
	 slYERSzVMMataRQY6MYHpk0qIICT/knG2q5ebJdSabZiWZKoABeHXh7Ud7WM+TsGXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="ZKdMdw/e";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46892606A31D
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 14:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46892606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZKdMdw/e
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so6861885e9.3
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 06:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796825776; x=1797430576; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
        b=ZKdMdw/eECVNNMILEcNG0EzdEbNHkuSu7aN+JnOPF6Tlczu1SjhMPP5rjmf5EFaWJW
         vu9W4DCUHGLzqLGRByFMn3FoeMAANfhJ4PUOPD4GNrzBVU/C7QjU6UlsAMA8AqS4W4Du
         vtD9tuYYrpnoZmsdi7rv85EQOq1aiEEaVBJCjSjU13VxTvwH9+6i8XDgdulYpcH4ltFi
         J5C5s4qm0IpbRE723zEesHO1uCrC3rNln+/w1FmGbjVIfCwIfQHXd9sYGS0QdM7PSYH5
         DwdeHlFBoAICJq4fWYsDPh213iZCaPQd52L0J1oQx81ApokuD+HVqgk5iRaDPXh2L8rq
         BMBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825776; x=1797430576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
        b=ojoaMCUUPR9pyJZZttA6W1vN2e64JdYjPv0kft1mv2vEg7eQqvuqitYC+67089pzl6
         myp6HvSNXUPwwHI1CBn8bxdk5jq66RL69wTSj9mLgDFUJk+vzmzVBiV9NIqZE2+ud8sh
         yaQaqJSY0FSdaAtSlHCGSEpr9jvGoy3Y8HsHpSYEn0BSq19oe8cP33/HoepH03jByJhS
         ihPi/TTh/2vQxD2gIGHOaBAQskjW2U+xmKcWu5PWiVtRIwSwOK08wguHh3N7TvBR0Lha
         FenyfZFa9Wb3cbE6fomzfH7VzFumrHQn2Pi2NFszR3mVDvyfBBLOr7EsT4vjl99aOBJH
         MX7A==
X-Forwarded-Encrypted: i=1; AL+hErEj6oe9xzyxL/TRgha1TPxqR4xsrHIWWlQg9Jl5fdVYbSinCAtaaWpEY4xDqOhMFp6iLRRLXmpjEHf7ZA==@lists.linux.dev
X-Gm-Message-State: APuU4Z953c/zjlGdKiLgYlPIMej0FYIsiciqhU2pTsHakdhnteVPmunE
	7SlLTrYHlBybY5wDZKwbD9AgFNwEQk1o7jnure2K7x+aJUfu7vgBEJq1m9zyxgclDl4=
X-Gm-Gg: AZFdTZel6OTxEIpSM5ayAEQPmzPbUhAj+bt2anjo1n8AOIebHbjANreZYOLK1mBPYFM
	y4SuxZI8B/DIOgnv04mkUcrAkyRKYF5cohTO+P79Yi25pK49qr+pupvx5lBxZca35O/jK4KIXGL
	Sp7wO4VjOr3FcNK4xFzvjEUbertUE10urm2d70XA/AIcyR7rIY+2acOEWh6Gu7qrxNNyw1DoeWM
	SGEX9FHGN+qHX8IjVGkvsPIsVojoVopCFhyZvNwCtCh//TCzqDN5jcVX0IoXQUjd0r/dxh5HCqy
	tLMm8+DwqjzlW0sUgFF0rhhApsGZVP+EwXKVHd30hxfFadWXKDH4xDTX5wOBYMYg1gLwWXhbJq0
	qWCWZrYrNQSWLOIBExjz+JauErh1pHHjyOwTFVpb1GnOMzrCxiDq5t/HXtcKJMwvn9YbzWQ406p
	1bpr7U6E63rOYJPjftZZXIAlFF4cc4bLkuMR6ygEEOrcoxlnNFLdDP08falMdYgiy0Ox1XzBjmz
	B+YgkzFaeLIQu1+q1sOxAHdu+FxAgbsa0ykpzAOBjUSmkoTfKtwjbVVSxrwcuvA5ypWcob5+rCp
	ymHDzzDYP4w7Ntl5Ob1q2wJ/+hiLDpvJ8uEhxPhl17S+1DjC
X-Received: by 2002:a05:600c:3507:b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc0ed1d19bmr56245275e9.21.1796825775729;
        Wed, 09 Dec 2026 06:16:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm37681055e9.6.2026.12.09.06.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:16:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>, broonie@kernel.org
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Hans de Goede
 <hansg@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 linux-sunxi@lists.linux.dev, Sashiko <sashiko-bot@kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>
Subject: Re: [GIT PULL] Immutable branch between MFD and Regulator due for
 the v7.5 merge window
In-Reply-To: <20261209083310.GG12361@kernel.org>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
 <20261209083310.GG12361@kernel.org>
Date: Wed, 09 Dec 2026 15:16:14 +0100
Message-ID: <1jy09ybkup.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On mer. 09 d=C3=A9c. 2026 at 08:33, Lee Jones <lee@kernel.org> wrote:

> Mark,
>
> The set without the Regulator patch which does not apply to v7.4-rc1.

It is based on v7.4-rc2 to deal with the devm_kzalloc rework that has
triggered lots of conflict in next.

Mark please let me know if prefer it rebased on something else.

>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-regu=
lator-v7.5
>
> for you to fetch changes up to d339479e1aa758dd50f1a66f601ee144f6dc1d23:
>
>   mfd: axp20x: Add support for AXP318W PMIC (2026-12-08 18:53:26 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD and Regulator due for the v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsZEbwACgkQUa+KL4f8
> d2GfOA/9ES23QTL7BM0Fv5HC1RXYEewj+Tfsc0dE/z1kMz5COXenqB/yc5RSrQ31
> GO8TQreu1rvu9oSX/isCPxEd7GthnXWaJcA1N/RgvrqOWa8/q9njZ0cIQsqEKXLm
> TZmx2WVP0J8LL79GhuNkkUp690dmA1mhaogekMTT4fTuMRPuB5+nJ04Fn1p+uQkM
> J3uw5hENLPNGP3TyWiyjyv/fDbFSsI+cnidfkcGpYfkaCua7NFdpXyjiMM/FQeMi
> X+gHDRbydBUvL88a/e/FKNeEvOtfMyjQl0ilO7zLBYqXncycfir1UkMrO4ars32r
> khsAjJZePzEEFP7OAchXbrA+DxKacop6dasjNB1PBomw36uukfZ/Ae/fvWOpf2zK
> ghGRB6jQl5bakkH7pgLlGaFKIeNPZTIWCuFW/mPx37TAosgvcBT2NsJI6JMPsCVz
> wn3gHcp0Q4Bdjslsh7y+6MAlgiQlP8XR1kMW1RaeTWPBRueYWEvFhEY+ckdzNIuT
> uLQppSaaoNFLJdcdtt/PXjLu1zpcgnzZDLrXjhKX5pesGjvXhhuwLxEgeXF/tYay
> UUy+QRh2SsxIaD8lQz7Lcrm/4/phX7JkzmAxTko7ITK5/YFd37y7lcb8YzJjls9E
> 057Zfh320MnbYd3j5R9h87g+6F/JRe1DUkVVtbdWtoRamghPw70=3D
> =3DPRdl
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Andre Przywara (2):
>       dt-bindings: mfd: x-powers,axp152: Document AXP318W
>       mfd: axp20x: Add support for AXP318W PMIC
>
> Jerome Brunet (2):
>       mfd: axp20x: Constify axp313 and axp717 cells
>       mfd: axp20x-i2c: Fix i2c instantiation
>
>  .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +++-
>  drivers/mfd/axp20x-i2c.c                           |  26 ++--
>  drivers/mfd/axp20x-rsb.c                           |   1 +
>  drivers/mfd/axp20x.c                               |  93 ++++++++++++-
>  include/linux/mfd/axp20x.h                         | 148 +++++++++++++++=
+++++-
>  5 files changed, 280 insertions(+), 17 deletions(-)
>
>
> --=20
> Lee Jones

--=20
Jerome

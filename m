Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841226;
	b=AAV2xTqaMpRsO75C/weGf+6w5KoQw/FCOTkbGOUsllFBKwD22osqEhhD2kr5kyCenQ5Z
	 PxXkge19SiSZec5a/pguffujTE/RTmAYYoKfzzp9es3ynKa32GwsO8qRuyi77cVHLhFdc
	 6JtdZLcpIdUhn0ZAGfNy15wUz8pgW2270JN3+mmNalsdji49oULOFFxZ7nIFL0+XmMkL1
	 pa8oAF24SAVbnYFIM96TBxlyUkZpPYDedUlytzMiM+4qExvllWokxUclE7W3CQHXdrY9w
	 I1eWMXA+s7AZArqivaKUnxxEagUSvO2Woea9QehzJwFy1/M73A8mtH4O73UM9eUFpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
	b=EnYkhwopoG0XKQO2C+aNPHpBVS4n2+0ZzYxyLHCAVVJXOBESd50nrlS5tn57Rs7PWrLE
	 KpAMcpBvpKgwxekaf4Uy2XmpodEm2nfVq6745VNHZvcqznSVcpv+mRyv/gzyulILFwDGR
	 YJ++lGoeW2OVV3FQZVAszdK5UZa+13a1/KdRoQ9LPGAgtNmlBV1em7HaAuxMHN2A7zH9c
	 WX3k8sHKQh+3QXN5qexSf78gn3uV+k/EPVu5vaEQpZTGvAtMFCjTZGDTrEf84OBrAA6tn
	 1/zAnG17msL5q8/tn0dpyR8t5m9CfnhFicx5iag0RPKSoR4Psrrn5IHUhC0aaZ93V+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M2OCWe6y;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA03606A337
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 08:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA03606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M2OCWe6y
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so34177995e9.2
        for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797841224; x=1798446024; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=M2OCWe6y36l0X2y6hZgMbDE1YNwj29NLLWgDxwCbyFPgPc03h2Q8qMsa0IfJHGik4J
         DQiiYaGUn8WV64jdArSJnRHwcc3048BOmcIKO01ALpkC7L+UTRrn+y4zLV2G6PGu6NUH
         PdETtMQySVGgASAwp3+ATrloK0iNfk24l6ZMprNLpDMrNRz6gNPCemwXhTlkQDML0Oxs
         4X2fQYhLqeyI5MjtRF36LiCWkMRKLfCBAMqMgO7bJfFP3MQ/rVDg5TOXuH5wpaPM1B/v
         mOikkw+qQbK3jpA4EEAew43pkxxpwJODnGC+YJMpmUexcQFperEFU+hiorMN8Q8HCfPw
         AmPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841224; x=1798446024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=lwCqP9gfealhmCLSasdIthkZ67HfCYmfExmo+XBj5i6zDpu1+VU+WpQKHfdX4qV072
         5uLfDgWtAbeLaMifK1X2sx0yhi/AGbGpSeMmKpG9ydrM0ljCZ3ojPyXUvPZqr6NtaFC9
         wDfl8hfb74tnjUAWGaCORZEGM16qqeeQHAPgBJ6F2kHp3RxSUyqEN75MBO0fNPRRCkdV
         k+88ZPzr1JlZqBLOS67wul+rL6hnQQzxeQxHn1oTn1gtRwZLXDjr63Gt/R+4uPIMakEG
         WI7Rq+qshrHk5iP5zGUY4kzQHS7mtnurkDaWiVLqRIZge6prMcDUlbyTiQJz8MXkfDKb
         NI3Q==
X-Forwarded-Encrypted: i=1; AL+hErFeKvy2MeT5uwyGoyn8QAFEWJK4qhL/0W9PAIm/Jy8AYQuRfF54Xe4oU0I8FMF6DIP46hn4hJnqIZ/1Hg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFE2kjTulLgfFiK5G6UlTgxf/Dw5OHLA3NeS+rb+j+OwLfY1YR+
	sEretUuOtcZMLia1YBr41QWHxdqPqAdPn3dErHK573tJuwatHmCzAtaSfwd6RMd0tA0=
X-Gm-Gg: AZFdTZfKqMQvPd4uq3URY6+NjS84rLkIpTQWP+kjFZvrRdd5pPZ5GHzu5oKunLuanSj
	DlRTyKB/42W9cKGf1fz7FZIaQVAKeRFY8FthUowDjffGLpoeCPjQSY0Rk4xL1bHX0d4d8uxe2zt
	Hykj/sLq9yFgQnUzAbtY0Nizopl9tCSBFNI8voGi6nx77s2p2JauUAR3bRgagOjv7q29WhEF4Ia
	nhyywx+AYu5HPT0qUlnP7qHgpHAyvadzw5ejQzgS2PkSUGoTYRdVCTzVuDRISf73tEAxvKfVdwU
	pQZY++jpnFEc5y8kC6g41pLWpNhv68JyswFlRyAGp6bVp5Q7KfsJ53tARE1/RRIc25BAo1kV89p
	LYL7T3RpKs6EgrEVNh7j7MOGpJHoq6BFhsgWqBMYHf0Z/qFkxH8AXOHACGDZix65bEcvA9wrFoQ
	aqnh/xMV2z9tOOddnRFlq/BWgTWBf5m7dkSADjoUvwWSoy7oeal7or8u4Y6aRwMkIPEmhuACpyd
	tnZ/7jl4v4amjYyFmAF77Z2I2QdUmY86t+k7XLL0Te729viyx101/DeSQUpNivqrgJ8oML9XEUm
	rnRdzZQ3lsauRCTD45Z8jk53Wp4xeSGgbinJjU/lAqG20q6XQkymwxCA9AaTHIT8UW4EN4xttc6
	sg5SC2Nv9AfdEVYQd0H5TVrYteQnLX9nTJFuUbg==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr79316745e9.27.1797841223733;
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161615845e9.4.2026.12.21.00.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Date: Mon, 21 Dec 2026 09:20:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
Message-ID: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vwg3urcuurkxt35l"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-4-alastair@d-silva.org>


--vwg3urcuurkxt35l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as that introduces many
definitions (and thus build dependencies) that you don't need in this
driver. <linux/platform_device.h> already provides of_device_id, so you
can just drop <linux/mod_devicetable.h>.

> [...]
> +static const struct of_device_id sun60i_msi_lite_of_match[] = {
> +	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
> +	{}

Most of these structs use { } instead of {}.

> +};
> +
> +static struct platform_driver sun60i_msi_lite_driver = {
> +	.probe = sun60i_msi_lite_probe,
> +	.driver = {
> +		.name = "sun60i-msi-lite",
> +		.of_match_table = sun60i_msi_lite_of_match,
> +		/* Power domains cannot be removed if in use. */

Is that something that the subsystem should enforce without every driver
having to set this flag? Is this a good enough excuse not to have a
.remove() callback?

> +		.suppress_bind_attrs = true,
> +	},
> +};
> +builtin_platform_driver(sun60i_msi_lite_driver);

--vwg3urcuurkxt35l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso4UEACgkQj4D7WH0S
/k4ouwf+NCNTlsNUekQJK0XNHRYgAQMR+37mQ578y3n6hcNA8pvK0iX2//dzATzY
86bD+jKlCwJ6a/oNamm1qbUiXPoFDBOSe7344T8F9Ciak0X9xSVJsbIHrxiTM99U
6mDOwYINhf2EbpLbq0fXrDT9mwmoqIsn8MmJoIP48tqHSMi6YyOT+n+Nr/VPJtaU
3s7lzoTqsBoiHMfzQdi5s8k609gRJif5EjYQd1wSltWuBnZ+h62z25OtAL0178JU
Wx2xVTKaLwfVwo7Wsbg/1nSBzzJDuvgjVzs/BbhoJVqwtZbv1iS+3K5vvUjDa7EI
KOzJnYYEE7aAGeL+bVxzfOaML7dOKw==
=3obn
-----END PGP SIGNATURE-----

--vwg3urcuurkxt35l--

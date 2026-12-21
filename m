Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840471;
	b=lVezd5m0BV46xxogJygYdJK4mmhC6xxuXTXMZo7bX+Qyy1VU6i3G7Rb7ETMThOKffbkX
	 EbzgLByzRFdszMIej0xMzwk9UvkSe7LcZkPbq6Xde8/ms2g2tcarR3SW6wDy099VIeUDH
	 GxdW/oOLGOJK1dNCAUhdDgVVHGL6qDeSgE3LUDV+vWTiYox43yNCfZ/HZub77v7I1e1Ye
	 PQ2bao6b3f+33SjGehY5YIYIgnPVk1geoSbyXDz6DfaFYf7koDFZTe32wVtulb3WPKYsX
	 hgHxG3S9T1ApKcXsVJzbX9K96fDuhjR+1bgnlcRovuIxbYiGi2oDHq/gA2DMywpzyVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
	b=hY0eOFcpxvJKy17uS+0S548yEcrYZDMdhmD6gSiaVBrRl1P55XCmO/rphHY8vGl7anPo
	 bt8J2AuWbJx+FKTx9HwC1MOR1uuPyGB53kUnck+nuQy9/AN+66/7S9ahC5leQGXWQNCAL
	 BCOZtGyE3Kbcuausty40GBkddqAIZFxSLFWYzjpN08zAJ2l+vrdZC+SabBBa4sLGeFaNz
	 qEbdaYnbUTudJiiYRd1/v42hNVgrC7XrCMrhi6yk3eZUHfGCzgqV40Z7F0JqGg6yp1ypg
	 p6m+ZupPu5ESQob4uqdS0lsSZWkpvZ6OMCCD3s209tSVG0fWpNNL6GHHvC9KODhZrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pJ3fqENH;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3178C606A334
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 08:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3178C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pJ3fqENH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so34560125e9.2
        for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840469; x=1798445269; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=pJ3fqENHgj/5GIDZ4NJIQItMo1hEvYQW0RKbNuF+Fxey47C/wFJxai+JCMvV7Nxguf
         /7EGaDbH04MuK6KSdfSiqJVBPMcJYV3yd/L+1xgDwt+ldXIiB6QjLF0vkJSzL8MkLndc
         eygyTl8m2PkYbz6E8dgobxF10koZ8GLDaj1PZQ8Cy35ZF/Q5B+6ZfwiVIuivX5TAjhxu
         u9X3zM5OIS2YRf+pMQ2SfMXpxmGK1XRNZHMEe98N2MJF6QlfLSS7lWo9+UNIcWIZcI5W
         0jSViiZGzDXBMptGjZ6ZQYxkvRjpO+3Pub0XMfgzw8RypdCoqc/csyzPQf4QSPPAcHNw
         Q4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840469; x=1798445269;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDefRzcp0V3Iyp2HXAvjvEILR7kTNL8iTFkQ8To4eSk=;
        b=or++MISHWtOg2QoA8ahFy5ZP9rwZyDWA3ItQxAGpTUJYTY2KK/4vHi+Br1Tn8nEFeZ
         rs3RHg75VSpDC9aYx0yZNIThiVCZljLX/pbqqaQAj7nh1DBUKT85urOAvBg+nVjXgVP9
         ivPBSxZuUkDLNwYbx7eXWNsP4eMVbqch1IeS36HzisdoKd0IJzqCjrpZSjVHGJER1LOh
         bIvlkQBByrQwJmpDKid1ZDbT6VQurDxJM89sD7K0KSPHLrB+7iyqu9iVJyJCmQ+tTbSz
         k/GefQY2vzwRul08zS10TE83XEbWtdkYYeYx2JmOebeOdXs2mzgf8+Bi2pv50iIeNZQT
         sXzw==
X-Forwarded-Encrypted: i=1; AL+hErE3/N0vao0D1DUwu+CtrFeH3m0aQSbsQ/2fwlD+02Rgw4iyaDrPBjz5nLr1U6KwNyB+pdDGh2i/IQOzSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcxGa/zCIELwmib+x5ujTRnQNBdVDR4/l+Wt2Ktp8Hsvv0ne0v
	qVCA0efAiRA8GrmesUx4M7/SBBlzS8/DB/HHamGVsLwiN6Whjiacbzqiz+KwSfo8kyI=
X-Gm-Gg: AZFdTZflMXxvXYAC4GfhB1U+4tarZbzZLkwAiGKebSjfcYbor7AdMEBLesWSuAWR+yr
	ZGJpqxIFwLJ+qflVEg6IyVpdTeUj64YlAh/nTCpZDJhl4UvgmW/aRr/S11bamt8Kbwuk3UvhXBs
	FdrLpXssDT08+0FaB+8Q2MfsjKoc5sbG6icftI+Cqj+ep8Cdj2iCD4CRtTqjvudf1Hjrfovr9ob
	OtdAuxSk8hCScSarzA8wSZJlFNbCFkd/zKRpMp805Ov8uOSXclInp7MLwaOUhWoa3zhiD2a2W9P
	0/zbXPUdYE/S7LgVxIMrde5rzGuK3L3yKJdEAqpZwQYpfdGtepiN+bKzMNj0dgo8aKngiTuaZjy
	gglQKadmvCLN8GIUzAvDBjmZ6HG5n4at9lQZabLHMVNP7Gl0oWNQRG8KY9aIC9Qnlu1yLmRZN7y
	5QHjCF2SiIEEYaMCX8iFAgWGbhWWYj6H4x+WuH/WW5Jd5OXZrms1SwL5DXTfVz0hP35g/P4Y7I+
	7ENzktDE7r7k8ofmusHb1pojjHspegL2O1o3CZQ/SUiDUvR/gmydSuqvpr3JQcAy1KQrKLfXLHT
	DGz6/wjiUhrRogbswOUqso/VUgABMnU9xaf2Oi7Kd5RD78Rus/NxBAF35dQaPbGrF/ViOHmfP4h
	gMe36XfShTGPi1wPVb1A0C1y7Vrhgm/QQILSXSw==
X-Received: by 2002:a05:600c:64c6:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdb2545b3fmr95419715e9.6.1797840469545;
        Mon, 21 Dec 2026 00:07:49 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm178985785e9.10.2026.12.21.00.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:07:48 -0800 (PST)
Date: Mon, 21 Dec 2026 09:07:47 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
Message-ID: <ayjdmI9xzTT74get@monoceros>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-4-alexander.sverdlin@gmail.com>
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
	protocol="application/pgp-signature"; boundary="b4ix2ag7p6mmg3n2"
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-4-alexander.sverdlin@gmail.com>


--b4ix2ag7p6mmg3n2
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/6] ASoC: sunxi: Add Allwinner A100 audio codec driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 09:32:06PM +0100, Alexander Sverdlin wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which gives you more
build dependencies that you need. Just <linux/platform_device.h> for
of_device_id is good enough.

> [...]
> +static struct platform_driver sun50i_a100_codec_driver = {
> +	.driver = {
> +		.name		= "sun50i-a100-codec",
> +		.of_match_table	= sun50i_a100_codec_of_match,
> +		.pm		= pm_ptr(&sun50i_a100_codec_pm_ops),
> +	},
> +	.probe = sun50i_a100_codec_probe,

You're aligning the = for .driver, but not those of
sun50i_a100_codec_driver. I'm not a fan. In my subjective opinion, just
use a single space before a = because that's the only way to prevent
diverging over time without patches that touch more context than
semantically necessary.

Best regards
Uwe

--b4ix2ag7p6mmg3n2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3k8ACgkQj4D7WH0S
/k6xUAgAji4HKK6YKToWhU5roYJWOa6mCnHSRliuKpeECIw9t/aq+NZvVKUvWnM6
Pjh0hRLlDlIftHaKRf0wIM+0+g2Fl2vQ6cEu6F9a7OPEKvrA/ku2+qgD5qN4L/xs
kpD1rbE1FdrfQltu35IkQl+jy027NTTEdqkuenaaaGWxO0hVgKG+X+4b/XmIAEm6
nKs8POBw7OB351QBf4QKRZy946OB7qonoAxrZp1IBHbZ9NzpMTBBIwado/CHUA4o
vyWF9k7RvyIjdaExjVKtLadXa8mY+KpG1a6kstUO+ed0P8ejGVZQMxXlV7QertNl
hclarTiIc7CzwDmcDb1nVWUPsIRgHQ==
=kY6u
-----END PGP SIGNATURE-----

--b4ix2ag7p6mmg3n2--

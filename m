Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102180;
	b=UJ52wOgDwCvE9HGo9fJaysOAaLs8M2Q9u6ImM+KmwkBhfX4aflCNi2wLLU0tLgKERDfQ
	 +i26m+pWQYxhRu7k7coHnkmKktpAXSBnEgeE3xUgxIWCPjubcrll99cUGqjG6suhV/Kly
	 HyOa0pqUElrP9+OGLyFG32NXNwlXgYUqWDwTbeNvd3YKI4AcByqOZg8p6xnKOP2SGEgNK
	 MpAJ9l6MJKGVZh8pacRTDba3U06sbecETrkB4wI6fWCeo7g1RkwLDST/+ErxzcLpneD5f
	 XZCKsLC/608OmNfesoo06/yQcMW1kkm1UTqSLCKM39ojwh3BAHu7hhZJB59q1C9gAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
	b=N2ZOE7F6vW8oMY8hS4L0npPJvYcJNpMSWntW6HsMAzBDkOPseB1+sXg58zpnC3lZPzNy
	 8Wm5lVevapTzdoggg0pnRnAWc9h7T4r9rSRaWUMqRsHGDa2OaaD49NXFsRqij3tKT2Gj3
	 oqdpj+wXkMJMivKuKUHFQmpD371IM+bXb5pddL3NNWRJYcCGYyQKuwIzmxuMFrWMbZc/N
	 i2CP8he0zLtmzW8/yNL95+y1Rbin9cceTHJIf4MbqwTCWL1s807BO1zaj0TIDRWFtwx3L
	 lujT+53Hle4zYEul4bDHvDBLBxl7lxvMAWXK29AJ/txfEcsMR1ZjZGPW1HZ4Z/QwENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsRmsnnC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F55606A329
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 05:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsRmsnnC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so143744685e9.1
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 21:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102178; x=1796706978; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=VsRmsnnCFsDUfzZWPYcX1+5/3nVc947GvtNTK0SC4+ddsqCR8GL5CQAPuv/ZVlFwvM
         qENoMDnbgEMhiKUYe2i00Jw5HNtvbVPTWN5gxWdSTPiQ4FyqLbrQsM9q9PCESuztJXr2
         BDbOktb1EdIIpglAi6p1FrBNCkReUyX3QCUcA4wjt5Ym0NrkFLnMn7Z7/PdDKNGxOKMc
         jO3LPwBjNBeYTUdNfzx4j81nMqDr6jVp4HAxT1UpY9DrYNbOlgWhFimj+ZnzAQU36uhc
         9RaI/t1IQac/Tayh+RcvdK/bjAaKatsjZzcGpPz+Lt+L1H/93XC2avxncIMtf7fCuBkV
         netQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102178; x=1796706978;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=umBry5o0c2WEfpdY9cEuOpoAItfl0NJckUBII8Axeg/5hlOE1QmdYxHIVr9loECfJX
         4F3xYNPyo2rA/7mVrKE8XwEU3EzHoZH4dEMyoODisE4wsDH3d5jQcXgRoM1Scd84o3y1
         bT/dWocL/3L04EyI0hDevQBEzqBN9G3f1bmLk67ey4Q9rdZLX8SPNku/vBPeF1Ol/a5r
         ehfv5KMz+egOiSBhLgpFqzO9n68OO1dXnOUsJ6M08zoN/LN44qmU0Eqh/3nkAfU5H0Kg
         FmBkrF5p/o9IIhVY82dn1g+9JdtMOgXIavg1IbdkOYPTYkRsDg5gkDRXqRxgX1P8GsCe
         wG/A==
X-Forwarded-Encrypted: i=1; AL+hErGWAorczWwodvHm7+GAR1N58oXB6+yl22XuODSsBxG2WIzfav1LZA2A0bv1h0BuP9kpmsbrhdwrfgEyIA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MHm4XuGJckDAcYe1hjgMfRY6uILVdCY1mEnT/CGS5KPutK3AP
	uCFGfLo5cbDCcedL0jzB6MtYzDlgcTknP0zGbIv7+4cvieLoPC+Qv+Wy
X-Gm-Gg: AZFdTZd33TzuInkTlUjiOzwSjGoW0SWsQPZZceNw9S0Za+66NqAlT5qrYEYRlzYxW61
	ewAVSZyTNko+UXSRojlPz2N+bhhN0m9IUyjXkVYo3AnrvDZcKrT3uxbXSfaXI0ep0p0e5LT8Q86
	XXtCA1FGmesBST5GGfJuUes//bX/CuTiaH62qKD+UfzLywBSZaOLQfPVlbTJaukAgmMqlBRXWEA
	wtxaSmAsurLNbeSPmDEACKnVGIRpFSveoGQjcdzEdHoyIugah6xaPsZKCjp5ZRAutKhOLDcWeu1
	EOdquhG9RzNu7ftmHamGrpmhe6I3y5KXphzaUPIfwhqIMSRV2PxX2UZKmT3K2/UvwEop3ikikXR
	8u5fYwt+RG3kLvH3iNUJOqW70cbNX57btSYZLrMc2k3/534WiTsBddljKRihFFXJ40qWq146yar
	r3y6kpBLfTk8dj5m8HZBePat0wS31Rq8Suz1Fdbuw7vVdPkUlV3h4iEgI7BUiR9puyjmRGYsJGM
	vIPz+TFAX2WoUayxEJc1wVzABYvduuHjOsHN6siMOlmt+i/rZwmzXrAvY3abECFgjdrtLbpkF09
	ulbWKJT863HdU1Q5mIiNGAXfBM4U4gvOqh6r1APlh+r5cIn+9nCQAlSxTkiqn0zLTx3qOvaLsXi
	PIW98IxTaNcY1t3he+j/L6J8MxtOn9BveHe28MkCpfe80OCn67qxIono1uta6cGjhd23QKDrgrJ
	Yo7N+d7OVqeGZwB6n2O9NiuXXMatFlQ2pPDl0qYCh80RgF/dfGDJ7Bcx27mwwIrfo6hzNi/ntP8
	7TC/u+We+qAPcXN8Hgg3ObAktNtKfAuo8T+S2thbMF8+y2tiCazqaxG2pu6MBo=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr251198815e9.8.1796102178454;
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1094824835e9.3.2026.11.30.21.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ian Rogers <irogers@google.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Paul Kocialkowski <paul.kocialkowski@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject:
 Re: [PATCH 01/10] phy: allwinner: phy-sun6i-mipi-dphy: Set .owner =
 THIS_MODULE
Date: Tue, 01 Dec 2026 06:16:16 +0100
Message-ID: <sPybf0hCTDqm7P1-tlu10w@gmail.com>
In-Reply-To: <20261130225428.99361-2-irogers@google.com>
References:
 <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-2-irogers@google.com>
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

Dne ponedeljek, 30. november 2026 ob 23:54:17 Srednjeevropski standardni =
=C4=8Das je Ian Rogers napisal(a):
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>=20
> Set .owner =3D THIS_MODULE in sun6i_dphy_ops, found with Clang's
> require_explicit_initialization attribute.
>=20
> Fixes: bb3b6fcb6849 ("sun6i: dsi: Convert to generic phy handling")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/phy/allwinner/phy-sun6i-mipi-dphy.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c b/drivers/phy/al=
lwinner/phy-sun6i-mipi-dphy.c
> index e5a9aa3f4aac..663b3d4d295b 100644
> --- a/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c
> +++ b/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c
> @@ -535,6 +535,7 @@ static const struct phy_ops sun6i_dphy_ops =3D {
>  	.power_off	=3D sun6i_dphy_power_off,
>  	.init		=3D sun6i_dphy_init,
>  	.exit		=3D sun6i_dphy_exit,
> +	.owner		=3D THIS_MODULE,
>  };
> =20
>  static const struct regmap_config sun6i_dphy_regmap_config =3D {
>=20





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063683;
	b=b4PMyY363y7e3RKT/rBMrnoUssr9FNQUYAjhSlCKQZBl+0YgPAm6RZEz622N74guinRX
	 y6Ia9J6DJVBPq+jdFCqILTNvM31KFoFdKH13HS56awB0zrMReeOPR2wNVqTbqiNCfkf4H
	 Ndlv9R1jpppiLttoEynTtYAcU73laDCnV0kMMmRS661BfPS5DWcBehPKUPHA4m6oDE9Ih
	 QlY7iNDKMh1HtkSgG2S1An9AnIwU9bMbEbgYnTNXzUchkVEbCH7vlVUBLdiY3FhP7fV9d
	 SDJhgwg6/1vouJ3LKWLM0x/AWVE56pIzu5PA59oAoMskNh8xQkGIYvj/qvACuWfaF4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
	b=yyqcMaMVYjNUqmlX4+FPXFFzfve2y8McRt6s03/a5EOSjY4RZxrRhhRC+O/U9z6YZbo0
	 pHNNP+SRf6HDroGJTtBKBEmB/4RSfBRvD9dw8IZVedENXKAku4XrGq8cL2RWxC6IwzQ3T
	 aOwifo3QzDObCV7L1G+xLpUtrZ7l8ShM9Ovwteo6gO0T7lG5opjOlLnIWKMvyswHZ1Cs6
	 6qcSDBsyO29Bg9ZLTRfRVYnhZKjE/1gpFCaQYJ7kb1FPbKEDr2IIi3f3cRDmvguOsnElv
	 pLeaXQSsmUhFkzoFmQpBmxtSYVz6g1jKHidKD239zGAzC5Kw0MPar3C36P5xy4x3zlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8Xkm9cf;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C96606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 18:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C96606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8Xkm9cf
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so111807835e9.3
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 10:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063681; x=1796668481; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=c8Xkm9cfAskm21qfknpB7WN0cQDIicd7AThdUoXy/quGTX1Ih7noZ0dmd5dRR4FH1s
         WA1jnu1d1siOpXimB7s9DSlUFrpSe4K4VIWO/Ol8JG8ZtHB8CaNlZ1HPYbV4auEODoHf
         0kp5z4MreWkY0q3xA3Q5Gi9BEX2OQBdzMu5Wkiuf4WeHy6pDjMlhpuxQWHoOYq5Q7kTz
         5a5MNSzjXhh9Uvw77u6nuAegplstZA22xqmZyptRURpDODyH4AZ1PjCil0lByKoaRLo1
         gyvR3cksR9wBvAJr9wcqebMDhpyHlj2ON6EB/ikFceQ/O/1qyL8t/E5Uyc9uPZHCF1LM
         Bvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063681; x=1796668481;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=nKlHUbeL1jyyrQyzZd+GJ1jzp5AD+uU96gpl6bZI9PgaDaDg0MzUEvbT/xWIN+GTH0
         fznJvk7i7kE9O6UhKU1wjBafWphq8KR6Tukq9L2t73WxDThHV3v2dAuiACPrEqQiwfyE
         wHra75f3xBOPpgxOlW5nmvHtFDQpN48p+sElISStPcqziQu+GjKrM74N4EdrvuL4k9ip
         HAHXqFNhMwL7pjoNzDnXYcl13nL3AOeGTueQCEqpqLZKP5sukYxwyhaV0WZtdDKBaQK7
         D7wAaZiHRtteDAI25A+th7adTJzafzxJ6yLB0ECn4veg5lMhwofr6ACaFAyyu1PHQGXP
         JuWQ==
X-Forwarded-Encrypted: i=1; AL+hErE4x1si1cFezzdRsDhYufOeE6DbM2uuwVBVmE+WManrfyIaJYZbgk0ny7g74KoE7o/DjcGWvp2OpJl7rA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8lAZw4dXe1vHVmkeET0Wu/7I4lLBcp0/FifpOrySKlk9a7tH//
	MgVBkzawafRwKJ/0ko10bNC8JA3YuM3akZqq7JE4EBDAHT2bGV0NVLCi
X-Gm-Gg: AZFdTZeivSSXGeTiEN0m02pUY2OvGnsJh3s6YqoKMXrWi5SPclVWKIMArQRQj3/2FmT
	TnCBAIAcsdY0Ber5ywJ5RJmXFmS+Lmy1gUZWabN+7V8+E0Pj/w3g6PkEhzwUnGKIwDaTpck+8tq
	yYebs8WMbq6rtTmJ3kFEdTCuySZjVjWo/Aq4I/u4LhU22yCRDl3zbiLEnBy+cltBe4ofOY46cR7
	5hQk8cNULrG8gGUyyPa4zBq1pb0Jxj0QJHOFxfk0XDhjPV9UVDk25zQbXBsQl8kTZaKqdZ+/31a
	KAes/OvwdInxS+og3aBEzyx0muiGeOdepVseL07BcpWBpO7fhHRQzgokgU5iWwmIDHc/p4v2MYA
	VA8ndXSeioldRWBWuO0yvV1phsIcB/qbGcWkHJONEciEne/Ij6czYwLttwgnILdSZAzWk7m/DLp
	bPOWmsOlpjzRG8uA12p6zXf8aCS4lnsfiFmwGkN67Ec+hpMgoBMeopmAwh1w6mYc2hTh42vs5YN
	prwpRlc/91An3uGyTKoH7w1HU/aIrOC4LKoQW04OdRt2sLvpA6YHbpGu8nmq7KubUPBI47hQ2Mj
	e172/eBnBQC5DsemjYxtA38S1gs4Tn7DqRjlmCaEPpjT0wF/vOdv46UtqjiN3h0E+HW1jrfAIvD
	KSQzshMHRhS3rirPzW+cTZHYSHuatX0hLb64KIHKcOlXI4JumBnCyPPaW6/Lf4nj/HQ7ohQTDp7
	vsGm5vtFk+WlF4faZXm86bSr9vLpQZg7DY5btfFM9hsQVT21DhfMleTZmPeuZn3lnWOsUSe3IqS
	qwyzC672DHvZtjINdTeSotex4zea/StLmXoGR6Hx4KShwyDNk7sTpJVpEmOKKM=
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id 5b1f17b1804b1-4bb88816acemr757140435e9.22.1796063681282;
        Mon, 30 Nov 2026 10:34:41 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55307773f8f.45.2026.11.30.10.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:34:40 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, wens@kernel.org,
 samuel@sholland.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, hppiscas@163.com
Subject: Re: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 19:34:39 +0100
Message-ID: <E9sceydKQmmEBvRPbNattg@gmail.com>
In-Reply-To: <20261130132638.83998-1-hppiscas@163.com>
References: <20261130132638.83998-1-hppiscas@163.com>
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

Dne ponedeljek, 30. november 2026 ob 14:26:38 Srednjeevropski standardni =
=C4=8Das je Pengpeng Hou napisal(a):
> ccu-sun8i-r40.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.

This sentence is a bit convoluted, "Select REGMAP_MMIO instead of
relying on other drivers to enable it." would be enough. Not worth a
respin on its own though.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 17de4c857b1f ("clk: sunxi-ng: r40: export a regmap to access the G=
MAC register")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>=20
>  drivers/clk/sunxi-ng/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 6af2d02..82e7322 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -122,6 +122,7 @@ config SUN8I_R40_CCU
>  	tristate "Support for the Allwinner R40 CCU"
>  	default ARCH_SUNXI
>  	depends on MACH_SUN8I || COMPILE_TEST
> +	select REGMAP_MMIO
> =20
>  config SUN9I_A80_CCU
>  	tristate "Support for the Allwinner A80 CCU"
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20
>=20





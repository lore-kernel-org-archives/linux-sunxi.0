Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795886765;
	b=3x5FeB8+6rLfx0iqOvJ2dh/0AqfJ2oPL0R01BeOkyZzHouHxmIj+DBln/sK9N8/xREax
	 SbW5WQaIx8Zmj+jPeAdEZ+qgk5Jv+pnmMT5zOZayxbKRjqbvxyS9/GT341zsvGOYQblSg
	 /aAtWhMrex9w+qWJ8G1YP+mxN9jKf3WguITpYTh3kCrjd9Pdiudj/tbUbSuTO8gYcEY48
	 3pv3fibXDYAbHNfyQYQn8sMPg/fNbMMqhvLXBo8iV+e22eWFTI2vfPgRaD62gzGXJwYnC
	 zZ4hhLlAPtIbw2+PB0Xsi/FbXQL51JXnPAY7BQqX5otFEB8s6jHWdeh3KPEwi0JPy4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
	b=Fp7c6RGFWbN87wWwE2tB6rDFNw3cX9+NXFMrmi5YwMgNO9SkaIUUBcIFx16EO+ndUss8
	 usgCVovUz4P/BB1taD6d71WzmdWMU4D4amsZRf2AaP1zFbBy390jA1AjgpTDDMYZTsNon
	 zBbWC48jzmI3ftyUj5mdILdmJMBWQnBxNSpfKrWFt3AZ2ikvNUSltIJZSSxpeZFr1Ilkm
	 pdhfreZ4VMeHBnIuOKu+KY4UBmQUIOuHG7M0RWdgKBe6GQbaVmPKNRi+JUdvHmMY+rGzk
	 5w5jQWNAr4w5lPdXw/9hTdh4IJ/a5FV4OM+qc4DkB4B+hA1q2BQyl/TzpYE/dOHzZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lC1mtgB8;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD2B606A31C
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 17:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lC1mtgB8
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so83034185e9.1
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 09:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795886763; x=1796491563; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
        b=lC1mtgB8cSPeEmgdCB5HWn2Z78XePpaWAY2KEx1BUExZKC/4zp/ZuilPYgK0EthVEh
         8uuruwJnpuhF3koQhYCIzaqsq+Kj1FYCyVuTkfjgQ9P93gYWYnx0ibMDID2rdAlEroVg
         +M1HNBhK1GzMwCkahLo1ClHQnhFuGS/qgqqo0GLFrBm0L+UvevaYr21pA4kspUvOBICU
         tnLo7Lisw7No7aZ+gVnigsn32RNQXEYb4FQ8sUMysX0RbNjkw+TCCAvJYr3b3/F80L27
         BMOpzNDc7ZQxu3xm0X1ChhLMU9N1hylILZA/DPcJPhTv/vbg3wjrtpiEaiY09L26qCIn
         JUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795886763; x=1796491563;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
        b=ub2a7Mx9HHvymWCLMtemlAsDqVDKAdfcDdFkNjcI+rb8sv1210Jwc0hGRkJ3HWYIkw
         tzjeQlEItcF98PQqvQ4obWs0ntNV7HfksM2n7LPHzoqtEVVrXjAfAWRAN4J2Sahq7C91
         SUpHk0C9pkSnB/ARYgDq2NKYnlya7SvcM/r7DmNU3uN3+bKfnQOQk0iO2Hp/nOLM0xLT
         s+uOWUKl5MQRe3bjCyQ7yf7Rh3KbgwU/Nt8GvkU5nC5OawT5Cr97Ju2gWNlz6K94ZlRt
         yqzwkerxiBa6M5qvncpBQU/e+D1mXP4FetUYAIOHV9bg3gXW1Inpaj+9iF+0DlA+OqlB
         Wvzg==
X-Forwarded-Encrypted: i=1; AL+hErGGUFaOQIAaooi2kzfUOhPGPEpRP5xfgiIK999F8yHavsNqF89wZKT4tHVzyJuvX43r+ia32q+fbYOHLQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+58StYZciMKdI6Tf/L7LRSHzkhOV8KcRefMjLwRPBJQlrdYF/X
	kiXlrM4KVYmcHH+6e6Jjm35g2h4LSc1WVjtsUlZ0qWVUmDEzTwQwLbW7HLmYYA==
X-Gm-Gg: AZFdTZdnsyL47GRxh+YGUiVP5FfKErywxZCZu6ntEjkypxwg4wFZg9slXEjokzzqgEC
	W9TMBA6iWFFm7J/wANy7/3YGJQeF7bg5J7daUPEPiI+rpX46OmJHWISUVMZ8OU7OE2xOZP651FE
	OabPVDttjvS2MZVNeQxY5fZhsuvkdDkjIky001UKYpnSktQnafYSJbLWR75wQYznGDA2xlpJQrK
	PjKwk0KHR01EU6JjtVtn2Yzd7oJgMrwau2T0cE7gtJDL+hH5pDueDSq5uNPZwJciCDgyiYR7uhk
	TqHzwihVtHmZng397ELH9jwM5XVY6rJTJXibVYZzm4I5XAeXGnVjGic83J9A14Xchyjt8mc9IiK
	sNM0xIqiHlLKta4YgH2KvwyCSl5ijRm7xqPF8jOxhmxCLoWG8FSQF7YrTzL3W6Ndsx9WcYhI4m7
	iNeTk1LUgwyn7mQootOFa5J8EFh6JQWuCLATDdRP8ACpyC9ZH3cd9jXasABehEHcnomDr2KLMW9
	85SgTOQioa1P95UMajp24/l0NrZ6uHrjJ+UK5cD75AWmoJPJlmeNVB1S4l7fcnhVmDVnsixpQK0
	jMX1KQ0YuGSwrfcAbBrI4qtkM1wPRdYxsRwBPkoDXoDTKgU9PseJVWVumrZKxHkTx2Ul7jVpcCT
	ZpUz4zp2cXM9/u1TWq42ESKtmT9yg+JdpmKQsLvbMBTeWzT0Wheul3PUS2un1CTxMrfDliJft/Q
	iF79cNGd8ohNPUSMfwE0wHg/nWuQveiB2xx/7suwTp31XyLpHE1HzfAIYpSXHQEZXT18nQiUY/y
	Rj4V4loNq93gQ/idYr8sbH8cg==
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr606270145e9.0.1795886762883;
        Sat, 28 Nov 2026 09:26:02 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm53160557f8f.49.2026.11.28.09.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:26:01 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Alastair D'Silva <alastair@d-silva.org>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
Date: Sat, 28 Nov 2026 18:25:59 +0100
Message-ID: <M_-Hi7UNTRSu4uxAGeGpEA@gmail.com>
In-Reply-To: <20261127080625.1982574-1-alastair@d-silva.org>
References: <20261127080625.1982574-1-alastair@d-silva.org>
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

Dne petek, 27. november 2026 ob 09:06:25 Srednjeevropski standardni =C4=8Da=
s je Alastair D'Silva napisal(a):
> sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
> sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.
>=20
> Assign pd->pck =3D pck during probe.
>=20
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..46632278b8f4 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device =
*pdev)
>  		pd->genpd.power_off =3D sunxi_pck600_power_off;
>  		pd->genpd.power_on =3D sunxi_pck600_power_on;
>  		pd->genpd.flags =3D pd_desc->flags;
> +		pd->pck =3D pck;
>  		pd->base =3D base + PPU_REG_SIZE * i;
> =20
>  		sunxi_pck600_pd_setup(pd, desc);
>=20





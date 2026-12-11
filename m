Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006728;
	b=xxb4iF0yb/xRF47oQjcFSqDyV43caXCIML8qqTdX9QQg1g0g9v7SfauzFSpT/FRMa8NT
	 YsnLY0b8C4weV/HTAK6ki/eUCmAaDE/jT0GrGnqv4/HDDAhvECPTGdcwjve3MPuVInzhM
	 BSizGhiAA331JBpDz9iIcLyuEGcCcRQheSna4gceMHHwDk1ZtOEASQGPpi18JtwI+CoWk
	 df4pQFfyfWP4uYDcx2SJCtNt1y6mzG+tF36+CydXeiO6EXNNGHrNY1CalA8WGFTMpu5tp
	 U2ji/GEaqf01GDv9xfc5nrCHT0vSwsKlAvVR9HPhXlEeE1jDClFYkHZxDbv+/h+IUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
	b=jn6JeGTL6vt58e6UczUEYxtHGo7sqJSQlEq2NCy0kRVHZ//FXkspZgEs5INUpq3QRk6l
	 8LqVOGzSZcxNPLZQISESUyqdBYVk0ZZb7pOFnM0oHb04RlQTrQdRXXR/VjyF08qzNexTX
	 qvoG/y+x5wnmOQiqT6ZxKm7qQldWL26i7GIYxhFKoDPFX1AJWSIIO06dynq5Pi1Imd22C
	 xl8VVL4otcf2lQxA7dZ+uzuN40SkuQwjc5imUI5cqFpXNkyGuqLMJThfsefRSFlTxnC3C
	 8t+FDzATVUuqv9I9Dmbs6/5JS+2AITYB3VM3RvoF5ev3u4iTu9Cs/x0NoWYo3/nUeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGlI8qu7;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A6606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGlI8qu7
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55435ba668so198648466b.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 08:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006726; x=1797611526; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
        b=lGlI8qu74787Y4kjI30hEE85PJVpNhO8K+5NxK/ZbNtLAuvV3RdJLWZpT2uLi1gj1U
         p00/PkG7t/ZHZ34kB66SVzGGvL1ZTClrLmth2K/V84AAQH9AsjretpXQbM2rcFZIDF4k
         ZaYSNTQxpDBoZ5m/e/ys3YqGlc+g9ZLilBo/kKgWimEsvUr3BTbVpJ1bNbBefgEI+v9c
         3vB5i1Ndy/2nETDu6M0U1I+7JiOYHIKiW68NbSvlj58DDomnTRZnwkz0wOAN9OvdYJ9f
         sxvE+0U5C9fSPuDb2UUjOZcMCIES4bElY/HGynRlGOeC7s5vpEW7CoByJr2wJkdnOhlX
         usmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006726; x=1797611526;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
        b=GokKrLUsI0B2kA3HJQWveMWGUYdtlplLk3FFyAziberSs3IlBoQgjvZva/UIdiSzUU
         VjY+bFWnTOF1R4XDjnelOidr9LIU0VD8BTFySh5rN0vyaMNPNqaImEm0+X2kJAvK1yCR
         mJT9fvR4a2xl1CMoOZyB7jL5Uqz760eTlUSgQJIrESzFEWXK79ZzMZADik7MiI03cqWF
         P//ER38vEFCTzOz4TmYlxf4/AB5KSWOfyGmAWJ/zJqCRwudDqZNX1afo+w22AKWecIGe
         6EluKKnlJQQXLScVs1vP2mHv4HQXVQvvyEdM7svjAiSa80RxacD7cU7i7T05xBSG6hvn
         nSZw==
X-Forwarded-Encrypted: i=1; AL+hErFOJ7vV1cc638zKBc/xnwkSRPZIFfMMK4sIDhJSFPHSFIpU0xMjNPNDT5nVmgQq3Z/ZqV+AULiF+biDKA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8WcYccqS3NVUpbxgKIwJWhQweHqRarxbh7BZJWNyVzzjuRsL3E
	BsBmw8UXwxsQ+DfYwZC/Yj7gKaMODDW8EzL2qb+ZdgiQp2ADuyVgxtzl
X-Gm-Gg: AZFdTZf+q2jS5BQ+BygNm0nbKs9d83KVhKwS/ctG2UGV4MpNleZUQVsPmQKQ7TQCTG7
	vjAQO1imikMRmoGmrkkyBhAbEGwazBTGA/lxOgfOxNRqosYQ78gqKff9GNd5MPdQ/Wg0yXyUiQU
	KRXC9Y5UeeGvLqWYCSsYoZezLlD27rs2Rn/31P5UEhoaq55+BDF3lx2cyHsmdg0jL5O9oGmIW0q
	lMNv9LetBBQTR+rMHpnCXJ9DNyDtZ93Sd0P2ZKO0KIiPofoVjkqhLyYVprEvZAAuShXSNH5Q77Q
	gwrZvpbPEdrMn+FhnfVwUTNaZw/AXim8NNsfAct38HvsV01rphN5oJdPaKDoXNVwWsA2MeHacuK
	j85v1k3yKVz7fxIN9RbC6p0qYPa7XFJmWJxC32oDYtC2Lp2733Wl19vYywpdkDdAmU2Ei3YRctz
	dsYPoNrGCO0OJ0+aQIuZH6hko4lFezu7jTn1lZKnU8TXsSip1cCYy0dFNLkpn5JBk9vbMhiLCiA
	Q9PyTxmvYYxaoe5OMIpqbPWmCzN3CI3sq02vJc/ZRucyqZBm3WJ/v1hY4yepa9GudieAABe/S7w
	ywosf1rjn6zIHECvlsKQPmKXemgDc6OnB8eDNZOqGRSZRs5rnZ3Ul7bWUl0tC0Sxplnf5tRDUY6
	VH6Kz8anZzPPECBoylLcmdxXmLEFjWzDESNp9V56K7XuEOC52cdam6B1fEX/1vhBUG3LLfNSQ7b
	y2UEHznQwU6dliAvPOuFIrQP3pm9psY6h8qYpiAgxlmijCrM32twk/ugTPq6+Zu3FQKgFrSZqGi
	owk2EZJQu8FeafSIOKMN7Jiqjfg0Tu9IezS9nlHO8TU7iHRWlRkvfRB
X-Received: by 2002:a17:907:940f:b0:c52:6163:706f with SMTP id a640c23a62f3a-c55d1546c01mr229291066b.45.1797006725909;
        Fri, 11 Dec 2026 08:32:05 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm6586804f8f.25.2026.12.11.08.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:32:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: ulfh@kernel.org, linux-sunxi@lists.linux.dev
Cc: wens@kernel.org, samuel@sholland.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Subject:
 Re: [PATCH 1/2] pmdomain: sunxi: Unregister H6 PPU domains on driver removal
Date: Fri, 11 Dec 2026 17:32:04 +0100
Message-ID: <UVXsH-8lRsGsmQRbBvwBiA@gmail.com>
In-Reply-To: <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
References:
 <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
 <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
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

Dne petek, 11. december 2026 ob 10:20:02 Srednjeevropski standardni =C4=8Da=
s je Tian Xuechen napisal(a):
> Unloading the H6 PPU driver leaves its OF provider and power domains
> registered after their backing storage is freed. Delete the provider and
> remove the domains before releasing the device resources.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: ca677196a91f ("pmdomain: sunxi: add H6 PRCM PPU driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c b/drivers/pmdoma=
in/sunxi/sun50i-h6-prcm-ppu.c
> index cde5a27e0809..ed9d0fd4049c 100644
> --- a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
> +++ b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
> @@ -182,6 +182,16 @@ static int sun50i_h6_ppu_probe(struct platform_devic=
e *pdev)
>  	return ret;
>  }
> =20
> +static void sun50i_h6_ppu_remove(struct platform_device *pdev)
> +{
> +	struct genpd_onecell_data *ppu =3D platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +	for (i =3D ppu->num_domains - 1; i >=3D 0; i--)
> +		pm_genpd_remove(ppu->domains[i]);
> +}
> +
>  static const struct of_device_id sun50i_h6_ppu_of_match[] =3D {
>  	{ .compatible	=3D "allwinner,sun50i-h6-prcm-ppu",
>  	  .data		=3D &sun50i_h6_ppu_data },
> @@ -193,6 +203,7 @@ MODULE_DEVICE_TABLE(of, sun50i_h6_ppu_of_match);
> =20
>  static struct platform_driver sun50i_h6_ppu_driver =3D {
>  	.probe	=3D sun50i_h6_ppu_probe,
> +	.remove	=3D sun50i_h6_ppu_remove,
>  	.driver	=3D {
>  		.name			=3D "sun50i-h6-prcm-ppu",
>  		.of_match_table		=3D sun50i_h6_ppu_of_match,
>=20
>=20





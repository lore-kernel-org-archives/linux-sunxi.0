Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006754;
	b=Of9E9IyNhnvPhrWe3uz8nkD1Wna4QPzjrqhYs/oMbXwcb9/PQ26trnq6x0KgNyn1kwm/
	 Vh3Cry9PIFC5V4o50t1Dxh/sR4gjnwDNDhDIrOAMWiUhudreNfXCo5k1HeGZh0LtQrz3y
	 qgpAlImgv1Ys6C57bKl6zW+oi7VKU8z/p7/sqprxEt7QH5aziJYYWdNq6od7+ovlGfpHp
	 ey84vYsEV40tANhKFvGnL77D7S6Lo9EgfZ81kTE12SOvpc/mHuTAoCSsVdwYCpGXFSdDm
	 eWjKP6Pn3rMFUlG3c88HNfYIw1+TMLl9ddHmFgbqC/JZLNF/wW0DDOOam0PJ8kN1r6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
	b=TRTn5FPODEreK/Dx6G5sL4u2B7ImQAGkKBnPJxWca6kbW7fHK4TqJ3Qb1C0Jj64gyW81
	 RkcgtV18FnY4m9vs5bG9t1I3ssP+TDiP2E9uBqGoWmqt2K0tXcmOFtqSctWUy24oBd/zK
	 qpd/Rk4g4lIyHqKhUf23WIgLv4m45LJP/HWIBK9NpRfZ3GhmZrRdXRAT9SzR2x5Nkm1yi
	 Ziqk4bKx/H6Wv6doAgUC35Rw2F1t6M5/zpxnKWGgU/ooeY+Tu2jb9vG05e+ZnDNn2IF64
	 LCobpCb4USPHnlpC34Ce2F/it4d5yHlJfFsffbWwOgOnbJui8K54UBr9BIAWrQ/AWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdKNz9lj;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D670606A31D
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D670606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdKNz9lj
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6370005e9.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 08:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006753; x=1797611553; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
        b=DdKNz9ljjSEdSzoQl9HCc0Mh+B8bpvdRDOYLxCMwdOQGz7A7v/tqvYvPLrp3ABIHqM
         PPF5k7pkXn+wT0iIbHwQVXgp3s+1vYl0780f2zynie7ud2LoIwGt22AaculF3SssM4+q
         Ec84Ng+F+SYeetIjvh41ZXGkL2k7wQWDL0VVOjrE8mb4WxKbySGnbikYSxvX80RvoZqG
         Szxy/x3vLPgT9IJS3AWBXzN7g5SCkq2Yc33xu8YZKksF65ZcjQPUHTTuZAJUKrLqySfr
         O74WNK3d5QDcB/yVbRguOZ+SFhSF/SnXKguQ7r5lgH62PM/h1n+OQX6KUr6/tTI8WmUC
         nfFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006753; x=1797611553;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
        b=Yf7j1v3T0dmqmCqD+0oZk94T8KE3me1mYcfNuVBTsByN3toLKAnHand7y5nuHeu7uR
         J6Qcgywzq1rKutp3AMj1/UGTp0cdnknAYxvVrkYDBp3TkBnIzPBvlXdXtoVZKlRGmN3R
         aDZYPLjJ5hgzCd+AlIkT4KL0/aZMhZRXb6TBlkQ8/s1X9ZtsoYcbIKIiKv7ZmO3/ARxy
         SFFTnAAPUy/IBuBqYDIDUgr+8lbloONtsDlC0gbEjOI45YUEk8kaY6Aw2PyhPoRVd8Wk
         lnNA3izaQggPJP/7/kYsOoqsoDNEBGesunshcJeS8U5MMn5x2Ob/FRSFZG93j8+Ctz5R
         k7zA==
X-Forwarded-Encrypted: i=1; AL+hErEcboZrcmp3WvmaQOOGhOy0jtmqeFJMqGBJPb9AE99z0OZ1T77uxCMhsPj2gIXEHdXcBcxMVGiguqBwuQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/nqOQLBBgSg1uqoDYdtKpOKXIWxaNPAWDuTslY96i+PRhGnysN
	PchiJrKKAK1byE7ghk37a/mSQ1X9qf5WL8FKQk45JPgZ2cloiV9dVkpy
X-Gm-Gg: AZFdTZcI3AgBJOtapbsPWHBTQ1qvhMw1rydWLMQeegLTAeVdF483FOhRQKdaRaHGa11
	SCF57j866igZDbMIWHR/RVhmdpB/mHWAiAhYl93JgGNP672i7BteizqQhKiZ342L9ZTUCfafCOE
	SkIeaVttcI1YwEBeXsrjkyaDOgNyiTFSN7zUytd+phi66qLWhsIrCCwwDeIIMITH4xunUrj2kkL
	0LaGHZvVlTJkURPYNgziD2fmnTGiWNdP7A19gXRr6e6NDygRnlVyyaJBmHuXdZ/gAqMVoMPIkgc
	DIJ9X/qPmjlYs17ER89vm+YEbGLAWxYXYwUiFk1jHyGvBKtEBzYAJjpZRLcYsp/+yzSxqyS89vW
	eUa12B51hDlhhXp0c9Sb8154bu3drhXcHboKOrBnVfjfsmW3oSKTnNp5HS2lEXvHX/b0NuMURO1
	ICvtRvhUB1SPbvFWJkdOPYsmw7+cz/A7UhtqLYY9rePgv3aYKAYcNwSf6xLuW32e5q5px5drNJg
	/mw/hj7G7h2ztnM8azrYU6P+tWaKrU8e9fA5yx37nre04xhqGrJy/TLTgskAI6xbD4RzMaYUrr7
	V1xLK4y+qdfN/VPVFAXvYMgy1eEUPBUN57rKwiDJqc2eVwdGGEFHHydE1SVVwm6U/FrXJOhUtxt
	62/LXI16TImHs02YLv+OnDqqu8afEGqykPLJBo8fHEtyXibu2NIdAtxsXUF2XvCqqdsQCBZUL3F
	sqmVN9NhvYnt75cH15Xse3EU04x+wb1vyGkPFihxCJJxfdsUyD4fRUUq45FADULWUJXURYO8myd
	gKDJj7MEQ6B9TX3oCKN5CcKe6GYXmCJV2M8bSr+OyXzPgnxKB+4fghW
X-Received: by 2002:a05:600c:1384:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc27a404c2mr64035885e9.31.1797006752786;
        Fri, 11 Dec 2026 08:32:32 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm88305175e9.8.2026.12.11.08.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:32:32 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: ulfh@kernel.org, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: wens@kernel.org, samuel@sholland.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject:
 Re: [PATCH 2/2] pmdomain: sunxi: Unregister PCK-600 domains on driver removal
Date: Fri, 11 Dec 2026 17:32:31 +0100
Message-ID: <A7lPVBskS8Ot_K06WBJg4g@gmail.com>
In-Reply-To: <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
References:
 <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
 <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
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

Dne petek, 11. december 2026 ob 10:20:03 Srednjeevropski standardni =C4=8Da=
s je Tian Xuechen napisal(a):
> The PCK-600 driver leaves its OF provider and power domains registered
> on module unload. Delete the provider and remove the domains before
> their managed storage is released.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..781ed91369c6 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -202,6 +202,17 @@ static int sunxi_pck600_probe(struct platform_device=
 *pdev)
>  	return ret;
>  }
> =20
> +static void sunxi_pck600_remove(struct platform_device *pdev)
> +{
> +	struct sunxi_pck600 *pck =3D platform_get_drvdata(pdev);
> +	struct genpd_onecell_data *genpds =3D &pck->genpd_data;
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +	for (i =3D genpds->num_domains - 1; i >=3D 0; i--)
> +		pm_genpd_remove(genpds->domains[i]);
> +}
> +
>  static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] =3D {
>  	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
>  	{ "DE", }, { "NAND", }, { "PCIE", },
> @@ -256,6 +267,7 @@ MODULE_DEVICE_TABLE(of, sunxi_pck600_of_match);
> =20
>  static struct platform_driver sunxi_pck600_driver =3D {
>  	.probe =3D sunxi_pck600_probe,
> +	.remove =3D sunxi_pck600_remove,
>  	.driver =3D {
>  		.name   =3D "sunxi-pck-600",
>  		.of_match_table =3D sunxi_pck600_of_match,
>=20





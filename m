Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299066;
	b=ReX/zQDKO1thpx0IRD7DlYgmKvecb85Xzc2DhauXmlgotVP079pMmec5gImBPDt3rAVG
	 LEsHEJciYTbly7XVgPonZcMmSZZTE+q++Qo/PW7LeJ3BG+avhXqOonbKw0ulcQ83Yf2tc
	 GI1hMA8YLbwu2Ha0UotPY0AcC/eI9uAHb4OLyoOAIH/t06i/50Jz/+d38o5+xy/0oTwxQ
	 C1xwfFYx6OU8sKN6m79AISvUaBjvPoelV9gyQJRRqy4v9YtOKSdqWf0icM9J/VdLphVqs
	 NBZYskHaN3+W+Ylt6amW775wEkBFP2tSydwiHMh+FEhZv1/tt5l7xflAUnWpPgbeDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XdLniKmkF7onX9lpgOWxx91L+Geowumz/JH4o9CzAJc=;
	b=i0W+lc9fcp02XX8o8sWrYtQ7yZeZVaxgz68mPvmskP7+zNxcGd5I7bx3/05jTq8xP6qS
	 NJlSl3pZFD1hapNbyUSm64W6XAHTmXLmyZAw5pWTdOkWUptQU8Vj00Ktt2iGsG77nb9kW
	 1/JXHXHN5qI9rLaN2ADNk8wI/Vtq0eeneL8Wy1nMU/pA3jZS3xnUR4ha4MT9d8aYspyEW
	 wFEHPQ/XCQWyLOKgolzBCF4IAQkhz8rZlobUOLHYM8Me9xxGPEG2yqN3/gczfQUfdJlWo
	 m3miOIqeO4CYj5Oq96xPYSnt/KshpApAEbeNEdO+734nMtLlbVUsCuq8o4e30wLvE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtlMJVmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFBC606A31A
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 15:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtlMJVmr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7D01F000D9;
	Sat, 26 Dec 2026 15:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299065;
	bh=XdLniKmkF7onX9lpgOWxx91L+Geowumz/JH4o9CzAJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZtlMJVmrvhRgAOdPeBUFh6led4jTlRurkvkFgIlNZNkuCqeI0HF6NS1i9bIrYUrYC
	 6pw24xK7rz1Sw2hmWa2Va1MYwvzwshADAbtUsxhuB85qd4DX0oWPREcklvlI0uXvGP
	 h+tPqvVBGW4nVw3uAtO34Osnxv0i7VJqu4RYAN//2bfxNCsE6/YUDOkBhAK/pYXP5z
	 Ug1raJJeha7H+yEFwVC7Hj2xNIt0KEW5ongpP92Qhy9+p7hLik1QblieaoFqjm1AZ1
	 NFlSBxPyEgsRubgpx1zVIKfR2qnABspprg/7LfDhTwjHZwOz5y5B4B4RBZOKoSJfiq
	 /+jkRiMYDeQoA==
Message-ID: <sashiko-outbox-289064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mtd: rawnand: micron: Enable scrambling for
 MT29F64G08CBABA
Reply-To: sashiko-reviews@lists.linux.dev
To: conleylee@foxmail.com, linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com, vigneshr@ti.com
Cc: richard@nod.at, linux-sunxi@lists.linux.dev
In-Reply-To: <tencent_8C44BE37164C95F26EA935E915E0B1217A0A@qq.com>
References: <20261226144549.74490-1-conleylee@foxmail.com>
 <tencent_8C44BE37164C95F26EA935E915E0B1217A0A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 15:31:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mtd: rawnand: unconditional scrambling in micron_nand_init()
  breaks flash ABI
--

commit 4fb8af73fa946865b0bcf71c69ae90673b1c03fa
Author: Conley Lee <conleylee@foxmail.com>

mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA

This commit sets NAND_NEED_SCRAMBLING in micron_nand_init() when the ONFI
model string matches "MT29F64G08CBABA".

> diff --git a/drivers/mtd/nand/raw/nand_micron.c b/drivers/mtd/nand/raw/na=
nd_micron.c
> index 8807b8aade41c..476fcc0a5c6a5 100644
> --- a/drivers/mtd/nand/raw/nand_micron.c
> +++ b/drivers/mtd/nand/raw/nand_micron.c
> @@ -499,6 +499,11 @@ static int micron_nand_init(struct nand_chip *chip)
>  	if (mtd->writesize =3D=3D 2048)
>  		chip->options |=3D NAND_BBM_SECONDPAGE;
> =20
> +	if (chip->parameters.model &&
> +	    !strncmp(chip->parameters.model, "MT29F64G08CBABA",
> +		     sizeof("MT29F64G08CBABA") - 1))
> +		chip->options |=3D NAND_NEED_SCRAMBLING;
> +
>  	ondie =3D micron_supports_on_die_ecc(chip);
> =20
>  	if (ondie =3D=3D MICRON_ON_DIE_MANDATORY &&

[Severity: High]
Can unconditionally setting NAND_NEED_SCRAMBLING in micron_nand_init()
break on-flash backwards compatibility for existing boards using
MT29F64G08CBABA?

MT29F64G08CBABA is already probed via ONFI without scrambling.  Enabling
NAND_NEED_SCRAMBLING in sunxi_nand turns on hardware LFSR scrambling in
sunxi_nfc_randomizer_enable() and bad-block marker de-scrambling in
sunxi_nfc_hw_ecc_get_prot_oob_bytes().

Any existing board with unscrambled flash contents, an on-flash BBT, or a
bootloader-shared partition will then hit uncorrectable ECC errors and
corrupted bad-block marker reads.

Because micron_nand_init() is controller-agnostic, this also affects
non-sunxi drivers that honor NAND_NEED_SCRAMBLING, such as meson_nand in
meson_nfc_cmd_access() and meson_nfc_read_page_hwecc().

Since scrambling is not required by the Micron datasheet or ONFI
parameter page, should this be enabled per board via the nand-randomizer
devicetree property in Documentation/devicetree/bindings/mtd/nand-chip.yaml
instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_8C44BE37164=
C95F26EA935E915E0B1217A0A@qq.com?part=3D1

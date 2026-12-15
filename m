Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318300;
	b=uzzg4PT8kE5xvMnE43p5sx96VFH1wwPuslAvzjZQemsiQZQcPMHQQ4kpgpGW7OWUiLN3
	 Ol6Rj0+D6CD7xnVip0/5CNFa/ChFOYzbYOVhwTw3nZIm6mTxP4T6Sp96Wc2l+j5MLSqGh
	 c/At04ObzF1keg3iLpJjNhaWM/pYJSG+9RdBrb+QOVQGJ066oIV6kAPTMYdjXI+akowsH
	 tjyFZIGfAdCC03ClFy2gRwgHbXrRX9AV+hgAd3q52E5RdI5yhQGObOOH34BAngEp0rWBE
	 +BG9PJqmbJ+vBa3uHxGljy4gjJ69AqbQvKwuYZcSvd1YXj7YXP3z4hVNWU+cXSmaLHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y+zhPsSU3UcQvPjQ4bmqTcdxOAlOQY740yYEdydZAjE=;
	b=pF7Knp6yJj3yxj6iHrHUcSNu8rY2qNGQtqdjc9uO+1saNl98eC3QhyHCzQ4CociBzr2Y
	 c87ArbGURUiDAeLF9eubuS165gBAOKWWwrN7R3IZHFqR9yfZs80kEDqlB9sKDBpYUxvES
	 iWx4YeHfrp28sNI05hyWGh2FX+BM3tJUy9NzBOV3C7cZoCMS+dRmugrTlO8esi8pyqanD
	 7b4R7dK7JxahEYikS9qFIFKc1aQvW2ExqOOgNUfHGmIRygu9OFxsy56weTx03Zowarjzw
	 vi1jF5fumEBaXLScGEgDwbl9hBLyKzYWy88Fers79wpaXr6zAeckz9Bx17JGUXcLRDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIe7igDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F523606A31D;
	Tue, 15 Dec 2026 07:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIe7igDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7741F01564;
	Tue, 15 Dec 2026 07:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318299;
	bh=Y+zhPsSU3UcQvPjQ4bmqTcdxOAlOQY740yYEdydZAjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIe7igDdUimpZ663H+qVYqJM5TZljJkOlTSlDeRZDPBJSy5djFA6bVEeGWgCvPcL6
	 cgAw7Nu17PE0Yp61SVgs7yrY+g1qAxhT7Rp6TvpTGYqwp2mIYk5+v3CDFSRnyq9y0b
	 vhRcS8Bx9TzaK25IbE7yqK5PfJ3iTFRjwyYURvHOo9GDh9eQpIfXDMc/vP+SzRft7J
	 plkmtODD9PlLODghbq7gwfa9m5EmjUnDZjENaZumVo8KyEpC2alD7n4dJd4ub9/YE/
	 1P5lg9VXq8knzkaplDvCvWRYivVXhnKmD4FTCdSJAk9iT9cb+t6snr9nFJ4lc5cN/n
	 XaEpKnB4ebyCw==
Message-ID: <sashiko-outbox-270100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY
 after dropping its reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rajan Yadav" <rajanyadav0307@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com>
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com>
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
Date: Tue, 15 Dec 2026 07:04:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: musb: sunxi: Fixes tag cites revert commit instead of
  introducing commit
- [Low] usb: musb: sunxi: usb_phy field in struct sunxi_glue is unused
  outside probe
--

commit 0603e48540a9d3444be48d8d602fbf8fcdf0b0cc
Author: Rajan Yadav <rajanyadav0307@gmail.com>

> usb: musb: sunxi: Unregister the generic PHY after dropping its reference
>
> Unbinding musb-sunxi gives a use-after-free (v7.4-rc1, KickPi K5C):
>
>   BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0x2c/0x68
>   Freed by task 329: ... usb_phy_generic_unregister+0x10/0x1c
>                          sunxi_musb_remove+0x44/0x54
>   Unable to handle kernel NULL pointer dereference at virtual address 000=
0000000000010
>
> remove() unregisters the generic PHY before devres drops the
> devm_usb_get_phy() reference, so usb_put_phy() reads freed memory. The
> probe error paths do the same. The reference can't be dropped in exit()
> instead; see commit 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an
> released usb phy").
>
> Let devres unregister the PHY, and add that action before
> devm_usb_get_phy(), so the reference is dropped first.
>
> Tested with KASAN on the K5C: 11 unbind/bind cycles, no report. The
> probe error paths were not tested.
>
> Fixes: 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an released usb phy=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>

[Severity: Low]
Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add support
for the Allwinner sunxi musb controller") instead?

Commit 498dbd9aea20 ("usb: musb: sunxi: Fix accessing an released usb phy")
only reverted 6ed05c68cbca ("usb: musb: sunxi: Explicitly release USB PHY
on exit") in sunxi_musb_exit().  The teardown ordering bug in
sunxi_musb_remove() and sunxi_musb_probe() was already present before that.

> diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
> index a17b1c150626b..285bb7d510a70 100644
> --- a/drivers/usb/musb/sunxi.c
> +++ b/drivers/usb/musb/sunxi.c

[ ... ]

> @@ -792,23 +807,17 @@ static int sunxi_musb_probe(struct platform_device =
*pdev)
>  	if (IS_ERR(glue->musb_pdev)) {
>  		ret =3D PTR_ERR(glue->musb_pdev);
>  		dev_err(&pdev->dev, "Error registering musb dev: %d\n", ret);
> -		goto err_unregister_usb_phy;
> +		return ret;
>  	}
> =20
>  	return 0;
> -
> -err_unregister_usb_phy:
> -	usb_phy_generic_unregister(glue->usb_phy);
> -	return ret;
>  }
> =20
>  static void sunxi_musb_remove(struct platform_device *pdev)
>  {
>  	struct sunxi_glue *glue =3D platform_get_drvdata(pdev);
> -	struct platform_device *usb_phy =3D glue->usb_phy;
> =20
>  	platform_device_unregister(glue->musb_pdev);
> -	usb_phy_generic_unregister(usb_phy);
>  }

[Severity: Low]
Can the usb_phy field now be removed from struct sunxi_glue?

With sunxi_musb_remove() no longer unregistering the PHY, glue->usb_phy
is only used inside sunxi_musb_probe() and can be a local variable
instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-musb-sunxi=
-unbind-v3-0-b3c338e97f5f@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112692;
	b=pvK/mJ6D/QC6wYmI6f3quyG96c73FLJlZvTG2wUkJ8AuJT61ogNrnhxgdfhI62M44vN2
	 9UkH+FNn8CRU8uKNzQf0x/dRMHyqGW3GH6l9Faauv70aQxO4dIwOI0shtvXWU6VW5daSG
	 c42VIBpg6LwhNIVMxSR/ZCKRR7k0mzn9iSYX0KVosD7jfYwMNiemhS8U60wneVXeWgDR9
	 55S+cCohNR+Mutf6cgGD5C8XMsJ8+B4C1OY0l5n1y2gOoSgV71pdNLpszyoHuJB5dik1e
	 1KVDE7QwJc7tb5lOGgBun+uPVEMXlF9JlicJAJIFHTVSfKj/QjDBKXWFC1bJGQUmOgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FUYNoQ+JqAvbhN5eDz9+WqTTE5tr3JNM7YHtp5CszTo=;
	b=mFcZvWkp/V+sYGKwzDLg4lpE42aQk8hnDCwFv3d6IVkbQ3MilAg+XZ8j9oUd8Hu65sCh
	 5VH8/6qBepmo+oaK/kgQk5cW65WcWBCbORolu4A7n4YFWs2FQpGOQFnF4Zzxy8DaOnkMk
	 LaLvzOpAsECI4ErVdQxXHq9XdAxZdBiHT3XcuCEE3GkcO3CU8PiHTLpMdZ72Eo811xQAG
	 vtYRCDdEWnfDgA3eRiskZK565pTBls/uiGiQzpwDcxtGi0pa5jCfa4MVIj4fjmOyX7VLg
	 3O5Kh5rSrZs6Y3/GwvoMuUQ8oWldCL6o+9hk7HrjWLm/w00qaUD5fbUSpTGHATMivZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQt5lKdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5A7606A31F;
	Thu, 24 Dec 2026 11:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQt5lKdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF7C1F000D9;
	Thu, 24 Dec 2026 11:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112691;
	bh=FUYNoQ+JqAvbhN5eDz9+WqTTE5tr3JNM7YHtp5CszTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQt5lKdhzqkA4ivZeTsYAu+Q4YIUI+yfh6RlSJ4SfDbhegtb/w7qcWqDA9UHmKDX4
	 RBuT1bbof6isq+B7VPxjt/X4051pEqfW6HB8BVarZdnPDi2axS+7pLjjMBkkVGJrqm
	 IiMRLtc0y15//0RM9YFa5Jn1F9aihRDd1+slcLiIdpS3sIk8OwCve0MjZNMOcRBp62
	 G+lreVBbngz9g7h8a9UeSvwiExsoTVC3tDtJnfDV3XAEBji6D6jHk1VQ0CkkWonLzN
	 gB8gj0JsX+zsbnDJWcd5WX98gSm/wPKlVGITuZu6zcEEnlCu7h7BY+x5aTGAletCTZ
	 TX704urQcLBlQ==
Message-ID: <sashiko-outbox-287253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] usb: musb: sunxi: Assert reset before
 deasserting on init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobek Brzeczyszczykiewicz" <admin@roadbobek.com>
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-usb-sunxi-reset-fix-v4-1-efb9ae349374@roadbobek.com>
References: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
 <20261224-usb-sunxi-reset-fix-v4-1-efb9ae349374@roadbobek.com>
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
Date: Thu, 24 Dec 2026 11:44:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: musb: sunxi: use fsleep() instead of usleep_range() in
  sunxi_musb_init()
--

commit cf139e4191ac9934815a461ce983d26070425266
Author: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

usb: musb: sunxi: Assert reset before deasserting on init

This commit asserts the controller reset line briefly before deasserting
it in sunxi_musb_init() when SUNXI_MUSB_FL_HAS_RESET is set, clearing
any stale MUSB state left by a bootloader.

> diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
> index a17b1c150626b..ea8f3ee9fa508 100644
> --- a/drivers/usb/musb/sunxi.c
> +++ b/drivers/usb/musb/sunxi.c

[ ... ]

> @@ -239,6 +240,10 @@ static int sunxi_musb_init(struct musb *musb)
>  		goto error_sram_release;
> =20
>  	if (test_bit(SUNXI_MUSB_FL_HAS_RESET, &glue->flags)) {
> +		ret =3D reset_control_assert(glue->rst);
> +		if (ret)
> +			goto error_clk_disable;
> +		usleep_range(10, 20);

[Severity: Low]
As reported by Greg Kroah-Hartman on v2 [1], should this use fsleep(10)
instead of usleep_range(10, 20)?  For delays of 10 microseconds or less,
fsleep() uses udelay() and avoids the hrtimer setup overhead of
usleep_range().

[1] https://lore.kernel.org/r/2026120358-doorbell-isolation-91c8@gregkh

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-usb-sunxi-=
reset-fix-v4-0-efb9ae349374@roadbobek.com?part=3D1

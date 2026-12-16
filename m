Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433369;
	b=UafdhXtqC31EW6+hgGYJoNHwzGrgXtPW6Ql+DOURSZHeS2EmAjDXauLU+1reXvRqdZsw
	 oV92L+pDPSZinU82i+jpYNYQ+zgmRLv+XkrWHdbMXpqeSfIJ0FcUAdJ5+K7UY6aA1UmuR
	 tslxILTOcRmGtzVeJ8taLQfjz0UwgvEgXl3ldYMydOCrRwrgslZE7Qk/ml95Iy8gd6LQR
	 tQX/pEnBoUaJEKEj4dICi0+nWFPOxAr2ChBLWOCTP0F/0RzbSmpdmVMLzPAPSg/LX2c7u
	 rKKcEM2i3X/NQ7qplJn4Yl03oiSQXhax62Q8cbE3A/K15tmaxuPmiRJ3U/XLrJa/XVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jkLqA5x7tW76YltExqdBPMO2dgLACpskEaVdiFbxhcA=;
	b=T/D7Tjk6kLlcwfZrtSWOPaaZ/k2kOPoOTHg0CLOcClYedvFF5ee1Fz/rvfji/Zh92jKk
	 wSzsZwqLbhSje4Z+sQQ0O3P91wVPLVGb6wjKLbBG6oa7Vu61bWkoDnpXTmoCD4nxsEod2
	 k0M1MiqOF2jDxVZaUNOua9cH7kr1Kzm3nRISPUgQMBFFTEMCAyBOgRJZAD3jzYQscBsrK
	 DFUlhH/0EFljWivZzEqEL490yplx7kh/llffjtga9ZTMB+BMgtJBqwDCGoZHT8JyvKPch
	 TKvtfTV4tY421Wx5ikwXCvviEksishEUPvOm+rkgvHRkfJUBOJtTsvn1q9gK82FKA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OByxGMSi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2C7606A31D
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 15:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OByxGMSi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE811F01562;
	Wed, 16 Dec 2026 15:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433369;
	bh=jkLqA5x7tW76YltExqdBPMO2dgLACpskEaVdiFbxhcA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OByxGMSi6vpq7cSqhWq4PJZFXgUPJgV7gbceHQGhKiU4Ysb8Dynz69egnyVI0vsbG
	 bhWIlaXv5OvuhMOeRfCRYvmdATLXEwCicptoFMiF8/MLZlHTTx4spk9UJtGMxIRmpg
	 fZ2/70UD0wSCEgP4Or7XnKBUcYDRueuK33+RV7HIiDfa2l8n1EzP99rrBZd9R3hKGP
	 U1Bsl7piFAxpbFfWSYUFQktUFXvtAAHXz633nxfG6lA/85B1mONnXSu4UfBdWD2mvm
	 Mm1JP18tYz9+3qJyNDNDOLOkXTsRxjuQzQcDPfwpxd5j91zEBVtp9V+97LyE4E9mi4
	 AbrCX9HR27fUg==
Message-ID: <sashiko-outbox-273264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 15:02:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: nt36850: unused drm/drm_of.h header include left
  behind
--

commit 1cd5e6b5011c0d52a6ba3284f5502762e01a92fd
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/panel: use the orientation from the panel core

This commit removes redundant per-driver panel orientation parsing and
get_orientation() callbacks across 25 panel drivers now that the panel
core handles the rotation property.

[ ... ]

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36850.c b/drivers/gpu/=
drm/panel/panel-novatek-nt36850.c
> index 0d1eeba539dbd..a649bf9c93a4b 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36850.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36850.c

[ ... ]

> @@ -298,12 +289,6 @@ static int nt36850_probe(struct mipi_dsi_device *dsi)
>  	pinfo->dsi[0] =3D dsi;
>  	mipi_dsi_set_drvdata(dsi, pinfo);
> =20
> -	ret =3D drm_of_get_panel_orientation(dev->of_node, &pinfo->orientation);
> -	if (ret < 0) {
> -		dev_err(dev, "%pOF: failed to get orientation %d\n", dev->of_node, ret=
);
> -		return ret;
> -	}
> -
>  	pinfo->panel.prepare_prev_first =3D true;
> =20
>  	ret =3D drm_panel_of_backlight(&pinfo->panel);

[Severity: Low]
Can #include <drm/drm_of.h> be dropped from panel-novatek-nt36850.c as
well?  drm_of_get_panel_orientation() was the only user of drm/drm_of.h
in this driver, while the other converted drivers removed the unused
include.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D10

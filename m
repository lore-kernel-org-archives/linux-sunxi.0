Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433025;
	b=O++pL9ot2HOk14Q/H52tLtYmD1JYTCpDk30G1piV/4T1ZoYju/abauVDdPwCSXwX4j3I
	 oXpLUzw20XP6W9QqB/xE15S/33U1zRQ3lmyi+ok5Kbad9/hToTqPBzGhmRkTz9nPAa8dK
	 9wlvlXm8tsVyWmkGvK4POnM3A31/FqSIYUNBtxRCIl+L1vAY+IznNSeNdDxmln6Ly2byB
	 2leMceJ9V8F0/Loos0sXO3SURacwzwnyfU/TOBqbvcNrUKcekqH7ri+zA0Cyy6GsRfBUG
	 26FfZ0LYVUGhT6G8C1D/F5PhMkP++LeeJ/3qyKsgNnyQddgHXEuJYb2CmmhIN2noyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pvI/obbkwZejVYiC2x57Qnyx+V9LracmTYE88qrqbm0=;
	b=ymB+Bvl9hpGlScVazfvk1fiKVOCYjE99d2V0puNdmyDWZ4YivhcTX/ajO5lYfcQNTdQx
	 lLx9FoYsPK56ZZaUqPYV2DTY5XJxgvstjs9B/JDNt7sLJTdSC4aRB4Z9muzGTtYnPb+GA
	 QIFYUsh+fN+CIrAFqhcX2mWwxl/lsyYOeMJNNj7h/Vv8eyTm+bJZJHhMzDzseE1QGSgmP
	 vZDFFMoVfMCnNEZ7Rr1O2tX5o4JcAISh3t0qLo4Xy6ZDJjlWuAfdqM1ECAyqbmF93IKTM
	 o+Kjir8usJsOy6T6R854irhbhQBPnYQd9T4AeVJT1McY6L2b4fyCIGZ3hi1623vTf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMt14bz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2339606A31D
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMt14bz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603A81F01566;
	Wed, 16 Dec 2026 14:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433025;
	bh=pvI/obbkwZejVYiC2x57Qnyx+V9LracmTYE88qrqbm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kMt14bz0bfrntdQZaw9ProIK0Y9+DXxHU2IKYjRSEVxO9Q/HmhqqFLJwHC9xIY8A4
	 hUdLFm8IXpY6wKhj0pCX8OXo2zRPIpo+el7tNacYtri6Wfht9lSTvf12A6Z4j0jkra
	 cZY09mVXRnFhmRTkRuXp1NKn3EkL0TQwTOPmJ+G/gS9LRcyuHCsWA/dByvqVE9fA7b
	 TYzA+01RG+/WC2hd9JDYRY0HtQCUFlZIzLp4ZcLDpOPNRNkFaxIB6lFx2xWUTjj7Uw
	 Rfg8GdIoFSsRrEWfSL3z+Z2c1qAQO7ayK+p/JUVrHhRUqhO8Uz0v57AcOtEmJgiwKV
	 96r7e+g4ALxtQ==
Message-ID: <sashiko-outbox-273256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/11] drm/exynos: dpi: set the panel orientation on
 the connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-2-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-2-10f900a0d5c8@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 14:57:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/exynos: missing drm_connector_cleanup() in
  exynos_dpi_create_connector()
--

commit 7389f031041f3866de0153685c6384cf9fe02c7a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/exynos: dpi: set the panel orientation on the connector

This commit calls drm_connector_set_orientation_from_panel() in
exynos_dpi_create_connector() so the panel orientation is configured on
the DPI connector during creation.

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_dpi.c
> index 69e945290096d..678912d2a052f 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
> @@ -109,6 +109,13 @@ static int exynos_dpi_create_connector(struct drm_en=
coder *encoder)
>  	}
>
>  	drm_connector_helper_add(connector, &exynos_dpi_connector_helper_funcs);
> +
> +	ret =3D drm_connector_set_orientation_from_panel(connector, ctx->panel);
> +	if (ret) {
> +		DRM_DEV_ERROR(ctx->dev, "failed to set panel orientation\n");
> +		return ret;
> +	}

[Severity: Medium]
Should this call drm_connector_cleanup(connector) before returning?

drm_connector_init() has already added the connector to
mode_config.connector_list, and exynos_dpi_bind() only cleans up the
encoder on error.

Because decon_bind() and fimd_bind() ignore the return value of
exynos_dpi_bind(), a failure here leaves an orphaned, encoderless
connector registered on the DRM device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432959;
	b=1oUiHEXGkxozD4Zpfw7Aw3x0Z8vdG0TgeAaZtguK5Nu23B4k1TicGPGhrxwzyTCipKu7
	 lN4/w1KBMfu4W7+EGJmBIRyC9g/nwiYzRo2nXf81iS55HLvPgaAS8zDuNLUKaC6ByWhJj
	 ZgoODMBEDIgVQEfuwDTvWNRsq13/w4EqPl1CXCOL7CxJ8ep0sHElgmZn37OpNaqC3R2yN
	 8KlqFvU9X3oxpcPfzjvY3pdN95hPqK/znqtY6GGQwpRO/GuLIXbRAXJ8xXcnDDkwdtME2
	 aDklygy7uV6YI8GWNuDlhjLkZ3/BVAuPf/z4Tg9rQIrMdCRP4/CmkGKSAJQtjiQcrUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P7YEJgNLRbUAddJt5yQJIbTh7yBDq5EhelEgSzmr+q4=;
	b=2vyNUrTEbkCjoohynLC/jBlbY7Yw1ztV+v5AK/HJmK/JaNNcAMFLJf1cWwfCTpeQtbAf
	 qq2SI7DOucxD7ZizRxjwWySLFeFybyqEnrINrvUcA5cjwY0X0jg0TUL3VpzB6pO9yYRps
	 fL7qr1fkRpxyKjG/BXhosmXHqdEoj0pvhG06AYZ1Qx1mi1aQ4VI/VGDsFfAsy6t5cRLJy
	 3WsXqJwE5ZVb3ZMWsSqtNw1cpq3R+UEYCy8Vg1i88ThZkUzxifvGKycuh05h00rAbzP1a
	 oX10brxLO//zyjFwLUE7ajkPhxQ2zuzq61qwg3kaMskpffek7rIXQNdHmfKPF324Buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJQdSHCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB20606A320
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJQdSHCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D501F00936;
	Wed, 16 Dec 2026 14:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432958;
	bh=P7YEJgNLRbUAddJt5yQJIbTh7yBDq5EhelEgSzmr+q4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aJQdSHCwBq/wl8ZdZUxdpPt596epge152DtoH1MDNTx5sKn6ub5Q9tTlwevIklSnc
	 n8Vr6J0CAjU8nwgmcbmzzoY592N+ZjoATQcGkFk1XNaUy5mZDbPMIO6VwEI5E2KJwK
	 F9KXQJhIlOY76DPcQi22qURy3Yr7e90yuIXboJWKNjvAodIO4ZuP1WHTARNtLrm92F
	 6B8WbckgQd4Eha+80GGy/bII4uYOsSTuuUT5j6VsKPczVeSJslChQFwWwOogUyVsa6
	 9a5KTXZmkt5TDFqFyUbC8j//vqM4LDU+t/reKu9XHkhburYc5WAJgx/yUG+zlmXti5
	 X2QBWscmp7PUw==
Message-ID: <sashiko-outbox-273254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/11] drm/logicvc: set the panel orientation on the
 connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-4-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-4-10f900a0d5c8@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 14:55:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/logicvc: missing drm_connector_cleanup() on panel
  orientation error
--

commit 38ffac3f72d69c94263da148e63ca62dc9712c7d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/logicvc: set the panel orientation on the connector

This commit calls drm_connector_set_orientation_from_panel() during
logicvc_interface_init() to set the panel orientation on the connector
before attaching it to the encoder.

> diff --git a/drivers/gpu/drm/logicvc/logicvc_interface.c b/drivers/gpu/dr=
m/logicvc/logicvc_interface.c
> index e3cd09155721c..1635daad36c08 100644
> --- a/drivers/gpu/drm/logicvc/logicvc_interface.c
> +++ b/drivers/gpu/drm/logicvc/logicvc_interface.c
> @@ -194,6 +194,13 @@ int logicvc_interface_init(struct logicvc_drm *logic=
vc)
>  		drm_connector_helper_add(&interface->drm_connector,
>  					 &logicvc_connector_helper_funcs);
> =20
> +		ret =3D drm_connector_set_orientation_from_panel(&interface->drm_conne=
ctor,
> +							       interface->drm_panel);
> +		if (ret) {
> +			drm_err(drm_dev, "Failed to set panel orientation\n");
> +			goto error_encoder;
> +		}

[Severity: Medium]
Does jumping to error_encoder here skip drm_connector_cleanup() on
interface->drm_connector?

error_encoder only calls drm_encoder_cleanup(), leaving
interface->drm_connector linked on drm_dev->mode_config.connector_list.

Because interface is allocated with devm_kzalloc_obj() after
devm_drm_dev_alloc(), devres teardown on probe failure frees interface
before drm_mode_config_cleanup() runs, causing a use-after-free when
drm_mode_config_cleanup() walks connector_list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D4

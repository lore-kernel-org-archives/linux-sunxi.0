Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008941;
	b=MpWW9+gyjcKz4v4tSUjn7FL/PPVTiu97Ig8ikqGMiH0pwZmvtr+gGlUBboHrgwwwNra+
	 zCtV0rqSkscWtw8n+Qrk1cKRAq8iwUTgvaHdosfr7eVrDW/huhteLHlgb9xrMUwm0iL0O
	 /1LojxIEhgq9nqnnC20OfB79qOMB3vIGpoBVLT6XggfTsUtH3pHfDdDqdT7N6nIBiuZ7m
	 +2M6MTo3CkMbATG3LBi+USCQQKir0JcWs7wuNPAwHTak6tRXnRTx3h4lZZ+vw3QkE8Se0
	 +iFtL9MjfPXq2GbUPMBwCw6Fed8rrHDYD11UiJC61/IwwS48OkWoE05A8/aX7Q9l4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
	b=qrNnVpH2pB90rFhNq4+vvayet4v5Ox9O2xQ7wmDbT2t1Jl5UssDlEEBPjWLzGV0yEjU2
	 Zf9bZJTNhqVOqYBvL8WdMDwMa/S8whadu9TEyctjx0erHu8WRwVpVsuFQzzuXW+rLYbyu
	 w6CRgKaO1HaL45vjZO63fCm1SsfQzsI3xaG8OEh/vuKgOP4/sgYg3zgAQNutPFbfqVhof
	 EK8HU9HQtXdPFFfPs8wnFAt6LZgZWw+i2liVMHKHstE/mxDLjeXEHOw9SjWr4wTdhWPCR
	 cAfxukRQCdg/Si+W07ev1LN5DqEFFf3OMMKp0geDFzVLM7sE+DDuUEDZNlcLqqsb/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWs6jQYy;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF04606A31D
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 17:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWs6jQYy
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso8089295e9.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008939; x=1797613739; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
        b=gWs6jQYy6DRuUHDay5x2qrImBlPSb9InESbfSaC5TV3U+qreWXsAaPpL6m+ltYadmK
         4G5hW8AjJFD6cqqphOtgz6Aj9cyEhWZYnm38JYYbXU2VoqJvqosh9tJ2bYQY6D2jr75W
         oRdAD11yxqSJeVzgtu1hIDchU24s0bFbd8DvJdpd4tb+VJXOotFdKgO9DHcEAwEZG2vu
         IcZxvmh6dHJMKCuRj52s3qSnnGDahbwcjUs8Fe6MlnPEcSvTWYDgLfS82AF/3NvhEeRc
         KGEk2JyMJ8++IYnTAoIq5R3n3hgX21Vdg4jyzvI4y2ihPHCT/4bHtZ4ODwgosgGMdu2T
         0WYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008939; x=1797613739;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
        b=jAetWx+qeb8n1puY1dMk7YYxQVoExejprQpisrsTdVZO7WOGyJfTuXI6Hj8S7X+1Q7
         EMuZmjDrhuFEScoTMfkFpn9rRa6OpiE9SRZIjh7xPKZ9oz53MQIQgPVuwIquyq6PaDvi
         trJk96yfoVZVezoew8e6sSk+KhM4A8EUVDzlveQvy5C0DR6OevkbWDqaABHhmQIZ2+TE
         nYvE75//6Mdc78WJDFDBV5UggTXanT4WMbPZglpWpBsqQmvIL33puJBdPtUlvA96VLB7
         ct9rll2PASk0brut5b8zZbmi8VaU5Xg+FWxANzu/LXMCc36QraUPtNPn6lju08onk2g/
         ieQg==
X-Forwarded-Encrypted: i=1; AL+hErHe0B+P8ZaYaBvniBq6haND8Q7ppCp0VWkapuVvFKz9OeFvQxFQ2YRB0d4QuJnirLXw99fa7HTGMQdCeQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/dqVFbbz3ZsPS8OqLoIVA3dTxW7oUf4LfnpJ8Ud6sw2h1XJTBY
	YuuMvE6xCiZ1WiHsPRF2AdCKzgG2ClLn8csqOAmkwdc+nhHgAAEh+P7N
X-Gm-Gg: AZFdTZd0hAGK74rWu0nOd5AEdmlU92G02nISHQ0mhfU0UX05pXozt+rJVMiVW6UqV2F
	59Ib7AxmCKh8Amsl3NA+eWsNeJgJxQVCr6JNm77h2LK6+Ep+tzmkAzEYoSeAXce8Clw5NQEnZMe
	l1RAYYyXnoz/ddrJZO0fWe+gUwseBKJDZxVi3JGYWPqW0l1N+71CNqc4AKrI5vYJ82Rje2DJbp/
	rr3nf5mSGD5SgdBSbWmWY2RX/Dq5D7kZ7NIc3AswPMgtETaJOZFOz/ZWMUGb/63uynQa8eUiKWL
	gjIa0a8vbreCx1JzCokBfh0q3KCmuI3AetIbIfbI6X69KDfdWQ15WByUUQgpBPfG5kl48wcmfbA
	ayAUesbESgB2Bn4PzgxYtsT7gbwXH/AKCLuNcTEqsd7yF33wEgYT9Y0pG3wx5LYdn7j9R4bxX4P
	Nb3cN6WcyDF6dN0Q++vLVopFvaQ8ZsBHKb2f8NxTyYtgZGeidiPX5dB25NBudUpBKkT4QAvOznu
	KDSPPhrDB4xE5j13eDsA21og1yQZpBzixovOk6PloSf6aEIVpEJbTusQMqUlVJhKsAPefJBeFRK
	LMjE7GS5O9rmWti+vRHP5FxQCF5kgqcluGknqg3Rypcun3BIeq/KjP9WvGTw1DsdOzipM0EX7aR
	OMoIjdvzZl8yZG1Lpxf5ZWRk4jxl2nR4Y7b5mSc2Blr4GfWA0O4u+JQ+C/41PYnvjYUKJw9+VfB
	rVAGKC/gP2bclYIPCcnWsg+VVqRQd6q/tWUO+ZKcI3+1hHuLchEW+oFAuF7j2FM+cbrXzAtENEF
	ZW4aA5ZXf6G7rIJ0MigyHWuPT/o4W/79FAyvlfctQXD6+/UZ6zrNzMbaDoCghnwYQ==
X-Received: by 2002:a05:600c:a4a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc318b3bd6mr1377025e9.3.1797008939174;
        Fri, 11 Dec 2026 09:08:59 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm61076475e9.0.2026.12.11.09.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:08:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yang Siyuan <hsyysy@163.com>
Subject:
 Re: [PATCH RESEND v2 2/2] drm/sun4i: backend: report coverage blending for
 alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:57 +0100
Message-ID: <6_kpeE71Q5WpEQ7eDUkLTQ@gmail.com>
In-Reply-To: <20261210132216.1032735-3-hsyysy@163.com>
References:
 <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-3-hsyysy@163.com>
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

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:16 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> The DE1 backend planes expose ARGB8888, ARGB4444 and ARGB1555, but the
> driver does not create a blend mode property for them, so the new
> validate_blend_mode_for_alpha_formats() also warns on A10, A20, A31 and
> A33:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:31:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The backend blends a layer onto the pipe below with the layer's own alpha
> channel and has no premultiply control, which is the DRM "coverage"
> equation.  Advertise DRM_MODE_BLEND_COVERAGE for these planes as well.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index d65587d..0e6e0d1 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -228,6 +228,13 @@ static struct sun4i_layer *sun4i_layer_init_one(stru=
ct drm_device *drm,
>  	drm_plane_create_zpos_property(&layer->plane, layer->id,
>  				       0, SUN4I_BACKEND_NUM_LAYERS - 1);
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	return layer;
>  }
> =20
>=20





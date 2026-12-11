Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008899;
	b=bHvT1+4mXpFQnzZyNUE2I+Ax8ZKo5OOmSCMIqBz0yGF0CsHFQtsDLBHR+pn38xxMoRxg
	 CFv9WN6hOTYS2n874cCp4NIj8J5AQ6WY3n3NsFpW3sEsSEGlt7F3wPtyaF5fRjbdTMkPi
	 o6LuUqCAeRfDmPfrJNg0pqW5uzPpTUr433lgoGw7rdyaBg+7gXTzYgW6mS5+HHa3t+0Gf
	 reqXLYZ0eH5bIJ5L/A7ml+M9s8mc9uaSruXdUCZBODojsMtLwbV2tTMv4BstOop+HvWal
	 ZXijdEwd+aa0MFefcRqW8STqwwD18oZQ6WCGa/BVd3KzaHfS/TfeDcGm7srLo+yifnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
	b=mTjT2rE87OZ0W63/+WcyejZHyQGML+yRK4+QOX0s0H6PhtK+0Q/EuulL5LXeNe9PAzMP
	 SSqJm7JYw/qXFS6hFRu4YfrgEvB7HkhkI29RQxiP+e8fCJbMZ18BipgCYrFBt4oRMOepY
	 TC3rHK+R3QQV7y2/OOTUZoO2sZee612+Y1qq/aDZciMOaiIGM+5RZEPaIrCTLJqOxrFZk
	 n3JStCtbLPMw4QCgpwwMx8reQRK+ZrrGXqaztVuqJw+mAFHmq4sAqr/VLhq+tdgyK0iyo
	 rxkbdJKViIzNYeAm9N4vXKDuXGHOi8VXpBeVxBDCHYTErO6mn43KbX6LXKuV2j5uXhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUbQzzru;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF37C606A31D
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 17:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF37C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUbQzzru
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso829115f8f.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008897; x=1797613697; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
        b=yUbQzzruISIcijHXHpTmjc2wD7a8SZwr9OMKjJnZbAu8YKpiW73r9LI9QMxD2e7hxL
         8DaiauzfXWrDTNBbRz82UFBvm4gFhADWuWOTAzOkOWjJ79QOXWmPmt+7wwF8NqtCslRf
         Wq6bz7sfKGtCknVIhkzwsDjLmod9wDXaPruMdgkrADVQbwMYxjPdLaGkaZygKuRsh4Pe
         6M5qOmPDihuLTv+bktDg38/k9bH/Tz1JoiIEKcI3mje2J0xmx33bWdpYga/3JzB3+u8d
         TGHlBYYo6pJH+cH2PnYYj2+PEedlW4XaZcKxWU08KZCQbVkjSl52WSB5mTySubywex/4
         K9DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008897; x=1797613697;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
        b=UxnZyhe+o1KyL0UuiGaDx4/CipyXtbvCDR3rTsVWgmCJeuu3oJfqgKp8qQnlXmaAyu
         Z6iIZc8OxwKXcnJV9v1zld/zFENN8qstLeTEvvJsrYXxRGHcogajGbQIRs6dJNb0Gevy
         4V3lBTyQB245aYIDN84SWxMf9sJk3GVr4t+ive1lqYWOv58g9nK3hbH5AnlNXf7gkvNZ
         GzNsTrd6Oqtq6ms51CfBmJdHtYgHNcAT0s8qvUa/bCDa1r2FIEBWvGgEC4Io7zRsNkPP
         vZkUga4cPlkfNxaYrqeYUIsI8PJvt4l+LvG8uJ/835atjkWt4/DyDO1YrYR7j4mpI86c
         H1iQ==
X-Forwarded-Encrypted: i=1; AL+hErEVkvmMBy0HLzfhUcLJmJH1vDKktheZadq2vJ/3sf1FHawRUSv0BcjxI8tTjBBtzCRffl6XXuQHMYZlgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uExX3PBqCy4nzAsJ5SuPXM/mWrRvdxNXNihepYgIGyix83H+db5
	sXfydcz7SacbQohJp84ZNXn9pZLVlb8tBh0+AYJZhp9s+HLxCT4tSVPb
X-Gm-Gg: AZFdTZeT+yH9Fng63YHzYFYvoIs3RLESAGRlDXbgWsydQB0gbel9RYhgHKHB99eCZE/
	BtGT0ctO4Pldalt40z6VbSI+PJVFTrkMT3kbANN3WcmaPy1jOHA6UiFvK+ONHSN25GnevvzAPWJ
	MQU7Jiu0TFC3fvwVQ9NsH3KfY1+Dr3ebU9Ih0pNFWUhoE8+2Zn6uN5SvWaZUx3IxleJASoQvriy
	HBfdiXQAZAsmIefoMQ9frDDDDDY6Bv5gW8Ev+9eYgG3w/jACW0Pd3UbQRYA/wGfXhPD9EgxOZ48
	Ev0Tg0amkxw3+Ndn/JCHTnhzPQQtOTrBm8fvO8YzCdWCU3iVspur7HmJZ3rNtJT9KSntSVid85+
	ASAeqpxBm/J1xdOtNUiTL4vqqMq62NosJqJvHGBuK9ca/+sMBc3Ix9DWeprOdtbRyiOrBgtRgjA
	jfdO5DuwNRjwdKeAAFW3+dcP8w5L4WTFPUmzr5jW6r1RYvj3J2wZnFJwjiJiysH8xcSa4Kz3Mr9
	6d9Fk8E/X0IniA6xeAxQww3L/bLMA4+o3Kx6FMiGXIyrPdy/JqKG5IGsEDx8YEjaryk03MM7TTK
	gg6ZA2yFEjT8mYiHLQzTVGqKQEYmD7ZBS/tkw6Wzpcjxi+8MRlqVT2ErN0et6jH5Ehk1ToJLnrQ
	V0k+F/VQes066nzwGm8EVEiB1WedDBue5afoO8p5nHEvcowysUv+gjXx0/BtxFRwBKsAaBlm16O
	U2OhLX5bgnQUN96iIrR6RjILy9ebGM9NPV6KBJKNl/mhKfZZpGOm7q4U1+B2el9PkwDLfwzvhNv
	qjfohoc9O9G2j+OlJW0V0mU5NuKRzH8nYdWhDx9hlFU08koEPKmOOqrO168eL4Wn0N2Xksv3kKz
	8A==
X-Received: by 2002:a05:6000:2483:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4e33f40c2b7mr5680096f8f.39.1797008897066;
        Fri, 11 Dec 2026 09:08:17 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm8021533f8f.36.2026.12.11.09.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:08:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Yang Siyuan <hsyysy@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RESEND v2 1/2] drm/sun4i: mixer: report coverage blending for
 alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:15 +0100
Message-ID: <9CfTnV8tQoyAUuo1t3o_cg@gmail.com>
In-Reply-To: <20261210132216.1032735-2-hsyysy@163.com>
References:
 <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-2-hsyysy@163.com>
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

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:15 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> Linux 7.3 added validate_blend_mode_for_alpha_formats(), which warns once
> per plane that exposes a pixel format with an alpha channel but has no
> blend mode property:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:35:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The mixer blends a layer using its own alpha channel: ALPHA_MODE is set
> to PIXEL when plane alpha is opaque and to COMBINED otherwise, while
> BLEND_PREMULTIPLY keeps its reset value.  That is straight alpha, i.e. the
> DRM "coverage" blending equation.
>=20
> Advertise exactly DRM_MODE_BLEND_COVERAGE on every mixer layer that can
> expose an alpha format (UI always, VI on DE3 and later).  This matches the
> existing register programming, keeps userspace behaviour unchanged and
> satisfies the validation.  Premultiplied blending would require driving
> BLEND_PREMULTIPLY and is left as a follow-up.
>=20
> The DE1 backend planes are handled by the next patch.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c | 7 +++++++
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c | 9 +++++++++
>  2 files changed, 16 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index 00756ab..57bc603 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -283,6 +283,13 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct d=
rm_device *drm,
>  		return ERR_PTR(ret);
>  	}
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 09f668c..ab95c55 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -436,6 +436,15 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct d=
rm_device *drm,
>  		}
>  	}
> =20
> +	if (layer->cfg->de_type >=3D SUN8I_MIXER_DE3) {
> +		ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +							   BIT(DRM_MODE_BLEND_COVERAGE));
> +		if (ret) {
> +			dev_err(drm->dev, "Couldn't add blend mode property\n");
> +			return ERR_PTR(ret);
> +		}
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
>=20





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063166;
	b=JKM6AgGkQRGfp1nZAwxIzI3phRz2ma5Z4AdQkCx4VoFPMq4SKGNM3RwjP/Po2GKDunrQ
	 L4MV85dP/zED9QQf1dLXbn/aulIPtnZkerWZfyiUy7faBJ7tIvvZXMj57ZfSYjus6frz1
	 yx2bzCMZydlJ0Otv0Tz3lwRRHxzrK5rwEBGbXga4G0BEzraJH9ne5jZszW4LFzeBI/5Hf
	 RhjhZ002FPCCp6W3OKnQ2xlP6dd5pP53jSaVODGAJpvkgRFcdDivac91QYkOrXPZ/jPMH
	 fSnPItMnaWKdytc0GeGi0CHwHEJxiMVUkBgkQE2AkAHoCPF5FyJLImVsFz19oJ2m3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
	b=MHzSiNXhUnbtlrsluETu7avFx/sgbQJJtdq4lGZN37A9EtHO1RlVasHsrgYt4P7+bAQt
	 1bHAeOv4LCTn+pvIV2JdD645yhlUe98AoaXifjaRcSxn2jtZ6+qXJp3bdwZJm0xcEZMoA
	 4jVd6GHFCtgy/0dgYnW6l2iGIVh7QcXOu0AGWwQ0aGyL2iZO6WGgdzX/OUCm/ZL2szm0k
	 YqC6HgU57Weo/4j4zZXJMriEz8P96U4vO3H97MvnwZ88dQPvRoUazBeW7FH+tyNnulEEG
	 NvxOlZ/IDiZ9kJSuK4pxm3fFsNgc43isZTZvZL4KnC7ZJGPLuxGNtPn33YWKdedGPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUSENLt8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27571606A31C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27571606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUSENLt8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9873389f8f.0
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063164; x=1796667964; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
        b=TUSENLt8OQSsPflSFgPpYAW5T2Vd+2G2HWx9FiYFstrSjFg/b++7fOYx77iDiABlvL
         yVxCwrAbcZuf2xzwSmFkZ2m1onx/zVhpFOIp7DXYqQi9eCpoYaIz+454a8KFxGyWzVOr
         /mihd53w5Wt2xdEsPaLgq/PYWVlHeHg2d0fvk6xLhc3gb9odj5lOE2zev1nYnuOvv44Y
         YpPX4Jjp7nfrnrLHvpYMRniwOMB4RDbEj37rSsWNi08xJc/DSRoNgp+nHY6Q7MnMpOWZ
         vFcAwMUnxGK0k5m+NDaBT27ChPLqz+ZBRPOdalyAH9WjjjZ3lS8EH6szrHo8kPzag4cs
         zgBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063164; x=1796667964;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
        b=HKIjXYOVrpQzpuzfCzge9mBWVBorr9pxKzV08uE5h901YOCLDqooTo+P3B+c0AW7uW
         LmJPgVh0qyKQQ0IMTaehFE62orMyI+H7oGZGn0SkrecedXDAJ0K1byvtgc4rsqBwR0EP
         /y2NykJGxH3RJnPigWqAT7DDZljN+hxwzf7zwLxRGplmhG6UPpMU9aoWAELSS99RfMzZ
         eYQhL24a8uYYFhu20/pbW38wp42EVXpM9Bq288dDLQSdNzwZtb73WkZ90X8+E2aDBHeN
         xZPhn9rLDQg2/g+BylMn5ORrAY84KuL69p2odNq3yHf4nBMysAuuaN9J084vpvUJknXI
         mbkA==
X-Forwarded-Encrypted: i=1; AL+hErGWXxT9+KppBp+y79eNEPkYcE6lPCEhbxDS9c4jti2ETNe2B8lfNxCnd4i+IiubDNLGq7Ad0n3nYf2INg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9WIRQWw28xX1juLFXmZA73r39ugIcZ94MzEjRNTUqDoxNpqW0J
	ujPK/0hECUAY2fpphVSmeEdw0rnD+eTiBpU/14EbxWbZ33UmODxcibfi
X-Gm-Gg: AZFdTZdPrqWWeWtFHA/4LMKbRMDuzmYpl0UI0BMRC+lgMjgLOcPdqpVyVIcGsaXUKS8
	i11QlpTo75iL0UjMb1l0ZScO0/orxedHW9v6Avv/Qiaheuq6/YHsjL2Zzyt33KseOvaV0/8q77E
	JUP0qmt3ZTTixAq8XatSkrQQJUuvJ3zYYDELHhdHRkckfbz8FYCl7t3oK2Y8SZ5PmI7pXnttXVb
	Aa1lqpJ0jLzp+mUfZlRyeLbBM6A3aPcXU7xyoNyK5SF4mrZfgRmCRlDT7RBPteKTsPYS2yyDNCy
	te862GQsElxY9Ko2Xvz73tprm5YA1QrBtrqX/FpSpFa8BW2IfxT6haw2a9CzjOlF9ItzV7K7p+z
	59YZreICtrA33ISbfdgjC/2CUkbERfo5Q9zdO6xhKrAfZ7B+N0C/7xFwkLDiGoAl29MN36Iwyhb
	p5FmSA7DwxBwSDfun5kngvjGxElhfvMxnTohas7x5B5tBoBk+qgDgIWra5GbVvuZnF5+CmsXI7i
	u8ifcKoQ5093cDhEwkzDnLIhdqQ+td+se4/dkjFYMkH+F4qUvBgGc5ZFO2YqdLCPpc3P2uNiHOn
	N4PAMAbMk9MwsHZSrpWDA0nI1z2boRu8YC3fB+53yCJ9wzlgTRST1prd2x7shA8cexRIyu2dr9C
	d+6yUAo1wLBjWxPJSaZhOkOf5VYg8TYON3LJuilPaWvBy1FJjVE0E4Hp4izwnAdU+Jg36L6Y94x
	A2KfzlSOGB1SEROt/LvHxiJNYLvddhGbn/a0HipnU+aVqyxdzvjWjF3+FIs9HuWLojsUuo/xQD7
	K5D/S9/gvzS+30rAAeartgzHtOTWDF+qUj8bzi2om0Imx44MTGJXA==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id 5b1f17b1804b1-4bb88938d38mr707215925e9.30.1796063164259;
        Mon, 30 Nov 2026 10:26:04 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm64685485f8f.30.2026.11.30.10.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:26:03 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after resume
 failure
Date: Mon, 30 Nov 2026 19:26:02 +0100
Message-ID: <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
In-Reply-To: <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
References:
 <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
 <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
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

Dne nedelja, 29. november 2026 ob 14:05:07 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_backend_layer_atomic_update() ignores a failed
> sun4i_frontend_init() and still programs the frontend through MMIO. Now
> that the runtime resume callback can report clock and reset failures,
> stop the update before touching the frontend.
>=20
> pm_runtime_get_sync() returns 1 when the device is already active, so
> only a negative result is an error. On failure it retains the usage
> reference, which the existing deferred-vblank path releases when the
> plane is disabled.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index cdfefbeee7b88..384e210d78503 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -84,11 +84,17 @@ static void sun4i_backend_layer_atomic_update(struct =
drm_plane *plane,
>  	struct sun4i_layer *layer =3D plane_to_sun4i_layer(plane);
>  	struct sun4i_backend *backend =3D layer->backend;
>  	struct sun4i_frontend *frontend =3D backend->frontend;
> +	int ret;
> =20
>  	sun4i_backend_cleanup_layer(backend, layer->id);
> =20
>  	if (layer_state->uses_frontend) {
> -		sun4i_frontend_init(frontend);
> +		ret =3D sun4i_frontend_init(frontend);
> +		if (ret < 0) {
> +			dev_err(frontend->dev, "failed to resume frontend: %d\n",
> +				ret);
> +			return;
> +		}

sun4i_backend_cleanup_layer() above has already cleared LAY_VDOEN, but
returning here skips sun4i_backend_layer_enable(), so if the layer was
enabled in the previous state it stays enabled and the backend starts
fetching directly from whatever the layer framebuffer address registers
still point at, which may be a buffer that's already been released.
Please disable the layer explicitly on this path:

	sun4i_backend_layer_enable(backend, layer->id, false);

Also, atomic_update runs on every commit, and once runtime resume has
failed, subsequent pm_runtime_get_sync() calls keep failing, so this
will print on every frame. Please use dev_err_ratelimited() or
dev_err_once().

Side note, not for this patch: frontend runtime PM refcounting is
unbalanced already (get on every update, put only once on disable), so
the frontend never suspends once used. That deserves a separate fix.

Best regards,
Jernej

>  		sun4i_frontend_update_coord(frontend, plane);
>  		sun4i_frontend_update_buffer(frontend, plane);
>  		sun4i_frontend_update_formats(frontend, plane,
>=20





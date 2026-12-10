Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930267;
	b=FAgG+aO/oHWR8u9w0g6IFunYNlXALVnEw79F2MnC+rpqw2gDfQ9Jn8VxrfLEqrKZq9Ak
	 OV2IbOOaj9bIxWWVbvyYPvxNO5XsLv+bPjPpeM7dmltL5LY7KjRPTt4j0Av14TQOs1q4b
	 wGk3yLkYL1ivw9eGeTBJAA5R0xCDGeZ7l5ZFJKA6upqsambKDvWXbEp/cvcyvw/PBWb9g
	 qtUmCDUi+Pn/9BmtwgvlE3bHkqJYDBaLMxBOs5psyC1Sgy9C/l8rDoprRzs/5+WDBB5Il
	 8F+p8EshAZQD3W3tM/J7+QB07/+jF4qAwPQ+5kAgXQDNfRLQgEiEmIPbMLEeegVmGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
	b=P5xOA5AzagKXJfwDWz4IkrMixkhOYp2bMWrbUeqPFrot3cEYmcRcX9ir+UzDalX5qpF7
	 IWjz7AYebj+syImsX2ZMHN4LOM5cTarCvk4ucK5ECn0v7uThpIdDYTKBpd0fFsMgrslrL
	 H2XyvE/yAEg0gN+s3hK3zQBgBR1W3ft35bJxCqb6ciMjZ1B6H3QpbicW+6OBChFUocA1G
	 7WfjjI4bLfCi0Yi6bkwNCR28gT5vHrXvrREGxs8M89/7tWaZw5l/dnoPgU2i2W1/u5fI2
	 l+oe5UKfs2JKIlQYzgWG3ZPZSPdN+QlrAdX7KCWiYf1WhqW4/nVlzsWGaEMP7AWvRfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyVApElR;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EC7606A31A
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 19:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyVApElR
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso1790575e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930265; x=1797535065; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
        b=uyVApElRbkyuX9zpcXvlpbB6TsLEdiFywkycWsKkpUGjYbQ3rIOLQ/EGvhqmoCb6RN
         SlymsMXnjEbbPa9ZrRz7KXgrfo7m1Rdx2lHknTkwRmZk+YwYzMnewD6GmR6tzwWiZLKE
         mI8HlHse2y4tE/6grP7lxVN9U+5rv8WZ6ddHDEnsxtkXeW3YPtH0Un0FZDIIfotD2sfu
         FT+QwL4cyY982+kAuhI8RqcZerqMUJU7WckBkBDBRRjOtnuAUhGumbkxvCbwKOlTP3+f
         yGSM2X4mpxyK5DOwS/hHcJOvNZuCEpT1ElG9nYKIjgrFY5gqhkYq9a7AbUeRwSDDpB62
         /pyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930265; x=1797535065;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH9fMR+LtT3fgRWkeXlSs57yPtqoIx14mSespjzmvLE=;
        b=ezUYb8nfXNzis6vcG1vFZdzZWvoD70G00pZJ6QVSmMkw5rK0olcKXzXO7lTKZqVbck
         qslUaxjafM9W9Cr0Lx7yNvfORR2eFHw1vLWhtJa10Musae2qkyrWwXXHa5xINJjPvNRV
         vjrCbG+VGyx+TdEioEtFfIPZW49Yrd9ZbMnWzWtvwhpx0JisTPuoaxj7v7CbZ2IIa/fC
         jBLzqDSRvGZjae3H7n3yzpmouUU4Pn44XyL1wIBtWrkXFv6p3fQRR2YmVTaKuaBvmt16
         viyqS5M7d+Oa520oNAcENlZF8t5sKR6KoUoKe1CwikCdbPJpm25XwyNuyZaJA0D2I8KR
         D3PQ==
X-Forwarded-Encrypted: i=1; AL+hErFEKCBIRmTZ6wE8xg3toyfdY6DwP54NtWRDdpv0Vhcx/ofeEA3NJDZNogHnQAUH7dYyPvb3ueqbflKRYw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/TqM8RITqczJXz6Pn8gcPy67vs5OO89ZQpuwVEnoDQS2bEV9KK
	2eFNKaG8cwAG3HW8BxE17wzn2SKESpCkO7kzUHVICb5rbZ0L8jBE9IQf
X-Gm-Gg: AZFdTZc+0Sn9j6/TYL5bXVbGcfc+WG5PAfKV83xNZqT6qepHP3c6MkjNjtUZwvijiiX
	pSlZHMQUxGDHDw7GCDLoPzZWQtOLnwLWIDlOqKvmcYpjys4/ScH9DZOGO/ALOPalD1xODMv2OBc
	8u86LU8g51itFraV9lXO9ZWCMZrf9odc29Y1m8dr2FHsSaURem6ZKJldR25Ioq3ROjX1JKuQNil
	wdUc2wdxIRK2/Me90tSu1E3Szv6QZnKMD8MwaGNIPni4i38kp5j5U1AEswoS5j8WOdsgC8MTved
	mIB4NPSudR08/RhdcNS2rg1ZDasd8fOfFWJBwyeyoaMVKlrhXpk+YmbI5TgLLEOdZFjaX6JBKEp
	veRq2f9R13oYoLl74/BwU1et+2fhwdhESQPclsrIuDDIL9vGkUuDDyrWvpy3PjeiKeQx8fFzZuB
	ndgrmw0hfuuWAShXiNwwvcQ2DaGDZLeMYojX0lYMsukVIkFgZWdDzJqKahcNF9vLPwdrFY8708v
	OdQM0zbg4Nv3TFXtvWxNsMVvYZCwyTMxMf/XCJYIf+TE7BNsaE8keBYmx5e4e6d86wshhRhsUHv
	ivydreuZnmywEeaSshNtexZSEur4EdpR8H/0O00nY7I2I+T/dptlxZptH5e6b4W2iCRluwx5S2r
	HXaARjfErPm+bjmEHtzeDRVyyMp2Y4QBc4Hel1Fn+xc/2Ql1z646/X14pF3A371BY+8ALF9TEYY
	iN+iHqIZotqD2JqfvktrZg8kiFhw/jm3uUM0+0S2EiFQSTq9qkwXm27M0st6W89dyrG4s0NAjRx
	yVucIdwX60G7fE3tzyyG804o/a4s/6J6gUpyJTHHJTbo8lUwLETr0hFFIJGpK+NUqA+gIakeevT
	2HxUVMIXXQw=
X-Received: by 2002:a05:600c:310d:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bc27a2f2dfmr5930815e9.21.1796930265163;
        Thu, 10 Dec 2026 11:17:45 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9596sm329300f8f.7.2026.12.10.11.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:17:44 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH] drm/sun4i: mixer: Disable layers of detached planes
Date: Thu, 10 Dec 2026 20:17:43 +0100
Message-ID: <nkq2Y-6HRFC-noSo_aQAgA@gmail.com>
In-Reply-To:
 <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
References:
 <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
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

Hi Daniel,

Dne =C4=8Detrtek, 3. december 2026 ob 15:38:42 Srednjeevropski standardni =
=C4=8Das je Daniel Golle napisal(a):
> Since commit fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to
> atomic_update"), only the atomic_update() of a plane disables its layer.
>=20
> The driver commits with drm_atomic_helper_commit_tail_rpm(), which skips
> the planes of an inactive CRTC, so a plane detached while its CRTC is
> off keeps its layer enabled. When the CRTC is enabled again, that layer
> scans out the last framebuffer of the plane, which userspace has freed
> by then; on H616 this shows as a flood of IOMMU page faults and a
> corrupted picture. Disable the layer of every plane which
> sun8i_mixer_commit() finds disabled.
>=20
> Fixes: fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to atomic_upd=
ate")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

thanks for looking into this. The regression from fc9b4e3b78d9 is real,
but I don't think this fixes it fully.

Sashiko's first point is correct and matches what I measured on H616:
sun8i_mixer_commit() runs from atomic_flush(), which with
drm_atomic_helper_commit_tail_rpm() comes after the TCON and the whole
encoder/bridge chain were enabled. The mixer scans out the stale layers
until then (and on DE2/DE3 until the next double-buffer latch). I see
page faults for several frames after each CRTC enable with the disable
done at commit time.

There is a second source: the mixer keeps fetching the interrupted
frame for a few ms after the TCON is disabled, which faults once the
framebuffer is unmapped. I see that on H6 and H616 and only a mixer
reset after the TCON is off gets rid of it.

I have drafted something that works, but it depends on many other
reworks here:
https://github.com/jernejsk/LibreELEC.tv/blob/7d00407ccca0/projects/Allwinn=
er/patches/linux/0249-drm-sun4i-mixer-Don-t-scan-out-stale-layers.patch

If you want, you can take that idea and rework it for current tree.

Best regards,
Jernej

> ---
> Disclosure: Issue found by LLM after being observed on real hardware;
> LLM has also proposed the fix.
>=20
>  drivers/gpu/drm/sun4i/sun8i_mixer.c    | 13 ++++++++++++-
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c |  2 +-
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.h |  1 +
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c |  2 +-
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.h |  1 +
>  5 files changed, 16 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_mixer.c b/drivers/gpu/drm/sun4i/=
sun8i_mixer.c
> index dbde80b320808..9e8b43a0c622e 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_mixer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_mixer.c
> @@ -251,6 +251,14 @@ int sun8i_mixer_drm_format_to_hw(u32 format, u32 *hw=
_format)
>  	return -EINVAL;
>  }
> =20
> +static void sun8i_layer_disable(struct sun8i_layer *layer)
> +{
> +	if (layer->type =3D=3D SUN8I_LAYER_TYPE_VI)
> +		sun8i_vi_layer_disable(layer);
> +	else
> +		sun8i_ui_layer_disable(layer);
> +}
> +
>  static void sun8i_mixer_commit(struct sunxi_engine *engine,
>  			       struct drm_crtc *crtc,
>  			       struct drm_atomic_commit *state)
> @@ -287,8 +295,11 @@ static void sun8i_mixer_commit(struct sunxi_engine *=
engine,
>  				 plane->base.id, layer->index, layer->overlay,
>  				 enable, zpos, x, y, w, h);
> =20
> -		if (!enable)
> +		/* a plane detached while the CRTC was off missed atomic_update() */
> +		if (!enable) {
> +			sun8i_layer_disable(layer);
>  			continue;
> +		}
> =20
>  		/* Route layer to pipe based on zpos */
>  		route |=3D layer->index << SUN8I_MIXER_BLEND_ROUTE_PIPE_SHIFT(zpos);
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index cf66f676824e6..97c2cb0ae548e 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -26,7 +26,7 @@
>  #include "sun8i_ui_scaler.h"
>  #include "sun8i_vi_scaler.h"
> =20
> -static void sun8i_ui_layer_disable(struct sun8i_layer *layer)
> +void sun8i_ui_layer_disable(struct sun8i_layer *layer)
>  {
>  	u32 ch_base =3D sun8i_channel_base(layer);
> =20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.h
> index 1581ffc6d4e5c..3ff972ef5225b 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
> @@ -55,4 +55,5 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct drm_=
device *drm,
>  					    int index, int phy_index,
>  					    int plane_cnt,
>  					    const struct sun8i_layer_cfg *cfg);
> +void sun8i_ui_layer_disable(struct sun8i_layer *layer);
>  #endif /* _SUN8I_UI_LAYER_H_ */
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 6b19fafd50ad3..28c5b1c2b80af 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -20,7 +20,7 @@
>  #include "sun8i_vi_layer.h"
>  #include "sun8i_vi_scaler.h"
> =20
> -static void sun8i_vi_layer_disable(struct sun8i_layer *layer)
> +void sun8i_vi_layer_disable(struct sun8i_layer *layer)
>  {
>  	u32 ch_base =3D sun8i_channel_base(layer);
> =20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.h
> index 29cc5573691f9..53bb0c58cc879 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
> @@ -60,4 +60,5 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct drm_=
device *drm,
>  					    int index, int phy_index,
>  					    int plane_cnt,
>  					    const struct sun8i_layer_cfg *cfg);
> +void sun8i_vi_layer_disable(struct sun8i_layer *layer);
>  #endif /* _SUN8I_VI_LAYER_H_ */
>=20
> base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
>=20





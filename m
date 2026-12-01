Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101779;
	b=gsElZx46ELZpzADXf+pbPAH4BB/ELtkHfSS0jpbBCmxTSwUUe31IPecEJ3XRihh6czW+
	 sTHjBCE02bq7RHQMbvgACfsqHVqZs1sPPdU8hiLjjMOWkRqvuTZl1+zMUxaJukLt1SxUd
	 REtrCuQHr6dqEKnY/0YbM34xDSktO9CuRVCdot0v5wpL/NSwebFdR2GaYt5pUq5EIbB8b
	 iUM62xCZ++ZWzK5LjK2k/6QjiGNGq4/+NQuFyrH1e+T5Q8apHCu/HwFXr2M8oYl2AhteE
	 zHPuYAGCGM/KCWiVboXC84x6lhKCQgWMeN/rOdKZ+WTaEHIAgFkvbvQw2lxn3Mn1DUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
	b=umoi2P+vaoAZ28xlXFxyD4uj2trBoy4U822bRKlX9BXMIHO+YIGr3RsREJdEYeTeHbQI
	 com8TtlDP0iSmHLv78J7Svo8N9ikU8V2zKNSuHqGULFi6RI/luq+djCryuBa24LOAhUpJ
	 Rb6gR1BhSM6fAnf27RmodP6roZ2jSD6PPhQvN1GEaRFEOAhtvEaPGkMKQZ75s7wDh1byI
	 jc03C5siMZZReY14C/aXN+foeIdfb7Q8dd1NciuUNvepW6m4GK/2LacKh4VWMBxYtpSqS
	 mNwEt4OCVSzGsGwdLEBtCr8gqBeq7TayXTe3xYM/y+HBwOlzOkZvk7x+BOIxLe1Vqew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ5nDG8b;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941B9606A325
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 05:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941B9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ5nDG8b
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so97676665e9.0
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 21:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796101777; x=1796706577; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
        b=SJ5nDG8bph5brMrXBzGvGmakM7yknskkvgkky5/QwVtRSMTc8PZsI5AZ2CjDTvZ1lW
         nIcbkDchReuXBKW88kNrnU4+x4SMVyxIp5LMOx4agaGTfivKPhqe4dg2d8qbLx1vdB8t
         XBCvsDecDyp90hPq6vl9sJbfHYE52WBOplo87cLyMYDaOfCmVE9TBqMFXhKzoRY5Lim7
         DnvsZXzpYKdKVRdmgWRFFAT1EWXS2yfXL9Ym74elyvgbrRSOKZVMAM5ZiVZYRw0O0ah/
         4limpe9zOr02vtXHxl1r0+O5mzIAUj4DgM9iTV/Actn6gFQsRB5uyd7uUGhp67nKvXuR
         h1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101777; x=1796706577;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viEgZcXaRsC7SDKlfzxPQjCqHj30r4od4ysMtLEa6yA=;
        b=1Y7KwTv3jrzsq2M8xuAYht8bVxTlaiMtKTm2z/IKQn4vPbOUM+a8cPzsrtBf66VWKC
         vtgRKqYd0SoZs2LpGIeZXdKknkHdjKhrjTmigNqdOMzalDOTnkocJvQ/fGQ4RxMTI40G
         xsn2hjzSveoiKBXf4LZfrGA68kMs9Dd89lbQGVUR9v6zR/mgcVow2MIBv07CyUCNBRQT
         v2Kv4/+pmxa3LHBXiWsnJVQXCiyf0kIMsxw9gBK0cc7U0vgV0HxzcoYr1X2liFQuA4/e
         io4SUo8i2cdV91ROmS/Z1fXyuRQdW8W40KvSCTw3WRqyCJKglWolYvz34ZNb6LHEs03Q
         kUUg==
X-Forwarded-Encrypted: i=1; AL+hErF6RoSjgvBdzOgv8qkzv/76keleWAExGl8B7IFI4XL0rfJtgDjK/nCRoao1w1tWSnP8Uf0ibTlAmBdCqw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+D0p2+w5eNxUltpGOzz3AZWWBMK00VWaubPJIw/+Xb4llIpOgq
	MIYKrkS7xN176cpcDic5G+Hk7ffA1jnz0B5uKD6NJcaVGHx2wukhaG3M
X-Gm-Gg: AZFdTZeokS5JMC5pXty1mQ2QqdjrpkTt6DLy8jkPNDQ2ep3/q5q8nvZ09AC76g2iI4O
	CzaAZ5jOjIXWO6rRgQiFWxidSyxuuPTPYkT3bDKIodgAKcM/gIqeXyT0191dHZA12uQplvgeYX6
	VVMLRwfqtToGUhpP7YKm9+Dg+ZUZrKiFJMIA4MPyWE5THZvBjhXKIbVv5up5/8PwHgPUJMjhAiU
	POVYT0P0R+9WvhdlXRg3FE7H+FbV0qyMWrzSp7Q3PAsDDYK3oKZQFvVEFWKRt1/OWt6osbNQuTi
	AiBh+mr51y7fy/upIOYGpxGWHcJXe79g8mLOk/JvxzEZUoHtthr9nCyIK8exbTF2DM8qaFT+mcy
	ppTcDXRgPI1ZXTtmvp1yNGH0+C/nngk0mEvSVar7z5zvkvcEuU09ZKbt2mfs8kqoVyBXZGrtBAT
	s5QCTW0PPHTvSlOm5lB09SU75WvWngNI3RmfSBuPCaBrqJ78jNjWuzZyCZ5NQJwK2AeSsyxSuYO
	3t6ZA3EkBFJdjuCODINcnVQxLj0mgxOJ3Vcf6/JuDL2GzAzsOV5iWHZtj0Fa5xOhzLZioeiie+y
	853k+enGJfW/2R3xEoETFnPxuM83WO6WrASZfPalo8CFfMTaq4Lcb6oe/Wuf2mhE1GKEx2WC3fS
	+SLFMDpAyZKiE9LrWS0MShuLvjYnRvOpTemTpWH9zbkBOJRc/JeLbfU9REXc0iSKrFU3tsKcmji
	O3K4qdUtnccZkno+PcRNpMKu2tpg1RXdm2UJzdzqz/PI0CsReiPsradV61hdnYmb3loAWwZJ9NT
	u+w2E5G3h30y00TyYyV7PzpMim4kqpmz2Qslpr08SdaaWS7ZQuLJ2uFOgmzn4xX
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr654243365e9.23.1796101776843;
        Mon, 30 Nov 2026 21:09:36 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1547481935e9.14.2026.11.30.21.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:09:36 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: Don't include <linux/mod_devicetable.h>
Date: Tue, 01 Dec 2026 06:09:35 +0100
Message-ID: <WMLtCK3qTbqqTj2rfLl4QQ@gmail.com>
In-Reply-To:
 <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
References:
 <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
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

Dne ponedeljek, 30. november 2026 ob 22:24:29 Srednjeevropski standardni =
=C4=8Das je Uwe Kleine-K=C3=B6nig napisal(a):
> <linux/mod_devicetable.h> provides many *_device_id structs, the sun4i
> drm driver only uses struct of_device_id. (See
>=20
> 	git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" drivers/gpu/drm/sun4i/
>=20
> .)
>=20
> So only include <linux/device-id/of.h> which is enough to provide
> struct of_device_id and doesn't introduce all the other structs and thus
> reduces the build dependencies.
>=20
> With the goal to remove <linux/mod_devicetable.h> this brings us one
> step further.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.h | 2 +-
>  drivers/gpu/drm/sun4i/sun4i_tcon.h     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.h b/drivers/gpu/drm/sun=
4i/sun4i_frontend.h
> index 61c24088772c..760590f67862 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.h
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.h
> @@ -8,7 +8,7 @@
>  #define _SUN4I_FRONTEND_H_
> =20
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
> =20
>  #define SUN4I_FRONTEND_EN_REG			0x000
>  #define SUN4I_FRONTEND_EN_EN				BIT(0)
> diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.h b/drivers/gpu/drm/sun4i/s=
un4i_tcon.h
> index fa23aa23fe4a..ee2c9927a941 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_tcon.h
> +++ b/drivers/gpu/drm/sun4i/sun4i_tcon.h
> @@ -14,7 +14,7 @@
> =20
>  #include <linux/kernel.h>
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
>  #include <linux/reset.h>
> =20
>  #define SUN4I_TCON_GCTL_REG			0x0
>=20
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
>=20





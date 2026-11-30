Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062574;
	b=mbeHPEXqvqbO6Qg9JX6LFcfY3i7pfpylGxbaGXaTf5sN4LOBfnGXyFvP0oQrZooQRjv4
	 B3KpYyESB4qO2SHsR6xn8eI0C4gPElZnLZHNTIjcc+paaiyf0QpYO0DDmVETDf9h/1TH1
	 Ueg2S8GhSvLwrWPTKbYWy8jaeg0x97kRKK7a3hVGYMPJvPyatRxYlnTaRLFiOwZ28XfdH
	 gaZEs3TR8c5ctjX3yrO4Pxj56oPJhGAGUpN1s2fnNiT5ujNHO/GSOuJUImoaOwh7rFkhK
	 gwowCAeC9e7MI7mnA+r+s9x+CTXydhnIypX6YJ/Qn6yEoaWXj1aEZKGRZyBI1KljyxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
	b=XLzRxWJKWqwju57CdR1LjhC6hhSPCGpRc/Jqov/dHdV7Lnr3LMUITAzEHlgwI8pXOHtG
	 mhej3edujrRJOpedZRSh95PgiD90e8z0z81Lv4q35tQRPw6t6Z7goHHfFOLNHgiEj4v9V
	 +BkCG9VpiW0KSI17zQmg/6c7/bJ5RLr942VRjp9RQ0EH2GyonvahO2kw0ZdLhpSbom9L6
	 Iy0U3DsJiZ/k3PphMsqERnPowCOw7DqJV/fPcul8lP1/VkxevdvW+QxGYOrmWSoxKszhp
	 U31Nywn6vp/bU0SjiQtBBnQ1WikdZytqeaziFA4Zp56G85OwtSg1qSWoxOe+F3Koq6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U30E5wXa;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB8B606A320
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 18:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB8B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U30E5wXa
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so234924f8f.1
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 10:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062573; x=1796667373; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
        b=U30E5wXac7SxzZlVUa11Ei3O1Zt9eQGLyPqBHTRu47Gj3XwfGW7zEQFwVdoHnw4JuX
         2X01s1sUpJvof6m7UoNxmIZd6yJwcp2m88dfAE0A2Y6ZT4cSbZFKG32inDQfOfESOhHy
         R3qXs2w7tDnMhw2fz//+IyBCce+2/uFsTD0Y/LRNkny15L6oHlr1Epw7MG8W7u2VrAQK
         5jKVbQKHn754C40BRGPWWDiNVImldZJZdNRcRxmRyU0dWZZi6tjgQDXYbedHjxjr4OOo
         tMfS0naXtfIwMsRXHwnxsjQxtvo/RQakbf/BdWapUSOuePYa/icKHwpg+U0UBQNH6GFL
         R83g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062573; x=1796667373;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
        b=DDg9xQ9uexu40EOrTCz6rmYgTSpT2FvQ/cfBrle4KKAO2JKoPjfyBykBg7iuR4W6q9
         ps+Lb5ULwjyYgNI1SyEYwMqlztnstze+vdekRFqUjaYB3R8+2i8kR8IJC2sR6252bbgX
         eLP8EcVVqI4EfDIuHX7U7ZZNkxC3GVzNw8DLlKm4IcyRWZca4X1LKf4FcUXe5lAFzTZM
         a6nWXxqNyO/EndEA67LGnuhgQxwsmZPs7Y1dHUcHHxovE+UitcabUznZUcXre9wiZyEu
         BcXbiKYtdRhSBiVeashYt0oVcTlrkrCm104N8+bRiecXCF0DbcRarD3E45nBnH/MvcH5
         PAKQ==
X-Forwarded-Encrypted: i=1; AL+hErHuKVVdqgyk24zrxk6Nern+z7OenaRyPb96YD/U57xkbdus4j7zlw5eNXb+eFgTaJGUjt6bU3LTe3LVCQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8T7riRJda5YhLGzJAZoPQ0ubWS0D8X3Q2Mjei+3hG0TzYm4zci
	VgBDr6BzT/3sqqSiJtml/Xinutfu+Iz52YYWjrz+ULyUokUtiP8xoAVA
X-Gm-Gg: AZFdTZejoqnnO+z0adB0IxI3II4gVeadFOIwQamSWYVGHrmIzrNsckqNdt0WFaDRLl0
	SU3AIkajxHP+wZo0OKaiMroT7PoxSDjrOh7gOA4Fa7NJ99qeUfRkUGV0X2O63K23aSsNqme6c9Y
	wK5TT4KoMy9OAQ7OzCN72UNEvpAegA+erj6rXAitoaeKPw2Gkhjg4+Ch3WLjg6Z8xwPL6E0+MCT
	5G5UdEaB/3SJm8HtJ8KpcXu2jNbj02KS1ELhx8iG94C0ixzNdCUENd2DokgnUDK4sZmXTqACudc
	FHbSrj980i+zEp6EpOGy6fNQWpVZWupJ5wMGXzzTHdMln2jE65sArlKTeXAQDasOzti1yjkR2hB
	4PWaLksDd0vYKAjEzeX6JIeeKAGLRorKgnGWdOCPZdYP0NK7y1wfzmvGXemJ2q97cimorM1Aj8O
	QFgYLsZdqBJwaT+PTkmUKU2H/mG82aovapmj3Y6P27MEvanvp6rfBEkY6fWPgV8SLwQhMJaXxPW
	7OozJHo8Je4LOQO7UCrHNg8jisksm8ps07snn1asDTuM5m57jFXjl3AIivcdr0QJdj4hdu4qm7s
	B3O1WNVsxBX7OHpXKEUiJussmwjsy1B9Q4cJztb9m5svXTJp9SKOxK448ZzzVpjb5MMBTerR8HH
	p18RI992FmL95IW/p4JowojkFDGDi3fO0msNOn3EIg0x7qu0HgA+6CiAKkrRlOtRuReKPKKy8C/
	W7NqOs0UTKOiVPIRjUxQkekd087LDuaWwyyy0lrs8tlMEwAho/xsewBtGdhV+4SIWM1fz+/CNp0
	QueoL/e2nRudbghAPATVWRElA5uzeUg3avQ4gsFIc794skPATO3UJEWXn2VY6w=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr692324365e9.33.1796062572598;
        Mon, 30 Nov 2026 10:16:12 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1488645825e9.14.2026.11.30.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:16:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/sun4i: frontend: handle runtime resume failures
Date: Mon, 30 Nov 2026 19:16:10 +0100
Message-ID: <o7QP7Z6sRwW0iBK9CTni_g@gmail.com>
In-Reply-To: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
References: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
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

Dne nedelja, 29. november 2026 ob 13:58:00 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_frontend_runtime_resume() ignores failures from all three clock
> enables. It can then touch the frontend registers and report a successful
> resume without establishing the clocks required by the hardware. A reset
> failure also returns without releasing clocks enabled during that resume.
>=20
> Check each clock enable in order, unwind only the clocks already enabled,
> and use the same unwind path for reset failure.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Unrelated to the patch content: this series isn't threaded on lore.
Your 2/2 has In-Reply-To pointing to the X-OQ-MSGID of this patch, so
it looks like QQ mail rewrites Message-ID on the way out and breaks the
chain git send-email generates. For v2, consider sending through the
b4 web submission endpoint (b4 send) or another SMTP provider, and
please include a cover letter.

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.c b/drivers/gpu/drm/sun=
4i/sun4i_frontend.c
> index 7dc0a09bb3c54..13cad3a498b36 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.c
> @@ -647,14 +647,22 @@ static int sun4i_frontend_runtime_resume(struct dev=
ice *dev)
> =20
>  	clk_set_rate(frontend->mod_clk, 300000000);
> =20
> -	clk_prepare_enable(frontend->bus_clk);
> -	clk_prepare_enable(frontend->mod_clk);
> -	clk_prepare_enable(frontend->ram_clk);
> +	ret =3D clk_prepare_enable(frontend->bus_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(frontend->mod_clk);
> +	if (ret)
> +		goto err_bus;
> +
> +	ret =3D clk_prepare_enable(frontend->ram_clk);
> +	if (ret)
> +		goto err_mod;
> =20
>  	ret =3D reset_control_reset(frontend->reset);
>  	if (ret) {
>  		dev_err(dev, "Couldn't reset our device\n");
> -		return ret;
> +		goto err_ram;
>  	}
> =20
>  	regmap_update_bits(frontend->regs, SUN4I_FRONTEND_EN_REG,
> @@ -664,6 +672,14 @@ static int sun4i_frontend_runtime_resume(struct devi=
ce *dev)
>  	sun4i_frontend_scaler_init(frontend);
> =20
>  	return 0;
> +
> +err_ram:
> +	clk_disable_unprepare(frontend->ram_clk);
> +err_mod:
> +	clk_disable_unprepare(frontend->mod_clk);
> +err_bus:
> +	clk_disable_unprepare(frontend->bus_clk);
> +	return ret;
>  }
> =20
>  static int sun4i_frontend_runtime_suspend(struct device *dev)
>=20





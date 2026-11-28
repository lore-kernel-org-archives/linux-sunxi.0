Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890659;
	b=S43L9CX0pyx1FNHNqRckrOqdSH3IfMGClOi+fl2fSk6n6s3m7blETCWvsOmMCxqKeO0B
	 3ULeUD6nPDoUagcO2FyAvsMP5TEzSvspnQW7aZL99f4G+52YDAWfk73N4F77CmwhXbirf
	 x7Oe5GRdDfBClPM1/GB9pYMkVn9OBvTRkwhExS95quE4Y5X7iBMOuZmh3wzszlT8zUw+f
	 K2evizYg4aIUEzBzn6hbmKPqYfjrXuYl57sTf/haNnYR7M7LiD8om1equt6d9ol0PjVOY
	 lhJCHtT7UnEFGnem0zsI/sYJkIuJ3lemyCpbWzvVl+ojkNWCOA8j06dhG7O4R4dWr5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
	b=XwEIP3SILAeDY69amFXt1tIFsfwY/9wcmu3rIVIt/9wQcM9oakt8eOYvEuHEIxfJAaBr
	 +Q7hV9uQ+oKsruhiBSAbn0B2vkQbS1tPE1vBHjtUg0OAv90BfOP5+4jl9XZhkUsb0dqqB
	 LB2h4tCxfLQELbkcCEinlm2E2D4hRS+jOGNAk2dOEkjFbRH7Z55X4pSCy6QsV29wDzHzN
	 FAYQPuiTkznQBEfaCg3EUaUid1de2wWnFAX+k/OFHkaF5oBT3sDzteveTJbcfZyvxZ9vQ
	 S+VVNZTuvXxxyIpqpvjOTkeWhhdP6FTV0G8k/DiN3lm2qmoPgmCiijTYD3ZPbdvhXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbgoRJrc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8927C606A324
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8927C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbgoRJrc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so93261395e9.3
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 10:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890658; x=1796495458; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=zbgoRJrcDAfKyvb+sKa2DasxqHOrIxv80DKgyACPqym8hmEGJ5dlIAvkRZKj+G5+Fs
         JXNas3iiyxWs05B7uSDWfCC6vcisJcZocUxSxRRpKsTdxFK3NCAkdl/UnxYrN9o+/822
         9HG6dhppvfN4W77IYlRYOX3eDXvfo/ElVmu9VUsaiFWkxWQt/ticPHq2fIgiD7NPBWbW
         12BE4qRydnxdA3NThKIKYtukHiLtlVhAgy3PqQUGze/9CIEVkHPqUvNzOc9bYTE/aGVG
         kS5vPqPjT2xa+ETW/p/tOn22bv3zd0myUUdOrkJWgceGla00m7k3fZsm3QQW7/wJ9dNX
         rO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890658; x=1796495458;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=SnlmC243pln0I+d8ZDNWXxv2nNRrbYG0dcq6zEBvP0dOQ4EwWfaw7bTVH80FvaoNA3
         gPOdjvpAVcQf1jE/msJcGo7/oMPEps0Y3jEKJ5RReWFcYSpyMF05neDN8cwFgiQLIETn
         CAXUzpawZHOMrVjUoDp4uS6GDxAwjay6my9/kJzTMd12D9Afkh/s1DtB8/hVTn29QZhE
         RgIthbsA3jKkrqGsG+UMXBe1IwOK0boO1zeYbYXw41ataIo5W5OVcggXhQG4RvZWr8L7
         tY4L0iEbVCCKmNwzIbgZOzEdjR6BhH7jNFAFTQo9CUkwnodDTcVvIlf/EDKHFMurnh/S
         pshg==
X-Forwarded-Encrypted: i=1; AL+hErEsU8nnoC+QEbLgUHzesyvE8EXbeV+rQcLyp6ePF6SApj3CYPyk3LkSmmYXVeltL4idQ+UZMNo1bTJ7fw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8kq/FB95yPH5JglNloCfJofYBUfd13YPZjZUV2DGd5VL2rW6Yn
	nG/3R86ZqDOWUWZbBRb9NHASPWOzuPTyqW48AN+1mtow/NAgf0IXxjan
X-Gm-Gg: AZFdTZfqI4ARix0J8wKUAfBH1Typ2Z7xeeXmQzcHxiQOLr8XHCFSS3FRK+Wy/l7puB6
	utELEdujxmWgjHdAb5rWNK/UOOo/ht8hkt41TJ3mleGgT2h759gcaI2zf1L8+Bh8kRsj+ldgyLo
	slm+VSKjkMwaH3yi3NmgJly5p1hlkQJ0QEsshQ2B7YJtPRNTgGzXiF5Xhz+FxmwoYliwRMIM9Lf
	p4MNUWhPkRNI6DDbLgult/6Mi0mE45m5O8Y9XBage7Oj3vjeuOSmfL8pcXaeBtdi07Pq2G2Bdzb
	SjWovkjXT+C3Aj0ERExmp/PG3cHZVu8+JCe3q1J1QjYwDH3dGHJHIKuq0tDp7o4fqfZcusUqARD
	k/QzgTfqDcarGXS+0PTuzE8AQ/SafrSn+3y0hhBesMCnRiT6AZc4Dp5/AnQyI2hOKVu2ThExNP5
	dvVFQcdZvPvtIshVCCxeDTnPcWZy6D52Nf9/OfHPqnb7g1tu/04ZgfI7BV8Qij4LMDhBg+Mrz4Z
	qWKxY8tTgDP0pgx5dPhWmjUtGI6QlK5ipbjyP+n9a6MfDQbt78PAEIM3OXAWp4X5dkmSrq6e3Ci
	YYNlizNrrkZWBKdqVaso/tfavOqfwKncHUbVoCMAQwfSv/5BTvRisHxivPsScy8PbS2m/h6WXPS
	/vEvKBr5C4i9Qc4syJArlPh/3ce1QT0K+Ur7Pk6d6/gw//77SQLYsRDP/T5xhMkjxEcFn4PkvwT
	yS2UVJEbMTVM5iGMOANwbegu5+AKhGUWgkxWrv47EE963Bky/9XL6OHabAuF2KO+8NhgRb8yos2
	vyzI/um1U3xiG2esBeqL79jgw==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr690441835e9.12.1795890657825;
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm772328825e9.1.2026.11.28.10.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v2 1/2] media: cedrus: fail buffer allocations that do not fit
 with -ENOMEM
Date: Sat, 28 Nov 2026 19:30:56 +0100
Message-ID: <RfFbI8ONQVOfjM3r1bq-gw@gmail.com>
In-Reply-To: <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
References:
 <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
 <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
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

Dne sobota, 28. november 2026 ob 18:35:52 Srednjeevropski standardni =C4=8D=
as je Arun Iyengar via B4 Relay napisal(a):
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> Behind an IOMMU, vb2-dma-contig builds buffers from GFP_KERNEL pages,
> so a buffer pool that does not fit in memory invokes the OOM killer.
> CMA allocations fail directly and are not affected.
>=20
> Set __GFP_RETRY_MAYFAIL on both queues: the request then returns fewer
> buffers or -ENOMEM.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/staging/media/sunxi/cedrus/cedrus_video.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/=
staging/media/sunxi/cedrus/cedrus_video.c
> index ad4ec3490775..9b2d24e77fdb 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> @@ -602,6 +602,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	src_vq->dev =3D ctx->dev->dev;
>  	src_vq->supports_requests =3D true;
>  	src_vq->requires_requests =3D true;
> +	src_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	ret =3D vb2_queue_init(src_vq);
>  	if (ret)
> @@ -616,6 +617,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	dst_vq->timestamp_flags =3D V4L2_BUF_FLAG_TIMESTAMP_COPY;
>  	dst_vq->lock =3D &ctx->dev->dev_mutex;
>  	dst_vq->dev =3D ctx->dev->dev;
> +	dst_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	return vb2_queue_init(dst_vq);
>  }
>=20
>=20





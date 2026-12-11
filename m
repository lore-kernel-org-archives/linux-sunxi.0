Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006516;
	b=Os6XqEK9+JvC4gdl/0oETX8E7CDIlPM0clYgBwei4nLtwAVEJhuU4OTuOtmSpBWKWKp9
	 iJ+9mpzFpxtjGdUagbPYPkG1cTSEqoDmXbsL181t8ux5jimVq+PcNsYQGds1s+DZxxEKL
	 OdA/2288qxtcYIuW4/AU2kTLWok44wHuSCZShP8AkBjn43fSiTUbKiJoL7vw/tofd1E+I
	 aPn/6SBCjo9WUILfJKUQ386e/StR4H/3g1h5dP1zbEXFnxDYA2wSybq4BueQaSeo5cJzq
	 e3bDRsLUbZLs9Kwm7B1zNUNR2xnfWIw0ndQoNQss8cy4i7QElS9cOKQwxpyZvjOHdcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
	b=BNH49YuC+XRII8n9xV5UzvDvFIc4rFkuDKOhs7jO3vPXoIRuAo8XNcCCOhS1HYimwyP8
	 cFMfjxjbjhlpsKV+Z17SGtv9WplCBrrtLJPo6Ik7jpC3p1Myzn875nKZ+hnDey401eGcQ
	 7PRIkgPaYm86rbLYYlI73oxlYJ03WK5ly4vNHXWHy7lktRgIFsZgdaIUxRPa3r1VDguI8
	 TOP+vXBM5g3jgcvuBSJCaIC9L8SaLSXUy1JfbS2BjmdS8nzWO2DCTBedqMxqROOuPeq37
	 Qazm8GsqtQFYIkEsj6Zy4GeEaad77ZCBzry3Rg+yH7sUz6YP8+KDjC4jSD0DggGO20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIzE+GGc;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB24606A682
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB24606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIzE+GGc
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8193775e9.2
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006514; x=1797611314; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
        b=BIzE+GGckp2E2FspBHT4b5WLddN8JTxbJFeLt6z1uKxNwLavC4IBb4iiH705J5w+G2
         PCAqFkyYS+Pf40a1PpcOilfVmy8ymAeWZEZjS1Trb83xgVKsYPSongvrjg3aFcXuENpL
         mk0TOjrF5EnNFq0ojWubwpLoagFcAWTuvld2qhX9stWrlVBZDqpyCsvj2qnvTWhw0aof
         U/Qy66r817D/3bJFL7JoNSkXCbG7NPxOD0itvkDjLdxD+cGcR5K39SYe6PQszpZuiqtP
         ZZKsPXzEd2N3cJkIlfInUqTfEXP3YhKgYDL3oOS0rHO1Xu5e4XLDTOciY6X4UpexQnWC
         ZOCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006514; x=1797611314;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHe38BGNPAikO49Q6TBher9FlnzMTzsS+3AjsG/oV+U=;
        b=edpFX9B62z2bWrsDn6FNE7wFph+S/k9MOopc0BxHVxu2+I9RhoxrZy88seJZAQAsF9
         4+0peDlfzliabm9vFX9gJkmA+5rkpjVaUhi1/CkVKR/YcgWh/N0ncDBSIxZ48YDbjkNC
         z3NCeY/IJs8TjBheOkBhW2bC9ZI7JIBtxqkqlvM4LCNbWwKDZw88zEFD+Uc+qhIEVg/Z
         pHd9Nq4JLwXmsOnJXzeCzl1sswUcAq1WErlqA0q4DrZ946fsg+o/w0yQubUgGewXvOZD
         iPbvgNwa11iXaZeg9OV/BSKWxaznLu238BxIbr2RQyJPiPulHRY21R3Ijhcnlxj0ShmP
         R0nw==
X-Forwarded-Encrypted: i=1; AL+hErGprM4vMkh/ckM/HzRcuIOnM9yT3Vhuc6OlqRho8gi6hethNHixlp8DSpr6nLMrCS+aPQTx+Rqmse9ZSg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8HCFJGhlZkPx9Wc2BNDi++E5jh6geLZusi9lGoke0LFHzvsk0v
	JHyVH5kGLmPXrSGDziQqrc2gh3grwW1RsR2rGArcyY8M0IQXUrHZ5SVaTVTRohVxIYs=
X-Gm-Gg: AZFdTZcPABUbdTQtg/FjsbrsmNTl8O+/b2qnFKnvfsPdzj/JyVPTtqTSXT8D11RUrGq
	+wGRiYLr2OAina7Ch/UsSLuuv1IZNMcB5d/iJE1kr6pTOSVtowuzN7I+I5digDdhsb7FQrraln9
	Z0SwTfJTTdJjM8JTV0VCyMDwr5x6SNryms2NtqvgdBAKzdCW2IGBQ4kgNks1p21e2pI5uYHxKL4
	3tS1w1sHwGdgeDSCcyGZj2jyy+BDmoSqNjiaRQ8Hh8d/ayGn3DtaowY74KqfSvisdZeDU32Uj3C
	CgtDk5V0tJqrRw9nXt3TijLkS7C76ob8Jwy5musIpLHDTIudeFE1OYbvOjqaxYSsNZ2U3wjqixS
	76R/RGP/CTv4cbZcV7mtd5z7AfP0jXqgMnvw3YykaIgmPQO6MsR4JdZ5gFeHRY/g0INayVEE0fi
	on2bQPtbzrdoatdYN5oLeJ7RlW+OxpE+I7xVqW1di+5sAG7O7FilMkmPhtfmynzsiAIK+17ZxVk
	BCdCdY80w5Wo4Ey2kFBzUxGz+spCK8ztAGgG32CEbSwZRKAl7j1/B6dNxT/oUwCvlX7fF6TEe8b
	DV00Y1YGrqdWklW9gpQF+CQPSgEk6wHfY5lnXSwpjsr+qH5KxfVc9x0fNgNu9ei6lui9J5rQrmB
	PevnO5iblIUPUmeGIFcGaoF5U4sBd7Ek6In4slKLOt82+wKtHA9t09GHw8o18KAV3jNID4rm7o8
	65/9Jq11HpGH65df3wapUq66hEtdK918vMmmE3GfWL8l65jJH8LWDkJQHJU+/lLuL80xDyY+lpT
	pW3AhxfClW8XWuk2Mjv73pBX52D+xai3QJ6qcd+B9VqjID2lOazAYQDLnf7Pu0n+A==
X-Received: by 2002:a05:600c:6995:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc27bec241mr62948625e9.32.1797006513967;
        Fri, 11 Dec 2026 08:28:33 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469bf6sm57775245e9.3.2026.12.11.08.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:33 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH] media: sun8i-rotate: init m2m before video_register_device
Date: Fri, 11 Dec 2026 17:28:32 +0100
Message-ID: <j2GqY6YFRPGC0DZ8WSAPZQ@gmail.com>
In-Reply-To: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093532.608514-1-yuanfuxie@stu.pku.edu.cn>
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

Dne petek, 11. december 2026 ob 10:35:31 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> rotate_probe() registers the video device with video_register_device()
> before calling v4l2_m2m_init().  The character device is created inside
> video_register_device(), so /dev/videoN is openable while
> dev->m2m_dev is still NULL.
>=20
> rotate_open() stores that NULL pointer in the m2m context, and the
> matching close() goes through v4l2_m2m_ctx_release() into
> v4l2_m2m_cancel_job(), which takes m2m_dev->job_spinlock without a NULL
> check.  A plain open() and close() issued while the probe is between
> the two calls therefore dereferences the NULL m2m device.
>=20
> Move v4l2_m2m_init() ahead of video_register_device() and release the
> m2m device if the video device registration fails.
>=20
> The crash seen when the device is opened and closed during the window:
>=20
>  Oops: general protection fault, probably for non-canonical address
>  0xdffffc0000000046: 0000 [#1] SMP KASAN NOPTI
>  KASAN: null-ptr-deref in range [0x0000000000000230-0x0000000000000237]
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   v4l2_m2m_cancel_job+0x9c/0x320 [v4l2_mem2mem]
>   v4l2_m2m_ctx_release+0x12/0x30 [v4l2_mem2mem]
>   rotate_release+0x83/0xa0 [sun8i_rotate]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../sunxi/sun8i-rotate/sun8i_rotate.c         | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from rotate_release();
> with the patch, the same open() and close() succeeded and no splat was
> reported (1/1).  The patch applies to v7.4-rc6 (292ac9b693fa) and
> checkpatch --strict is clean; W=3D1 and default builds add no new
> warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c b/d=
rivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> index b603f70dc6cf..077d4e3a234e 100644
> --- a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> +++ b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
> @@ -795,9 +795,19 @@ static int rotate_probe(struct platform_device *pdev)
>  		 rotate_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&rotate_m2m_ops);
> +	if (IS_ERR(dev->m2m_dev)) {
> +		v4l2_err(&dev->v4l2_dev,
> +			 "Failed to initialize V4L2 M2M device\n");
> +		ret =3D PTR_ERR(dev->m2m_dev);
> +
> +		goto err_v4l2;
> +	}
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
> +		v4l2_m2m_release(dev->m2m_dev);
> =20
>  		goto err_v4l2;
>  	}
> @@ -805,23 +815,12 @@ static int rotate_probe(struct platform_device *pde=
v)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&rotate_m2m_ops);
> -	if (IS_ERR(dev->m2m_dev)) {
> -		v4l2_err(&dev->v4l2_dev,
> -			 "Failed to initialize V4L2 M2M device\n");
> -		ret =3D PTR_ERR(dev->m2m_dev);
> -
> -		goto err_video;
> -	}
> -
>  	platform_set_drvdata(pdev, dev);
> =20
>  	pm_runtime_enable(dev->dev);
> =20
>  	return 0;
> =20
> -err_video:
> -	video_unregister_device(&dev->vfd);
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
> =20
>=20





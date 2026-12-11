Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006495;
	b=OOZoalyGQQGY9tYG38K6NbK28uihW6ieP32EvPWkIw5tzl5xJ1P7Q0ZzwxqjAf0Uej4k
	 hjjF3PXZS5TClgDWWUELMZ2WdwCpWyvEUR6KANQIBsM05QCyZKl1BAKZAQD/4mbYJkSxo
	 tI2MvAgiAjNxjpORgJVqBKU2yVNj+DDJ/AI/6mGAdMo7o9LeXaWYfPHTamZLcZ0wsIKTx
	 RtJDFdoNv17iF4VqKRykylflvMzR4OzErVorptdGm8I5OeRE9Lq8e/YxulaGv6GUoD+oX
	 HGaKpYaygC8iBuBX/mxry1pD0JygQiUeDyAO5wAs98r96xu4lHilvfPHmWJO4N9RnAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
	b=AAdORbB8Aruhh4YjJDBuqI3Bd6hXtntYUwIXugs6Fk71icuQBPJwx9+4nCEixAU4gRkT
	 i7PM803HLJeJQlYosUCur2X0wUeNJ8vbxCVUsKsXDutO7zYhr5IW5mAsslNsOgjZwHMsq
	 eH0nSXe3yrTjdbIKtHxMmGXguV47ZFabikPUcRBLtCpsVfKZ8jsubiUZ4ZkVFgRrrTPjN
	 hmk2gWRyluMYlY2iluMjNBTn9j4xsd4PWL5Eo7CIX6qO9iOMxbi1v7PglMBG2uSaUl0YP
	 aWToXIBmEZdHkxrhGDwory9Rnmqok7T8y8LDHFJpne5EB/XOfRNjJYT/3/WQrjTK6Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/FEr/TI";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2EA606A6AF
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2EA606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/FEr/TI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso5722015e9.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 08:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006493; x=1797611293; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=C/FEr/TIA9HQOvty4edG+MgvPuGaEeCoAVosCmXnhLREPGA4nPX2U80gXir1JjLP60
         PzLrof4ZpM6gmTeFnWA8lhdXMjKjtNa5TImRZsEGJTFtVeo/KkHwXEXkL3OhlObwsgct
         Pd5Awi6G7c+kmBt5m4LoN2X0MsNdP8ggBuJLO4tsmbWQfwbHBxpz34wqFSq+WI25NptV
         gG/ul26je7BsPybJqAFYzaMwPm2wwnDlXWfRU7OeDDggrFZ/3Rl9yx545u5oRg2plwJf
         loc7sKn4j6Ov94xvGefUK6rZPy8/IZ0TpE4pltYQ6DDSsl+thPqXlk0uzR1o8emkP0XT
         WSyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006493; x=1797611293;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=uN8E599Vz9CxjyrEGJkWZSzkNfM9nn1MA2y9Rx99ey+oEMH3U25BsXS3wNyNKoDuRX
         0LaO9Adv06RTM4tGrA/twte8VLWMzfbOhPOoSxOP9yAtlP/rsNJGeNj3dlU/sxP8t8Ap
         flDumCRnYQrABoLZH8wlgnwXEqXlbmhGeHfIesSgR3dWJmtADBTe7pnNOpZzBsf9pg6e
         fY+0tKaiChfx4pZmuyOk5+MfYRzQUq03HwNgQ5FWBGfK0lD7T9kvBXiq1PBB6qmbcuvK
         3ej0Ho/5BFumOWRFn6ReUyt9rbRM4ifziHTxZPUd8dQqCAyJZg2cbWZ2gnI5PxdpBPcJ
         o3eg==
X-Forwarded-Encrypted: i=1; AL+hErFt+3vXtU8ILhcH+ojKx9BOkohAZPhozxVwBZ9tNzHwXz74k4WqOTSxCpi54B/cCsTNI4mMO2xS9r30Yw==@lists.linux.dev
X-Gm-Message-State: APuU4Z96cOGHXDOwyIn3NVZa4XCt+yPcGIw1SEfze3BsgI3s+YJdDyT6
	iFFDFcPDv54FAGNTgjbzn/xM82oxbDkPTIrJCYGWR7Dg7N/FoDKdijEG
X-Gm-Gg: AZFdTZcF2MZe7Mt2nAtZXKBZlxhwvQBlHkZhW5MYNzvzKcPnNPMMONt4+T52CPyRO/k
	5YG55y4fcRMvuCIEPqWnHMP9n7vTJtQcI3VqyBo0bIslUhWsg5syMS1DsKw0uSCoLNa4kl71JJP
	/S9vc99gs7+oX6Tvq6ggGTUONe2GWHnQFYvQaU3oqEarVtMh8egF61zyjAu0g2eZyUaaER5HPR9
	0shkGOZO6HglGVH+8Z502eYva5s2/WMouqSXk02Ibbigv3yZu0m2hix1Q4EMkXXzvHKHJeHlSe6
	RB+QUHQ/MH5Yyhsi3jVPV+W7TP5lXDkAfM4PSRzoB1OxeS+a0+JMAwzRUTWyrtdodSimFTK4xpr
	aQknYI/tTXjPjhU/ruRGw1QFP6TCMdzxa0m3Rvfg2QdBoV4ldkuoKzhnhyrMIAWdgC+Uxkio9gM
	ZDGM2652ekEvX6SjQoMRMwEm33lEED1I/D1ljZpbPP+Xr9K3TQ5jCuc3Y3dXm52Y7ukxjgI5D8v
	MY0GhNlmVW3xLxNGVGuq+9X/rKd7HFKdOG1BTUpqbnyhQKc+duixxKKiK9n2b4wks4Fe0oUiOVP
	4JVTmPQoiEw0N7scV9ZPGpvS3Lb7DCz5lKijc4kAFOWqrogUFr0/hKtLP1H8UkvSKALm8M3VDuu
	sSNAOatvz606JFXnmjUw6X5mpR8U3J3R13LMm1LwTAyrWVCdRK5dGYeSBgPhff2WI29suXOkB3g
	ZhFe9nLgEcMsSXbmoKHiLwp4+QbCtVdPRttBKm52jSu+F7KbWGyBrkYDPF6kqCiqvr2xHXzg4rL
	Cw5a9JyJTZ+lXDCk2Gc/FzD87tc/GYMCh64KGHPvVSoKotWSDC0Hu+eVP7HhUL24Sc=
X-Received: by 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr52678315e9.31.1797006492902;
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm59064245e9.0.2026.12.11.08.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH] media: sun8i-di: init m2m device before video_register_device
Date: Fri, 11 Dec 2026 17:28:11 +0100
Message-ID: <ZzWL7WF8R2iWpJ2Wo_r_Aw@gmail.com>
In-Reply-To: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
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

Dne petek, 11. december 2026 ob 10:34:58 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> deinterlace_probe() registers the video device with
> video_register_device() before calling v4l2_m2m_init().  The character
> device is created inside video_register_device(), so /dev/videoN is
> openable while dev->m2m_dev is still NULL.
>=20
> deinterlace_open() stores that NULL pointer in the m2m context, and the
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
>   deinterlace_release+0x78/0xa0 [sun8i_di]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../media/platform/sunxi/sun8i-di/sun8i-di.c  | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from
> deinterlace_release(); with the patch, the same open() and close()
> succeeded and no splat was reported (1/1).  The patch applies to
> v7.4-rc6 (292ac9b693fa) and checkpatch --strict is clean; W=3D1 and
> default builds add no new warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c b/drivers/m=
edia/platform/sunxi/sun8i-di/sun8i-di.c
> index e00be61ba324..b4e09f1d71a8 100644
> --- a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> +++ b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> @@ -868,9 +868,19 @@ static int deinterlace_probe(struct platform_device =
*pdev)
>  		 deinterlace_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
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
> @@ -878,23 +888,12 @@ static int deinterlace_probe(struct platform_device=
 *pdev)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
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





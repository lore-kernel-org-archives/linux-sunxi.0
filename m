Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139621;
	b=ZfFBkxc5EU/6vUe9p37ToYis5HhWOkVuW1OijESxggWiSmpH03s0og4w919a14vGQ3jS
	 6xIohNqLlNbEwhGXcNGIEas+x6gZ0bnnm0dx2J5a7MqAjXJQqqwJwAahstqw7sOrpSPY/
	 Zu5Kb7kt7As5plDRvDCP5JSAV5Mn5Y8MbO4xswrD0PD5XkHX46yi76ipCgSOJUpj3qS4c
	 FfcebVnRPbPMvCoBxYPdFabNsFVTH+yemCsaelhjpsg1hEUQ63WRbIhyQFSl+62YORJvh
	 lxxQa8+cs5Qwklyf3FYEZw5wFuyWUj0VSLdhlxXfgXaSntSvPhCplkCBjQdvUDQUEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+V4FcOVXVVtP6t/lRbIZ/HDuUjSl4SRZzoPBAF5bKDw=;
	b=NKDwZipxBF3g1f3hinwmAp1jdF0euPX2zH9MNMPDWTIsDZIdt5ovADaW07rk3n/D8IL5
	 CJiX6FCVmf3UMWeU4tGU2CtUtmC+p3kKIfkAwpnWgh5eSgGejZaF2uaTOW6t44RDbuyJR
	 75TfB9caOs1ckuFfbXW4vXWgPCnQdyN4i3sXFaywgXWMRh9Iywq0L4KssK3MoijZ1odfp
	 oJxazY8EWUGV24mSan51h6fQj56IFcSGum+F92S8DjOwbNnOt/rsf0sG2SebDV5Qrw2/F
	 re/NXXp/skxdRx39ovg57+9NeyDjDmoBWBm69exJFMMoH/UB3xAPSyFOWYTxeQ9zX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqIOJUyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F105606A325
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 15:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqIOJUyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A51041F00893;
	Tue,  1 Dec 2026 15:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139620;
	bh=+V4FcOVXVVtP6t/lRbIZ/HDuUjSl4SRZzoPBAF5bKDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EqIOJUyy1QUoATrHPWyPTEimO3lxGyJNZPKDsPGhGpLI587X0PME4SvcfO2wdJlKB
	 vKP37q4PgpWyTBVRzkRIoRi14hh6jfaI+ZQffv4y5XDfpzLoiXo6m3AL9Ayi494BVO
	 PvLqOZslVHeBRlj6Nl51RvAm/l8sYI98B35bN028EanRH0oRh9YxFxWPMe/NsT+4+z
	 ArJwTINDzFw3/aRMJxKSeC3Gu5WqQRVOP2N7tlKKH0CAsGXdwF5QdCITeWdQ+TugRX
	 5v52kSgZDuu6UAucr+PAzhvDZM2v7IXTZdQgFUHv4a51iSTC0PJeYo/kIByqlvp0dD
	 XeUi5CEwWIx2A==
Message-ID: <sashiko-outbox-243597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] media: staging: cedrus: vp8: fail the job on a bit
 reader timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: linux-sunxi@lists.linux.dev, media-ci@linuxtv.org
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-5-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <20261201-b4-cedrus-bitreader-v1-5-678ded51faf1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:40:20 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: cedrus: vp8: unchecked timeout in cedrus_read_header()
--

commit f4b231b0b5fc302bcdeb5a41a86796c5156a889f
Author: Arun Iyengar <aiyengar1990@gmail.com>

media: staging: cedrus: vp8: fail the job on a bit reader timeout

This commit records bit reader timeouts in a struct cedrus_vp8_bits state
object so that VP8 header parsing stops after the first timeout and fails
the decode job.

> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c b/drivers/st=
aging/media/sunxi/cedrus/cedrus_vp8.c
> index bb32232d37ff1..b5ae9a2f9d960 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c

[ ... ]

> @@ -522,73 +536,79 @@ static void cedrus_irq_clear(struct cedrus_dev *dev)
>  		     VE_H264_STATUS_INT_MASK);
>  }
> =20
> -static void cedrus_read_header(struct cedrus_dev *dev,
> -			       const struct v4l2_ctrl_vp8_frame *slice)
> +static int cedrus_read_header(struct cedrus_dev *dev,
> +			      const struct v4l2_ctrl_vp8_frame *slice)
>  {

[ ... ]

>  	if (!V4L2_VP8_FRAME_IS_KEY_FRAME(slice))
> -		read_bits(dev, 1, VP8_PROB_HALF);
> +		read_bits(&b, 1, VP8_PROB_HALF);
> +
> +	if (b.error)
> +		return b.error;
> =20
>  	cedrus_write(dev, VE_H264_TRIGGER_TYPE, VE_H264_TRIGGER_TYPE_VP8_UPDATE=
_COEF);
>  	cedrus_wait_for(dev, VE_H264_STATUS, VE_H264_STATUS_VP8_UPPROB_BUSY);
>  	cedrus_irq_clear(dev);

[Severity: Medium]
Should cedrus_read_header() also check the return value of
cedrus_wait_for() for VE_H264_STATUS_VP8_UPPROB_BUSY?  If the hardware
bit reader times out while reading coefficient probability updates from a
truncated bitstream, the timeout is ignored and header parsing continues
into the remaining read_bits() calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-b4-cedrus-=
bitreader-v1-0-678ded51faf1@gmail.com?part=3D5

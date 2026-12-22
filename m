Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943524;
	b=KTyPMmwQpU/W7WqzQelKz43hKoTnp7rBZkoDAsscBwnkc8ppqh+3Mjeo9lZksPj0KGVm
	 j5FeTBRB755eWG+nXcEJojK6TWjsJJfbgpH5hj2riLWH+X6mPz8+CBIqkpjuP8UiizzGD
	 ofq8tLHltbY1AGhxKP4X8HM0gakQji0C1q54UTE7Md+pANLZyzjJLDWQ45TtRbxAtDCZo
	 iYOHBFNzj+5kUsBcC47dxG1gvJWjamHXl5PnlYyXLYZ7mnehL12q7zIX0Ej3GRh9vnFpp
	 W1L6msUzB10sQe39X+poHq5FYI7S3GImVJir9eC/W52fvQeb5SNrTwteNqf/7ztQbkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kCEWRuOHfF7N0eL9fGGBQI4ICdbtloyazMfMHkCKIvM=;
	b=P94fGs2p697uk+36Q1scp6P2aJPDJyS66Z1b5431KL0nvAFqKgJFjV/+35diDgvEXB6q
	 5hTZEImRpgqCj8sf608w1cXPcJMxoC/2HqA0t454V8jAi/rD9s7Op+rUnn+kGVqoYcVuS
	 2Q9QfZYSNn6BJr3yymyp3fPpzVrqEkN0KjQQa3skZbRVyrUVQyf5aXFcoVZWVv2THRmXJ
	 wJeiu4xSLYHa51rliHHV+r0uvfLPiwgwSZO3tO9PWIWwD7VoSZSoiG70LNOXTkqNMaG51
	 EjBqrKn9aNRBz1jyIq+lCW6GTVsoZs0iKzw+F6NHeB5IWMF/bKuYmLzYUV4xTmLf8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXUkspuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3BB606A31A
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 12:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXUkspuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42BB41F000D9;
	Tue, 22 Dec 2026 12:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943524;
	bh=kCEWRuOHfF7N0eL9fGGBQI4ICdbtloyazMfMHkCKIvM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OXUkspuPOuRdr8fIy2+PH0M4RMhC7nQ4tt/B+wmmslEY5d5UDmjrzBkZtW1vlvXPa
	 8dkSfC3NW7AkBrJdXP5V4vJrMSLZPkMSSWAhXNjEzUwuo8m+3yZ+iJUGw53p60/Mh4
	 l2T0HBSi+i/FIk+q2vgVx1uIwRgfT8t1E+H0WUC031+WGryppwDQUGGy9vjLOQattm
	 DQnqUeW0IGPMPDDaxaKkVusBwTQ50XJDk1k+9MNHN+/s3b8avS0HEEfvF9ZmYXQ1T6
	 Mc794OtzGDX6EQa9VJWNaZtyF3CJIB3qCNaqWZhzcdwpR1wbx90j+BZX3WOSu/UAdK
	 urS6k7tEdaHUA==
Message-ID: <sashiko-outbox-284295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with
 open parenthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenz Barta" <lorenz.b.barta@gmail.com>
Cc: linux-sunxi@lists.linux.dev, media-ci@linuxtv.org
In-Reply-To: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
References: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:45:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] staging: media: cedrus: alignment in cedrus_device_run() exceeds
  100 columns
--

commit fdee42f3cad641e7e5bc21b9a3729c993b9465d2
Author: Lorenz Barta <lorenz.b.barta@gmail.com>

staging: media: sunxi: cedrus: align arguments with open parenthesis

This commit re-indents multi-line function call arguments in
cedrus_device_run() to align with the opening parenthesis.

> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c b/drivers/st=
aging/media/sunxi/cedrus/cedrus_dec.c
> index 9f8b0555b7dc5..48bcae4e39ba4 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
> @@ -42,48 +42,48 @@ void cedrus_device_run(void *priv)
>  	switch (ctx->src_fmt.pixelformat) {
>  	case V4L2_PIX_FMT_MPEG2_SLICE:
>  		run.mpeg2.sequence =3D cedrus_find_control_data(ctx,
> -			V4L2_CID_STATELESS_MPEG2_SEQUENCE);
> +							      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
>  		run.mpeg2.picture =3D cedrus_find_control_data(ctx,
> -			V4L2_CID_STATELESS_MPEG2_PICTURE);
> +							     V4L2_CID_STATELESS_MPEG2_PICTURE);
>  		run.mpeg2.quantisation =3D cedrus_find_control_data(ctx,
> -			V4L2_CID_STATELESS_MPEG2_QUANTISATION);
> +								  V4L2_CID_STATELESS_MPEG2_QUANTISATION);
>  		break;

[ ... ]

>  		run.h265.entry_points =3D cedrus_find_control_data(ctx,
> -			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
> +								 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
>  		run.h265.entry_points_count =3D cedrus_get_num_of_controls(ctx,
> -			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
> +									 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);

[Severity: Low]
Is aligning these calls to the opening parenthesis worth the line-length
regression?

Before this change, all 17 continuation lines stayed well under 80 columns
and aligned in a single column.  Aligning to the opening parenthesis pushes
all 17 lines past the 80-column preferred limit in
Documentation/process/coding-style.rst and 10 of them past 100 columns.

The longest line (entry_points_count) reaches 118 columns, trading
checkpatch --strict parenthesis alignment checks for 10 default line-length
warnings.  Varying field name lengths also make the control macros zig-zag
across columns, hurting readability.

Leaving the existing indentation as-is, or using local pointers to the
codec-specific run structs, would avoid exceeding the line-length limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123943.3253=
5-1-lorenz.b.barta@gmail.com?part=3D1

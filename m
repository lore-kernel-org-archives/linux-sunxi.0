Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010861;
	b=DQgO42Tn5I8F9U+u9H+GinD9tT2iNbxykqLIWfwvxVVjAdMsslVzaJfnLfO4yNAGSz2A
	 tybppDHJM88OLjZKKRPFwVYGLa2Xh63odqBpZhTSBcb8RyOGIdE2Sp7tqEvGyGM317S/t
	 9Z4AtHIJ1AF7lVg+gK78eYnVStXvum5dma4b5yV6huiyV50/no1C9ZKWmrLBWQ5ZOZjmf
	 AOc45L9FYwMb9gxtKwMO5G99F2F3gepnavfIQ3iTYmPLATO9LAIsbSoNddfmf+7cz5DW4
	 RHwNFNaCsa1TR82K8eLImaSdR45Z4GQw5x4+rMRbKAFOJuFd3sIajVyJtlKBgmk3y5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
	b=nwNzg9E2ex4zM++JOZ7tSA3hcWDYrQn+fHfpam7BBnbBEbHQsECrfumUAi9u3n5aPQ6g
	 4Itn4+ezgPKQQBG2OBUWKY4Hm11R2gm1RJ8ZosV//yUpaxClL8Na4P7hfQ0k/AGo31pyP
	 K6Lz86AdL/t/VvQGhdPHfpmw12kfHdmy7QIsc4NqCXPug0oOqr5+oiZ3/siIt4rtUzwWl
	 E8P4K/z+aBhLI5ZZabI/Scwx5e6+0YFXIVS0TqqzEPBg0lzQu1UDAKcGjzXTKubDu7JgA
	 sx5xy0nVt6y8ZatS9qf5MsDkn/eqJhkSmniqwkDJHfq5lYjPckM5g6zU/PRz9oRZFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/hLMneD";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942F0606A329
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 17:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942F0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/hLMneD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so674546f8f.3
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010859; x=1797615659; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
        b=j/hLMneDEz+K1TAK3wt23Xhb1B4n+/ZsljobX19Vc1SJr3YUbib8cFRbEiyCE/zGgO
         UmQrpQccf48hP8AddKNJyUmp2b/xMwsVU8Nk7/1PQGVf0WpnAEDM7fio/yFS/MBUJhbV
         oVKeCCxEmxEDz7CmJB63u1D4BzugHne0CTh0rxnXO7XzP/SH0ADoobsrT5lytO6FHu5D
         eE3fyWV1ELzy38ggPDJKI5dQFz8+3FEvdrbXdPdojrE+48m8MbTEnjWeEpuPkXI0Omyb
         37+WiC+MRUfnq7n2G7R628uiNdSJuExqCLuSkHLBydWznuPWGMk0V7dbyxmEXCeFKt+q
         Wr+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010859; x=1797615659;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
        b=2jnpRvPWemmfOACUCvnXtMtH2Z213wDf23MlM8kqnnuT69kai4I7KcT9IGyuuKlGXQ
         a/woMDldoWEVV34kawf7r6o+k3IFSisoMX6QXBqxFOgtO5i3R60Nv9f7myi17XRcmUA6
         CYV6kIm1qAXZ1Ok7C/fljvUO4lc9vL3doEqCrXSs1hWk7u2kHIOLrvFokPrUfrxyrtby
         qQkFuRr9+zx/NMD0sjeAGL4ZiNdUfRZd5jj524x9vKTLbtlK0HxHIn3hVKSIRDhmO57o
         Djdu6lqVttCkoGp9JObg/zw0Q3Zs8qyqhDZB8zyqE+/CrFnHe6Qp4ijaxawAfpsgYGlE
         XS3w==
X-Forwarded-Encrypted: i=1; AL+hErFqoCrerSkVrDSztqXSrc9lM1QMUO7au2A9LKhmQcvzBT/Lz1yKoFoc7rXymoJNnOtwBbrAvei6xv3fOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+HLfUwf1fJ1zkhhYQgpOB/C+Tj3uOAKSF578kZSzv4QkaOpMD4
	wkjc5MAcNHfy0rq5okTQXJvOwZNxm7D33pMEryQ8jGiewYEh2Ae2ssxK
X-Gm-Gg: AZFdTZe0andfNAn2Fdn5/tvNVTm8iv5t0YKtFak6oa7CHnecftNwLXtrvmYBVTn77Sz
	I1aRyDFAdvpS7Memw7Uz1sau028DWDrKjNrOGCl/dJwPdjSVvvQP9MrAFBcpGyE/6mT57Ftv1lf
	hfQ8VC/6srOt/xynr6UuCoVH3rW8ArilIbYjdtTgT5gWGj90xE5fHnddba5wc8d3mbZ12ie/OCi
	L/MuMSFLOTkv4TC5lDTSB9Op7Wllf/NK50CmN9RHHKuh9UcPbtw2/whHbokRWPWMhqtJxaIkubw
	Jm5vSc3LIo3nx5vYpOs96P/fLZSNmwYQxJJ5J/X4cf3t+rYXTrBgh1epX4LCW76Al7Iihx4dgSf
	iw34IFjayNWS5hjre3yD7z3iF3wpdOJ9urAL2U/KjlCQ8QpjM1PolGWkt1cilUdJrJX3AsQDID6
	YJenczAJdYB6doFBtqyNRf/3SjfkTtbZG7Fgn0DgprW1Lc4gCbvRfLphkSy8KwK/7zTIdV8iFBs
	wilhdhNz8k2xV35NSOyyGqvWPeCcT8v93v5N0/mHSBXtPS19a5oHqxhq0mY565ZkuIk5QaBc7ET
	KGi2WzDmB4wpYNuKQm8gG3ON4t8SS7vSOf3GiAoHp+hZCEUW/Awk0c9E2kHVwCsVaeohW4mDab/
	cu4dI38mEpJ3AlaYnjNdZwMZqoAE+KYT9mdUXlypiR+chDeFahDsm958KTmlgHzNI08hQV+y8Kh
	PC68qaIYunANJRCZ+hyLOTywxA2hi+wW+9EyHukf4FdGurc22pg1snuXr0mxPgmLlt2/uUfS/MO
	h4SZVg2kDxhtd+QY1Km7EDPOUG7xdh9gon4fhuGAGFnrI0RS5HLkMFfFt6XQYKQaF+b7dF+PBMy
	5LIF2+3NzR0+
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr80308685e9.7.1797010858790;
        Fri, 11 Dec 2026 09:40:58 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3fa317sm62367965e9.1.2026.12.11.09.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:40:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>,
 Shirong Zhao <shxzhaosr@163.com>
Subject: Re: [PATCH v3] drm/sun4i: reject zero-sized layer
Date: Fri, 11 Dec 2026 18:40:57 +0100
Message-ID: <-2ZO5ZBmQ7qa7OyovqcHjQ@gmail.com>
In-Reply-To: <20261206053023.18-1-shxzhaosr@163.com>
References:
 <20261205023430.19-1-shxzhaosr@163.com>
 <20261206053023.18-1-shxzhaosr@163.com>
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

Dne nedelja, 6. december 2026 ob 06:30:23 Srednjeevropski standardni =C4=8D=
as je Shirong Zhao napisal(a):
> sun4i_frontend_update_coord(), reached through the frontend path, computes
> the scaler factors as
>=20
> 	(luma_width << 16) / state->crtc_w
> 	(luma_height << 16) / state->crtc_h
>=20
> state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
> DRM core only bounds them from above, and nothing in the sun4i backend
> rejects zero, so a commit with a zero destination size divides by zero.
>=20
> Reject zero-sized layers in sun4i_backend_plane_is_supported().
>=20
> Fixes: 96180dde23b7 ("drm/sun4i: backend: Add a custom atomic_check for t=
he frontend")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
> v3:
>  - Point the Fixes tag at 96180dde23b7, which wired the frontend into the
>    atomic check path and made sun4i_frontend_update_coord() reachable from
>    an atomic commit, instead of dd0421f47505, which only added the
>    frontend driver.  Suggested by Sashiko.
>=20
>  drivers/gpu/drm/sun4i/sun4i_backend.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_backend.c b/drivers/gpu/drm/sun4=
i/sun4i_backend.c
> index f01ab79..0b6505d 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_backend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_backend.c
> @@ -442,6 +442,13 @@ static bool sun4i_backend_plane_uses_frontend(struct=
 drm_plane_state *state)
>  static bool sun4i_backend_plane_is_supported(struct drm_plane_state *sta=
te,
>  					     bool *uses_frontend)
>  {
> +	/*
> +	 * sun4i_frontend_update_coord() divides by crtc_w/crtc_h, and the DRM
> +	 * core does not reject a zero destination size.
> +	 */
> +	if (!state->crtc_w || !state->crtc_h)
> +		return false;
> +
>  	if (sun4i_backend_plane_uses_frontend(state)) {
>  		*uses_frontend =3D true;
>  		return true;
>=20





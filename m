Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913262;
	b=QiHUf1yaEilh/LeveRXb7oE7gB3a0EqpR9hNzMlyGZaQ8y0yxrA65oFkAc5EVFMoZ/A6
	 ZVE+y23wp49ltxmGuI2aBb1IszaKLGj9HzzEPP9i0WHw1ckIC14Mu2nkEBLcynvxM2lkb
	 WHogAovUsCeJ5ob7FWXicrbUdmWitwGe40EdpcoGMULtcbsAw3drFq6l1wh7OmY4jNk1g
	 KYRSe6Q09gjB+Bt1kMVvpTd48psZPA+StZHi0i8VBL7JPH5XggK9GgD8VnaZAStrZw0UJ
	 BcGU2xIJ/rpWG0zy5GHVs2og2VPXPWKGDNpMkpH2DhXZLJ+RHZUeoBzvCZEITuWEJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913262;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nIIxWid//xouNM+/0w8Udt+x8p7EWH0YZofejguhnPY=;
	b=iDQb2gjjakBo/Cbjp9dXRGLTcTOcAkAJSn31FgX9IY47GHnBBovWwTbyeGhWhFM259HQ
	 8q9ikzrwpb22CK9V+X5140NyFQF5wbwzNGg1UhuSSrK83Rmtem7sP9uwVk+e0YZ2J4evP
	 mbODSP6Lyv66rJ1OJzRBdRoGHNJW98dQPSkRbcGRhLWEm2VBixtilzfQRtvk+ai+yW6JE
	 kYE4UG0INLFN9AO/D3jmdsbRA7IH+DiKgGgxDDHXEU478k2h8EjC12k8Eu8ZJPrRmDM9d
	 1bOfVLce6v7hyosVvbi4/UfupTBvmRuU5du+j0OlXMt41dBa8ZfmmHHNYLjQysTlPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/wCAcN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C890606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 14:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/wCAcN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66931F00936
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 14:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913261;
	bh=nIIxWid//xouNM+/0w8Udt+x8p7EWH0YZofejguhnPY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X/wCAcN/odkOfCrpB7Lkm8kYCNCEVWelATZIXXhkWjJD4YW/cPZvVeyiUW9faZ014
	 WBX0LMv9jGedGjR0ZN7hvv8cAEthqDGKeNUdxKvqzbwT/9QSQeYbudL87K+Phi8UQX
	 u7apMbcoFffV7i0cBF3R3ZOMlokeWlliO99yfyqQeOKdNbw3GLQmJRKTp3MNY+Dhe5
	 c+3dtFSFXcrJL23kvvczYG7Z2ZfPyBy5ihHAgESYVtqGYZlEsHKZNxBrU5B95Zadcb
	 zvunoIkderPIea/C1+f0b8V88s0v+IO0VEeNfco929Qf2Gck3T59YOAQ4dh4Ko6Ulx
	 b19jpPycokNRw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso658750e87.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 06:34:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErECy7h+CBuGizdSBjE/O8wvGaoxT+H4KuW9ARvm/y1e+jvk4Rx2Cak9gcbMQ227DMAeNtI0G/KL5Qiq2A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPFvnn+RlgvvHmAklRkd7U7WhUNTiuyGRHBqCNlBo7h0GuqJ9p
	rxcGskuktDRe48Ny76CGOTzMZEQNVniiFtTRME0/GzMAQLvB/HZvxSEv9rsqbZV5iKpEh1TqWDI
	R/VTcJ/qPlXPyfepb7ebZaohZ/MSg5GQ=
X-Received: by 2002:ac2:57cc:0:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c4fead6019mr407714e87.57.1796913260742; Thu, 10 Dec 2026
 06:34:20 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206214510.210859-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206214510.210859-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:34:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLn-kbMddYzPr7wnhhG74QPtDth2tOW6nuLiL+N6moRi9A@mail.gmail.com>
X-Gm-Features: Aa3M54qK0_byadrDm7gznQctwxPqwjeffRZjV77u7bK8n6TtOpDmv7LrQnySw50
Message-ID: <CAD++jLn-kbMddYzPr7wnhhG74QPtDth2tOW6nuLiL+N6moRi9A@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: replace GPLv2 license headers with SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 10:45=E2=80=AFPM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> Many files in drivers/pinctrl/sunxi contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Patch applied.

Yours,
Linus Wallleij

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508838;
	b=Bc4kBFODhNbqd8mxLzcZULAWWhDjeuuRud8vatqyz540Z8S+d5cF1y/aFL1DucasowOk
	 E4Byp6c/UJI4WFe/YS9H6YGuoraNk9YNWV6nIJJIy0hS8taB6yjBIuuz9BzbD1rYUn+wc
	 mDUikz6b1Gv4XqJbc1cTYSEyGueeGRIZpsQsRkguM/quZNGtIblkwbXcDySe4CYDxU/JU
	 zzkkeXtQ1PWom9RNdOTrjNGDiJVbEoOvAMB5ZC7bjj/DcDRp7kMIX4lMnzjuGn8IcMIs+
	 r+D/feF6MwQbA6Txjd+nBlcdJhNcx2ypJGsR4yvxUbGmhuAC+yt2mubb8a5+Zi2BVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508838;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	b=YGiHtTdLACu1fAhJWD4O0OlzadM0Z8siqynQry2WkAVgXpi62mmuMWBwXj/8pWbstcvw
	 i9wiy3P+BZhp0HDyYgkpKOaJMvrRpTLiK9DOHY2/L2reCgK5xMFfpYpj7RzIiFWusFXSi
	 rGhp70mCaqZdHCtl/oXS2O/sqlibUx39kwESa0HZVWuuSJ47C9B7h9DUF8zhD1Z/Sb3pq
	 +VDRy3blHIedm1nNF8IVzulogw8n5Obp6MtwdTWChWI0XyVD90CmRcj8GcmrmwLOSTM9O
	 2/e+Xr8cNj8mQpIPi2itcsrHAJn6EO2ENg9sk6LaYQpeQrK77xo8rzkWDwtzJwhUBJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A312606A322
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571141F00A15
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508838;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bCwRy0pOfUlDewblHuka0XzpyJNWXEACDMutB1zr+ZAK7yDvpVLEQ+S6+5fUD1SPX
	 4n53SUJPUIgwbhrNbipA7fsRpuSzZnvvgSsL2rCvMM90ATiZyBEELipFe1j5gN8BBY
	 h8qH221s4B2q4K8UEuMw8SP81nQqkQIFJjXfFEMjoI8PA6XbdBXacP244nhKm8TnUY
	 3jnaCH18dAwp6wnLqNt4muklNQOF4MNASuBxfTiulNqGo/xQ1YDpXPLRyiayHm24jp
	 XORgOalNGKGvdvf+1HvlX0JiObGjH+wpyXh/VHIDOOFA4MHR5nooG4udDoHNjIrxmv
	 NYrX896GCr4Mw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so2204831fa.2
        for <linux-sunxi@lists.linux.dev>; Sat, 05 Dec 2026 14:13:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnO36WWLX+LIkDmoJ+xn6qRuIK7ptE/u5pIhnjJ5p4XUNTKqJ4GoafdupRR2ZfNN/mGYty0+kVTK+TUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAJyoH/ANrsvTfoc2i+Ky1GNzwVqhAGvJ0aDJg1uM5R7bZhHHt
	w24dvsGCMcn+femcZ9y+yyOyqDLYisRL4qU5pAVEYv7KsetnSCNLA/mUureYcWzpd020LMSYTsI
	Cb8CnX+lhCr8QuQSXSn84UuE9kJ/PQ5I=
X-Received: by 2002:a05:651c:3135:b0:3af:fe52:1b84 with SMTP id
 38308e7fff4ca-3b004430e44mr16510751fa.14.1796508837154; Sat, 05 Dec 2026
 14:13:57 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126104954.441427-1-alastair@d-silva.org>
In-Reply-To: <20261126104954.441427-1-alastair@d-silva.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:13:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
X-Gm-Features: Aa3M54pdzIUYT7nXMOMESifCbIWacFir_zBqh4vqwLMpSjsJQF4rNHnACjW0_m0
Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Drop unused parameter from sunxi_grp_config_reg()
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 11:49=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:

> sunxi_grp_config_reg() takes a pctl parameter that is never used.
> Drop it to match the original signature.
>
> Fixes: 8b367fc08be4 ("pinctrl: sunxi: refactor IRQ register accessors")
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Patch applied as nonurgent fix, dropped LLM tag.

Yours,
Linus Walleij

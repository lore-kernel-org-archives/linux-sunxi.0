Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994554;
	b=DWHaSE6SP9uz7OoNzdf4ge5reXeIcSQ2vlIaiP+VuVXZcq38EM6nPSyup8PNEBiWUgda
	 o3lXA4boqNwVVrNgzpXk6nqKJm3mC1BKOeB6y90CI83QmrGkKg0eydUEXEKTQXxJfxrUy
	 /kwflicmFsokAjGtvHnSs2Nqo3iu8AFwxdPyIfYdIzt1S0N2YNHzMQgRTKPl3x+mlrqek
	 06DHgLJNKyXsFH5Q4JQaia3Eqj75LbbsDQOUzGYnjyqfefFXhZf+92UX4iIrj2ir2+ryM
	 XppEoDz7VhfRhSNm7e2KBd6C8axK+mescDOsxdCmEAEO9Mc5p9lKwTjvq0NTCCwPuUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994554;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e1Uc0dWnIrcuxuSQ6jQgGLvD601e31Bdj5j1EnEjJMc=;
	b=uEMzH1dc1HuL8ve0Qg09oW3NTCwJj5ALbcr99+1OmfR+Zorrpz/gAn19Hhfr9wtTrQDe
	 I8253+Q8GfkywzoEsQYziX0wA1oFnukBYdvco8mH+gTRBHRpFWMt3Y4b3HrJB+I+oDrJC
	 bDo6MdzN5LnCHs5oU0qLtHk++nz6RMBjLPR6j3ToMP0gFBaM7sJNwN96O5jJCMsDpv/Ir
	 g3PPYA0wDxyX5AJRj1AAoh/kxfbuNm8vMxsC6krTQ179odOqzYnWJ1CAOM0l89reMIUx2
	 h3e6MGcnWs3EydXPeznZ7ZvIRDjod7OvWhTwm92NdwniDE86DxwMrcnfIqAZWhb3Mrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hOdRsZ/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8996606A31D
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 13:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOdRsZ/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09331F00A04
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 13:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994554;
	bh=e1Uc0dWnIrcuxuSQ6jQgGLvD601e31Bdj5j1EnEjJMc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hOdRsZ/xPGdOwIKFGGr9msxwiNivXfmg3tiVwKE0kdIfaO+uFs8JTU03fupMYS1PL
	 QiCJRgN6tgAwqtIStZlc5G6NX4djRzYmbscBvGVkXFhUwHWhzdEryqkNDS68F38V+3
	 85Hw8xwMztBK8jBKvJy+Z+maHfp5cEnzZu6gxFzKbMfjlKTzG4Ofx/oXT1Y/SEjeVv
	 UNM3O/IYyeQkhWkgKHCs3rLnxu4bUFrCtUIMMZ3Qo9S98AbLQqHriWMSQidPF5o0Qq
	 7D8cBmY5pLi8KMxVUXz4jKA2TkFA1xd7xzA6z2rHoBQW1TgQ8yRKwA1byeeBjPUTBj
	 DxC4ITwmOOaVQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso765005e87.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 05:09:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHoPIkO99UtKUdUmcLvFr4pcuefCaz0WwW66Sgjp+OLQpPfx2ic9Gkb4G0XuWwwTVi1brDsaLfdmlJldQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZNFfIaIYo+NBeLERIURZgqjBpjdENaWggQntYsQp6+TMfHjc2
	BkMZzInO74XHkox0fqqJezCaR8tBsmZlpR9uWEXRk3FaGceUKVz8r+DoKotwJ+H0XJft0EqLtRw
	qFXKnIF/Ol0nYcXeTYyxb3aLYky07ybA=
X-Received: by 2002:a05:6512:2255:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c505515e99mr662564e87.17.1796994553466; Fri, 11 Dec 2026
 05:09:13 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205114659.1111076-1-wens@kernel.org>
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:08:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLkYqdWS1zN2n-g-GWjCG2yzhbVdTP=jjWP=AtOCeFyJjg@mail.gmail.com>
X-Gm-Features: Aa3M54qVfjiBWDqXjHF9dHi6xNsLVCustb6hNXRrh9aJuvcsqQWPHzMsMpxDAXA
Message-ID: <CAD++jLkYqdWS1zN2n-g-GWjCG2yzhbVdTP=jjWP=AtOCeFyJjg@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:47=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:

> From: Paul Kocialkowski <paulk@sys-base.io>
>
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>
> Match the "gpio_in" and "gpio_out" function names explicitly.
>
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Patch applied for v7.5.

Yours,
Linus Walleij

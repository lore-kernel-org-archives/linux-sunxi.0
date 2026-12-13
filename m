Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178102;
	b=djed7KftmJNuq/YSX/zLrMsN9a8w6Kc9EbMiPTxLJs6jEuDHr+S38V27C3zJjmPKtMcA
	 YeFDGYJPCqMUSSC6uzq9XQZsFP6nXDByUP6EylIrAdBHvGZBWoCEAK01ZSOkE5ymMzS2s
	 S6C/WFcsPKZspm4Cfgo5Hud5P2MeP8EgB4j6kXC9aCdipqzeRPxTR8fJ8u0AmyyBP01cC
	 7pKGlxDDjS5b1jBOukb5L+qpiBVgEeHNxE3H/4aC1bSbK4+rnOQI5rWDr5kuMFiiY/VTJ
	 sCvrwu6+qzB0dfMcVGIq85P6RoRl6yTzUUwpk4/BnOwHFnPLaPY2sVdbwv9e+aJcPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178102;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDSaGOMaeqJKfzLIlC9GNXBjSzK86F4jjPeoy9jwUck=;
	b=3Ot+O/dl/RZq8Cle75QuhQRaMCiB/yt2HeF+Usrn2l7YrP8k3U4AAZitLDqi0m6+EbQd
	 /uvdXcffoQdqlhcEJZ7TFruByG79j5LJmI74JtZkOkllNHwLvpzw0AnL9Z3DA/jheoqfM
	 id2SsrFN5SyQqiZXqaw8vLar+jaanxkmlIsZFmxljKjwTFuT9U0UIcd35lBM/OuAZeumU
	 QprMpG+m8Y17g5obFkTbqqu2rnY4EXKKfW9ImAop+qFJoeKuPKPfCnYlg6QKL4NhRg6gd
	 EWt4xx/5+le0eDudPro1MV9Vs/mhP+XkOVgdcfJ+Cf3roUMz/KNKUhYMRzpLK7qmlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILb914hE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EC5606A327
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 16:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILb914hE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8656B1F01562
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 16:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178102;
	bh=tDSaGOMaeqJKfzLIlC9GNXBjSzK86F4jjPeoy9jwUck=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ILb914hEbvddodEBgnjyFSEzWMTX5OsMIOuiqb5RwDZ52vu3XBUPk+w9ZdUrhYJdm
	 8m8yU/gUG878vs9wiuMDX0VOeVPZ65LIsqz7U4p8H70UWouPSRLbbFb74ZF4qQiDYG
	 imauKgB10R2Qbp28L/9LcH4Di8CmfvUXUFSURnmYltfzIUbAg524EOR+y7fO/3nvC/
	 Kk/HzRK7RT4xMmCS1LVeRlz8Hg5XNhvFXzSt07ve9b4MDfHdYO+79NPcV6LKJ5Ntxx
	 ckf5jRvmKMPxf1JYGZA6JHmZ6fT+KLJcXzqgTuR6NfIbShdCw1M7H6yadzM4RcENjZ
	 Tf0+GL7DXQwXg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so21544211fa.1
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 08:08:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpy9RvgN3rk09ASLzBAE87/ZyepA6UqPmZ9wqhZCFcVBt5Jg/j+Z61bwYvJm/3hEFU0SAPPSekzB1TMw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFeZlZsZgEVEoROY/wtBA6zlg+UrbQAIB4wUD9KiQuLfYFv+rki
	1uNfrSusUIyFh+sKnrWN9IjZ/p6FUDZb1QoQjtJqUGeOf+nmBbRy4/LLDBA3ME7iaGOycPaTd7Z
	SrEjtCsj78kCaWjn2q0OgS/Ye9nkU7Vk=
X-Received: by 2002:a2e:a917:0:b0:3a6:636b:63c5 with SMTP id
 38308e7fff4ca-3b4c265f563mr7938261fa.16.1797178101006; Sun, 13 Dec 2026
 08:08:21 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-7-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-7-lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:08:06 +0800
X-Gmail-Original-Message-ID: <CAGb2v67L0RiNyUoq2C07skY3UPDzV=xfmf-XEQvc+pnW1anp2w@mail.gmail.com>
X-Gm-Features: Aa3M54pg2eh07SBK2KrSDnNiNGIO1yILc4g74n717QeERXu3f-uooQ5cPxYTRro
Message-ID: <CAGb2v67L0RiNyUoq2C07skY3UPDzV=xfmf-XEQvc+pnW1anp2w@mail.gmail.com>
Subject: Re: [PATCH v3 6/9] mailbox: sun6i-msgbox: Use devm for clock and
 controller registration
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
>
> Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
> retrieve the IRQ with platform_get_irq() and register it with
> devm_request_irq() after initialising mbox->controller and mbox->lock,
> and drop sun6i_msgbox_remove().  Devres LIFO teardown then unregisters
> the controller, frees the IRQ, unmaps MMIO, and disables the clock in
> the proper order.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0=
611
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

> ---
>
> v2 =3D> v3:
>  - Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
>    and drop sun6i_msgbox_remove() as suggested by Chen-Yu Tsai

Paul suggested it, not me. :)

>  - Drop Chen-Yu Tsai's v1 Reviewed-by following the rework

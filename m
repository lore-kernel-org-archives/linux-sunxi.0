Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305437;
	b=Zu5QPEQNjyTDA62KzZvfiZyyDkhsXlt+eX15plZ6jzh1wfkJ/F9pg+KaFkzbg8WwS3Bl
	 224QUYPKN0ADi9TXFNzhzkESWo1+ozXBQuNJ7egK0Evgx7OnD6qFyQeDodZkdQnYd3nZY
	 umWGpOUaw1u4Jb3fVra+r/UF0LowJHH4Yv7discVohJ6RRz+PpRwuZsS8uVX4zWVMSGOE
	 cutf9WtiW/a8zTDnhJeQBF2HQR39hvSRSadyQBx3vSxPPpTrIRwhc4FkdMsMp8IGfCHf7
	 aPsbR0JOejbh2AWZ2GYPDRUjKuTOl+LV+JYY4aLegXUXiiq3dVmoixHqJvfjCBe1sXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305437;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WlRwwOi+PU/2Mbov+Vnj0D6Nbhkf1edHcdP/tfhrLqA=;
	b=R1CYY8xFNp3FgGiN7KlLiYx+Boew6Rl8wn+iYCavlfssM1tx7xBm0VzC5XZFp32oROJd
	 zchG8wlP2VlCZs+Cc+mr/JqIqUjoeVai5/DPxwKTBg7hrTm5zKVY7+rCPN0HrHy+JTr53
	 isCYcZsmSKom0ZvMwMPFY+N6UF5VJGRUIaCwSKwjGRGugB7w00QBLzoIh9HlWG1ZKD8jc
	 DqRop6Jeb/PI8E8UmEaNTxsMpMKN3H5PSAOaYZlDxBI3GwPHECbjLbcWRVyyFNQBcknbl
	 M6/nESryRudOA3if/k/BNxNdaFulJzpfIy9XTRL06r9JLAcEeQN7UctXyEk0dzmeSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQo1a5Nu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDC0606A33A
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 13:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQo1a5Nu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D341F00919
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 13:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305437;
	bh=WlRwwOi+PU/2Mbov+Vnj0D6Nbhkf1edHcdP/tfhrLqA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=WQo1a5NuYyrAujih7kMaRD3oGcoKzoTa13uW52G8+YhKzj0q3knLgnwKFEgzsx7cc
	 n8K8vbM3r/6LTTEIVYFE37JO+NOLwy9mwJsFaNAbZ4P86dVMEZ4AZWf8aLd33B5Izu
	 fPyY81+GPVGXJpqCjMRfOErt6//fe4hPpcu1faMMf5zJEsUm6T8gAF4tQPtkNjSv6Z
	 RflPMvhPRMEcT3paQo7xmSTKh2le5ml6cWWN6iKGBdxOf27abp9aKU0rn05c3PxnRt
	 a5PUKMlyabFJ1ePITFjFpKvkud5Tdw85I5U0z+GNbfJz9+EnwylN2ZwcfPxMLyEVI8
	 /pVDjliGLrEQw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c10dc41270so14796172e87.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 05:43:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVNg65saAEsrT5jHDIAwAUidLZlqeijGR/J3MsIzGjfVcNWLzbgWml7NxPH6qfPBgz2pCnNqs/w56kAQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+MguyiJYiZOoYjOmhUGkmkOwnvLRGzaVFEpU+HU06M6N+cCTS9
	UK5KpShR9TQQZJMK3SKunyC/uYkEvlP4HuVfs7QEW89x0TYRjokpmiDwtZhHj63xuzhTvc2c25p
	aC3+mRm0prj8L7aPsztzYuzuHK8Q0GnE=
X-Received: by 2002:a05:6512:124a:b0:5bf:b603:365d with SMTP id
 2adb3069b0e04-5c1bc7ad56amr13489404e87.10.1796305435522; Thu, 03 Dec 2026
 05:43:55 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <e17ca9554022bed48cc3b0878e7825ccaf7ba6a6.1796286447.git.lee@kernel.org>
In-Reply-To: <e17ca9554022bed48cc3b0878e7825ccaf7ba6a6.1796286447.git.lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:43:42 +0900
X-Gmail-Original-Message-ID: <CAGb2v64fM+huhnPHQVs+Shi2u1nNT4XL0zUYgtKddK8NXQwzfA@mail.gmail.com>
X-Gm-Features: Aa3M54p1V0yVuXnc9aIP7--WHnGAVhiy7pz2_lLpC7qKpJ8wtziT9SNnPa-XiLg
Message-ID: <CAGb2v64fM+huhnPHQVs+Shi2u1nNT4XL0zUYgtKddK8NXQwzfA@mail.gmail.com>
Subject: Re: [PATCH 07/10] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:28=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
>
> Retrieve the IRQ via platform_get_irq() and register it with
> request_irq() after initialising mbox->controller and mbox->lock, then
> explicitly call free_irq() before disabling the clock in both the probe
> error path and sun6i_msgbox_remove().
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0=
611
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

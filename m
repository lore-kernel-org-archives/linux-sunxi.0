Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279972;
	b=OJTceKFLemVAlgXL7NeEFXox8Fo6MPL+bM1L/bkCmvu7FIss9TI3bnvgKypL7tE9heVH
	 8yZYY7NyJdzHbkB7jcZV8DBlK4cxbyayTbRTcSKxLvvJNaW8oEP+g48rNaIlFisl9Yinh
	 da06whJjlUF7m8YFdNWP5W+N/eZ2Wxc7aMcpJOPTGcZw1Ua99jXwT8DYRsg5c8amrwynA
	 Wc3GUQUo6wwRsjBdrViHGlNZ9D5Vw/+hUEjWNw9IoF5hny2oYPl0VblOSt7eeKSpyKjZH
	 PwmanMJ8XbibiK+dGoIYSygI/a0Z36IYbJmSL/qXN/CVdUoOwJkD9R8PJsRwdTQ61sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279972;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	b=bGcTC+O7O2+f+H2usIfWgvzhSrw6hnkwVuiUnFjyoCjdlC9e+ZIw5e0BCMFEpPsIJjHu
	 JrH3t91gPoFPlhhwAatpmSUq+z6wtAOVoHG//pDQ+BTqn771e2u/Xy19uL5cGRdrEmSZU
	 tRApNOZJF1cuaXG8WlgHaGwA1nWaZz6rzqVxpG/4RTYaUez1pvw69d05ApTVD/d9/QKVS
	 DJxF9YGBa8jNtdMOOUJQqGCtMy7ME9W4hjhbW5/yywumC2X9/WOvdTpXDLehyVnG1V4Z4
	 ICEhU7maTSE+T7iPeyDKbyn9ydKg8o2jPZPL02oHhNC5phOAtH3pi/F2O4i63ExDZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD03606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 20:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50641F01568
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 20:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279971;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nKdotlku1naEuSfRo7VTt7UDAmNgUZQdsOlsBimoUHuMrUZa7XWAZA045CpRu0Kts
	 w4mE9nxztfgrRnNFFHPhhJaqPC4xZDW+INWFMngkerYxtfO5cFdUkcTv11KCHqslbE
	 Iqu9JIwSYIHJ2rKYH8GKvwn/pEPDFKv8OLxvyuMwf4hrsqu96U4bYh5ONR5bvextpU
	 jXRtukbnuAM7g0SmX3bCKrv0W8shBP4rodA1x+1wCvaO/yJdAH4fIGwVOy9MlkplAP
	 R+RmXKyGcG9StcMwQNzcgnaZmiBokw0LEYrAfxg3z8AQpzfHvNtQ/JY/cWgVE20x3b
	 h8W63QujIRs3A==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso2632198e87.0
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 12:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEilT8NA3NR6AlKRP9CMg51bmAnRTr5CfErHVXFagOYEo1aTndVQd6cOjNa1m7C/wMK2uwPgurCJftGwg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfcZtyTzH/J1rGIb1KEkXC76Fn2tGRfUWVDx5RTfq0pMaqRnZ3
	1IeFSzpvlRxA1SAJd3Jvln7PZy+CIyPM9TGQVsM8+6zFkHTQhGTWjuSoqBaV7/OxPeE2cjsUg2/
	MYnZU8HraHBsQ/JcGHzCMVTCdMKib5gs=
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr2052237e87.4.1797279970722; Mon, 14 Dec 2026
 12:26:10 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <20261213173918.1574091-1-sashal@kernel.org>
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:25:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
X-Gm-Features: Aa3M54pL6mtZd5kbhpq1xxwhhSwt5JqGtflS5RvFM_qj55bRC36T-EsFWG5Y_rc
Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:39=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                 IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>
> That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
> the IRQ registers end up 0x200 too high. It should be:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                hw_bank * IRQ_MEM_SIZE;

Ooops, fixed it up.

Yours,
Linus Walleij

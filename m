Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998351;
	b=ZXSsMcbVUBgHHrhY3H8SLMEVaH2Jh0OvmUKTNkYbQ7CM1otS3Xoey1XnM0yCkPZxqFnr
	 WWOI0UxOzfU3VrrYmzb1IYqf7+EuL/74Fni984rkRrCWxyREh5p4e620YBvQIz2ECsNcT
	 aqNggujbK63ByANIQUDE6zoLOvSaiXSLahMAP5n+k/tf5fMEhzTGSFdkd6Ox/2gp86N1u
	 UQE1CHnjhkF2pqo2PpXMLZnNxmwA3u2i3WowP98i7FodF9euGoqlLPi9DOwHRlLmTV/MP
	 Y5hOy/DHHR441jeYpL2kNiY282/+iDrvr0AOuw8ORVP1s7aVdh1MeuE0VIBAa5zvhzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998351;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	b=ry3xY+WaLCeeQOlIUy9NPH0TNuT8yRmR9hI+zaiep9EuTHTSrJRhjdqyTPj2VlTCeFrz
	 q5CwjZF3mQmGedKFkgrLmoR/7lTitFp5CP+GllcoSFqLWwm4UAGj7i4JjOMjLROMVFcU0
	 X0/KdpAg0OJ+fPw/X0IBulLtajBANJZ2ikBGyFsU3ytp8wPhCDVYemKWEiYY0XeYucV5Z
	 vMw8FjQ5jLh+cO6H8C4pz+RHfRqtLDVjXgA7eF3isdD87ZqqCuxDoE3yyz9GJo4KBwwIp
	 DExpKch/7hh5hpKxQlV9A4nAS+hKqYq/NLuPvF1b6/alwlx3QpJprNtx2k7HNLx9+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71681606A31C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224BA1F0089B
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998351;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IQASPm7UkJhgY+CRmsEUBiNsMH6ugvTFYOLT8uX2U1kQljjMbxpzQzVOX9DPBVR79
	 MK0OFyXYC6Bs4Q1cTbB/AQGwdCobiJQpTFYlyO2mIzV7aZUxSjOtZawWLcwyEd5xBk
	 LFeawWPeHEaihxGbYDoFrseb8cCLkv2yYP+eFKexehHw9kKvqheIvVjzYlFnaOQGtR
	 zH9rFsE9AujuzzS2pK7Xy/P+NdSQ5hm4axjLUxFI3ygqPLGY+CLDYUj75uDsWHuXBd
	 p4x7ncMuFkl+NYrfu1SkiI3Zbh5riyWY8xkEhrsbp3DS39J+/qn01siB76RiorjmuE
	 KCZ/++J5KPjvA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4398077e87.1
        for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 16:25:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiJhY/64/djehq4xRKWESRwKBPvi19zM2Qku9huwauoQOtpiAuUBighWkCntMTY8IYbEcbqpWYeWyw9g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cCnBImTJUY0HFhJlpqpQgBTEN//7ppvxa0OixhfMF23jzlFQU
	5dhfcoXjBq1G1mRKEOt9vN5/ec0OsjUR/q+XtyRysAI7rAlYEl8liEG5VEsuA4eydyhDgrOULbI
	AM8OqMepEL7brYg0LpfoISEO117lQ6Mo=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee9 with SMTP id
 2adb3069b0e04-5c3282d4f55mr5429579e87.48.1795998349836; Sun, 29 Nov 2026
 16:25:49 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
X-Gm-Features: Aa3M54ozV4kMo1J7VtYrlzDggA1CUr1VdoqjrnoVzCJUDm0WakBPQGzWS0HfFNw
Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip: Convert chained handlers to guard_chained_irq()
To: Peng Fan <peng.fan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>, Eddie James <eajames@linux.ibm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Caleb James DeLisle <cjd@cjdns.fr>, 
	Marc Zyngier <maz@kernel.org>, Miodrag Dinic <miodrag.dinic@mips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Herve Codina <herve.codina@bootlin.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, Anup Patel <anup@brainfault.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, 
	Qin Jian <qinjian@cqplus1.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Nishanth Menon <nm@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Anirudha Sarangi <anirudha.sarangi@amd.com>, 
	Tushar Nimkar <tushar.nimkar@amd.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, 
	linux-aspeed@lists.ozlabs.org, linux-rpi-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, imx@lists.linux.dev, loongarch@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, git@amd.com, linux-arm-msm@vger.kernel.org, 
	Peng Fan <peng.fan@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 4:06=E2=80=AFPM Peng Fan <peng.fan@linux.dev> wrote=
:

> From: Peng Fan <peng.fan@nxp.com>
>
> Use the scope-based guard_chained_irq() helper in all chained handlers
> under drivers/irqchip/ so that chained_irq_exit() is always invoked when
> the handler returns. Handlers that duplicated the exit call on an error
> path or jumped to a common exit label simply return now and rely on the
> guard.
>
> No functional changes.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Nice.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

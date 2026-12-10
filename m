Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906002;
	b=OGK5p96wllM7hVvCMTLw3KKyJhgae32d2a1VtilAcTqYFnUVkpqOwdDjL4Ef+EHzNlPi
	 ge5jRW/RdHjOKYDqR07/NEwjOPH8UBK76H8npSI1EGkPNdojMFtRBg8vEemlIXcleB5KL
	 zGYuCo2fFRhEspvnP+HCvAmhKfuyKdBOynxqjw4iM9XCdwo8EiDxvp6sQ2YSl/UsjrwEt
	 tiDi2/Kc4zTqGwgx+iEgt4jW/f2n5QlA1P3pojOqaFGqQjs+zOrzEUmrXa1TVSafCpFgu
	 rdZZqWcFN1oyZo6LZjeImljpdOv12LK9zoE/w+5Dp+Qkj318072r4ek9zihGbxEAocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906002;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yqp8b1/jqEeixdQ2nqxKP3pIciYEcjx+YBJJW7CALeI=;
	b=fhDrPkaw019dGpmMXiqacc8ySUsg6B8E9rfYBvfX2cKrMapINCvdHGvG9FWuKstps22f
	 wgZLZp6JmKPCy3qjzW1nNZVM4BxR4gs3bglbDSO2jhvX3fHeVgWe2lQO/7MfFpVtYDhRQ
	 mZh5I3pgXGZI2ky2ic0Bbwzb1sNw6IBDlAdobODHahF55phnXv+h7NRECYKuC4saBotjb
	 7WeTlHVE4z4lwo1OGgKeKokJK8FlGOdmlmQyLSPiMTfqGnmhD2oV8pcYqDTMQiysw111Q
	 5EphXbBqi8r06iRNnYeaQjByHTaLeRd3oEzcZLYxuKuG+0k8+tIs7a4re4oGmrcDhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBwUXuB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFAC606A31A
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 12:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBwUXuB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470821F00A06
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 12:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906002;
	bh=Yqp8b1/jqEeixdQ2nqxKP3pIciYEcjx+YBJJW7CALeI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kBwUXuB6Hnyro5pSXApAyvA41RXBCjRGt2p41CYBKeO4zfHC5xFLCLR2rMt9EGhzr
	 +dFtUbDu7kItRRbm+XkN6BrYKnVjIHL5v+c1lLJTIhR01+gHSX10vwcvobS/1CTcNS
	 FcJMzMhp8bhe4VnoSPgoD93koPQNxESrIh5XnkGWCCuHNjY/Y8CVP0/ToS6CQvwaMz
	 s1Gb03FHUsM5t5p8Kj3zEg+eu9RV76xPaluXsSwSVb/43eq7Bt+pZM3LqxN23ZH9G8
	 grfb9GyIhZNV7GtlNhQcGS9RnCRglok8rPbhJT7prbeeCrMpIakdFFdiD/1UETXDe4
	 7rMwWLErYQVFA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso423553e87.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 04:33:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGHjkYlBt0TX9JQdohO8+0X8NjeR829KWe15qoKy+d3sEXQa4xhnl9q0w3cNs5hC6weUQkjn3wleM07ww==@lists.linux.dev
X-Gm-Message-State: AB4q+uExwWHmdruujuE2GyY5Vwz0e6jbecXWMyWBgnGX+P4Gr6neDhId
	T6x4OuJIcPVnbTaYdaSTgZovPHGaBXtUDYVUijWuHXR4pVSYhnIhva7pG0vwgQLPBkZnXRtzmwK
	vwAfReKw8fA8k4N6lOdejWpVFDWoA4xU=
X-Received: by 2002:a05:6512:1395:b0:5c1:4793:bf2e with SMTP id
 2adb3069b0e04-5c3b4bc59f5mr1749166e87.44.1796906001097; Thu, 10 Dec 2026
 04:33:21 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:33:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLk1PskJ+ABqqPQ84Hk9LQwLjH0QLSvQeC84vOgEB=ZrYg@mail.gmail.com>
X-Gm-Features: Aa3M54oVVB6nlyuAtb8oRCy1mqUyPLi3wNDHBCNYuKa-MhuxjpNnSh2dNcnYU58
Message-ID: <CAD++jLk1PskJ+ABqqPQ84Hk9LQwLjH0QLSvQeC84vOgEB=ZrYg@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> The per-bank "vcc-pX" supplies are optional in the device tree: the
> binding documents them, but notes that many boards do not describe them.
> sunxi_pmx_request() uses regulator_get() anyway, so the regulator core
> falls back to a dummy regulator and warns for every bank that has no
> supply:
>
>   sun50i-h616-r-pinctrl 7022000.pinctrl: supply vcc-pl not found, using
>   dummy regulator
>
> The H616 R_PIO is such a controller, and its PL0/PL1 pins drive the
> R_I2C bus, so every H616 board hits the warning during boot.
>
> Use of_regulator_get_optional() instead.  A bank supply that is described
> in the device tree is still acquired and enabled, as it powers the
> physical VCC-Px rail, but one that is absent is skipped without a
> warning.
>
> The OF-only lookup matters here: regulator_get_optional() also falls back
> to a global regulator-name lookup, which could bind a regulator that
> merely shares the name with an absent bank supply and is not the supply
> of this bank.
>
> Skip the free path for a bank that never obtained a supply, so the
> refcount is only decremented when it was incremented.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

v4 patch applied.

Yours,
Linus Walleij

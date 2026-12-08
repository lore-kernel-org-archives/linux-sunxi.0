Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738965;
	b=b7XYwypMLaTumRKdM0WskoC6XukmX5pBxMX/pcKmV3SYPaB+TUjvncs631zcX9YrXzgs
	 Wtj7Dmp+YxwN1LJQ76gEha3h/1OH9yEziqByQ9b3d8Q9KKYzV1SMrRiQG3gY+xpZUJ3nM
	 qDLD+WjY2P72Nk+z9KaUoUtnUwxfwLecIQOb72GL4GJWDSPwTpKCk1xuVUIdt9xT5arC2
	 1P14N6WsXmAhQlORrkJtbCJFTxYLpHH56c96bXvn6uTYdh2Rh1qiYfVEfpP7kGfI7XDwh
	 dlU0dhCTbW8uLxOwaEHG0849UjEw5LDWrFWbimcfSrCdlRivi93PbrKtprhVxoQABCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LAWLsXZX6t2QLIprTY0SWZFVTfoRvQ1gmMxhkx3cafA=;
	b=2/DmdM4PmzglvruFsOdo/x4h3Rx5+2CQIg0FiZFo6ylVWLcFwjJboYu2fwkWx2BgGbz6
	 h1NydiEoPOEF/7QzVAPBFe7QqEJ6skgeQOuLOaSQcGv073rKyR6RHwpEoSC1sN849AZTN
	 EMSD+vZCj17jV2PpeiS4iwubpmJrxq9SGqBUkXZ4LRhiJQxuhpDuyz4wDsvZq7NJ16c3Y
	 hyXx0ewGxh/SKq0sq5XU7zKcnuX7XS1viXWNHa2A1beo08J+FMjl3QbZXa6gcOEoPnRCl
	 e8KFmraqpSM4NgPhH1Re3crQ/FQ8jfNZOtDse0B4Y7r8BJ5fywsxQgre6Zf8+IQD1iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WIzdbJv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC4A606A693
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 14:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIzdbJv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39931F00A07;
	Tue,  8 Dec 2026 14:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738965;
	bh=LAWLsXZX6t2QLIprTY0SWZFVTfoRvQ1gmMxhkx3cafA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIzdbJv/EcUThmnQKYWq7kZOOr2IyK3gJKawTdpRmGX8Fv8ExyIo2XBMXu26nVc95
	 BPQ/hwq6AY4gXNI9HRZN7YKaLG7jhSx8OO4q6kQfQdRX7eyxSdYHQOYaUKm70G2xXs
	 jE1KoZFoAArclMqxPLobHRtCU69opE26oPEnSkncBdJwoIuReFgVFjWdOqTKaL4+I2
	 iY8DA/rNf3tOrUEDNKnax/pK25pxz8KpPAZKH9uVPOce4KN4aJ92LnNpCZv2IzOOjF
	 WkZ4PhZ+nzoTRz4rR4WMDrY7OXod5Yzm8XPYVfvzXPji/yGiu2VSPchNAU+NR9dN0W
	 jG8m29x2DTYKw==
Message-ID: <sashiko-outbox-256709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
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
Date: Tue, 08 Dec 2026 14:09:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: sun4i-usb: missing Fixes trailers on bug-fix commit
--

commit 4f32bf4c1161c8ef720d687a03b8d07523e30ee6
Author: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

> phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
>
> sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
> forces the session end, sets the PMU passby bits and re-routes PHY0,
> and doesn't check phy0_init again. phy_exit() takes the same mutex and
> can finish in that window: the work then writes PMU and OTG routing
> registers of a PHY that was already shut down, and sets the passby bits
> sun4i_usb_phy_exit() has just cleared.
>
> Do those accesses under the mutex and only while phy0_init is still
> set. The extcon notifications stay outside the lock as before. A
> work that was already running when PHY0 is exited and initialised
> again may still apply one sample taken before the exit, as it did
> before. The run that init queues samples again and corrects it.
>
> This race was found by code inspection while reviewing the PHY0
> clock lifetime. It has not been reproduced on hardware. The change
> was checked with an interleaving model and a W=3D1 build.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

[Severity: Low]
This fixes a concurrency bug in sun4i_usb_phy0_id_vbus_det_scan() across
three post-extcon PHY0 register accesses.  Should this include Fixes
trailers for the introducing commits?

  Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with broken V=
usb-detection")
  Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch PHY0 r=
oute to MUSB/HCI")
  Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby fo=
r peripheral mode")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208135332.2032=
644-1-vinicius.eduardo.pedrosa@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756320;
	b=wKtoIhg9sxRwkV24DxPQZ1Tvc2xPrE0NwLKxg9/OYfrmVEu1LpbfqMPopbZNi5nHfFM+
	 Obb0Su4cnw464QKHQNudE0JpTQfjPZDd6GeZ7mcliGt/rX1LMEmQ4Bsp6Qk6oA3qv6SRO
	 u9qM/GaP7R8Non2M/tNfnRJrVXv/t1+WaC377ltB2a1oTlLJSXTRElBDQtd7mJTIr5iJ6
	 XSMqpD7H44YjTOHZqyRsdQCCtgRmynQ4s2S1Ml6kweO5wiKsArsMuDlsnBYKOktylAR3g
	 VOFpJ/HJA9KKno3QKfj9ZRRDSs1GxvhypyO9UUUh2KtjF9ffRevFmbdktS7nzkcKh1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756320;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jAz9JbqkW4siQqONztIDqnFYIrXHVTWUWr7lWevplcE=;
	b=SMjl7M9GG1WnZp1bSFrjIKojgQiuVd9H9LNBsriSBwBFvSomKfLeByDJDM93tpSiDOPU
	 By4v/Mrx+6ivlngwmFf9fGrHmnpgbB+hdCYsTsj7QeJKzkxBGuCMfwHGf8sTp2qBS5OxZ
	 Tv/DJ5an48OKSCHX/SVAen+Mq1s3xk5JHhQIm3mZfmH8Nd1yxQOuEih4RLQHGH9ao5YaI
	 8h31gidOSQNqoMbCMqqvSyKgIiZmkdxwUQPJ1OSoZ2RNeEaZIY32NoIkHMfeeshefJ8mC
	 G/sIs6E8b9C7IzKDenvLSmxM7dH/hnUNJUdTr9iaqUw7QHqcNCzUBGmuHsI/ASKJsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNG0sMJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01F0606A31D;
	Tue,  8 Dec 2026 18:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNG0sMJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC031F0092B;
	Tue,  8 Dec 2026 18:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756319;
	bh=jAz9JbqkW4siQqONztIDqnFYIrXHVTWUWr7lWevplcE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nNG0sMJhNc9Y8pRBPWf/QRFeC093dUYaxImKPr0/rRcUaUZKAGn84iqCC2GE9/N2F
	 MswcEUgcakj7u0+U/gudvNT56/1z7lJClTN/h4EFzPdD8h7BCaelmszNlRqWtXXDaV
	 F0uEp9F1DbMxU76ocWx2zUhNc//GN3NEz3Y3oeYn4xSLsbGUVftmzbYEBJP+V8rqJy
	 ikmNwei46xKKL9PuSLpYSLUgikumy/xgdENnMtRLc2mUv1uvssHruYH1TrISjs8MJB
	 pK2DAEk3Mf0VQsVWV8zmnRK/py2qW/EszIpCoAO2ztrXuMWrtAyrpFByOE8NahrMfg
	 vHQscRynsn6wg==
Date: Tue, 8 Dec 2026 18:58:34 +0000
From: Lee Jones <lee@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Hans de Goede <hansg@kernel.org>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev, linux-sunxi@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC support
Message-ID: <20261208185834.GZ12361@kernel.org>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>

> Andre Przywara (3):
>       dt-bindings: mfd: x-powers,axp152: Document AXP318W
>       mfd: axp20x: Add support for AXP318W PMIC
>       regulator: axp20x: add support for the AXP318W
> 
> Jerome Brunet (2):
>       mfd: axp20x: Constify axp313 and axp717 cells
>       mfd: axp20x-i2c: Fix i2c instantiation
> 
>  .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +-
>  drivers/mfd/axp20x-i2c.c                           |  26 +-
>  drivers/mfd/axp20x-rsb.c                           |   1 +
>  drivers/mfd/axp20x.c                               |  93 +++++-
>  drivers/regulator/axp20x-regulator.c               | 319 ++++++++++++++++++++-
>  include/linux/mfd/axp20x.h                         | 148 +++++++++-
>  6 files changed, 590 insertions(+), 26 deletions(-)
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next

That is an odd choice

> change-id: 20260710-axp318-regulator-43545ce3261f

The Regulator patch didn't apply, so I created an IB with the others.

PR to follow,

Note to self: ib-mfd-regulator-7.5

-- 
Lee Jones

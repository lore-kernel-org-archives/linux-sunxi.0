Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538987;
	b=xaZvAFjvL7o5gJycP5oEzkTkcEd5OGpVUqcTkHIlXZ/LB+DuphOFz+EGfdFMtzLqgC0w
	 sw6PeiRNOzQyZC5yJjPC17cmIOd+LrkbH5Mo8b/TSdvurkUxZDRFCz2ZIMAA6hrOdgbMq
	 kjO7HrZ6E6E/mHfN8aJB9KX7AX+Ep/+6+kg126S611AwBE0lLTUSplaUKvIw2ECapizCi
	 xWxZaGw7mshsw1bHDAe1jx67Eq48YwzBQI18foRB05fnmDrFTANfnCFIJVHiKpaizS4s8
	 v9YCFCd680ulwo+EA82HdccNutn8Pf+fChQIiiou5WRbQO7YS6PyMfXlx3b4rpRLcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GBgrxP3PnSGfMXeh6pr8la7Duqfxlh5OgSuKJhdFZIA=;
	b=BEJyhAhUcfWboScLfgO0ZTxNJ9osW73yrXpl9BzzzhgktLQIz0u4x2mPZldPosKTvkBh
	 qFfA0i4rOlzHkhfRiLP5X/tJTHoLPjZ+W7DEUZYQsBP67TxnH/mXZGL0VS2QDpbySummx
	 bAgNv0BkOBOVddnjEtmIgyPe/e+FHkC8vThMv+CYXLaJDOnrIqG6ZJxE2E90iTbhcK/J+
	 buILKs/DKsF1aWY0mv+fZpoBTKARtnsmJR6UIlKJZhIlBD4EzyHiNUwDCuj8oaBYC6R1R
	 36IoqD3iEFCQWF7y1SaG61360AY0q1TIK9b7ChU1lXcU+pl16PoqCAJl2+Kb7QtX2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io+jS1Ic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A5F606A31D;
	Thu, 17 Dec 2026 20:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io+jS1Ic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693711F000D9;
	Thu, 17 Dec 2026 20:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538986;
	bh=GBgrxP3PnSGfMXeh6pr8la7Duqfxlh5OgSuKJhdFZIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Io+jS1IcZBv4BX85b1qWDh248PGHdecnJzxuC02J9zBDm7PEigIlz9rMiqRA6q7ph
	 pv/v0uWoIU7hardl5K9vk7877ASiJCvZy6yytWnORbv8gvLALqvWktreVRSFBbUml5
	 IWs9OYVQP89e4CKOcXspKanU/cAb5klVez1bjOVqV2jtsuYNKYQxYULYv6BIA69w7z
	 OypZdcRHoLewI71JfgkUmwjiWABZa/cI2oJcpo/myZPBHlafICbKOtgCZrJgIYjcZ4
	 Be8e5+5If9Qkt2lpb7HduilIqauWYPHwdrjV75leDgnYR3TTsstBphd2H7zJHRvocG
	 a2rGYgRd4UPuw==
Message-ID: <sashiko-outbox-276177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] arm64: dts: allwinner: sun60i-a733: add dma support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-a733-dma-spi-v1-1-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-1-6c4db198b44e@baylibre.com>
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
Date: Thu, 17 Dec 2026 20:23:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: allwinner: a733 dma-requests exceeds 6-bit DRQ max
  in sun6i-dma
--

commit 15c5c7821aac3ae2cb9fe5007684c1c935f73b3f
Author: Jerome Brunet <jbrunet@baylibre.com>

arm64: dts: allwinner: sun60i-a733: add dma support

This commit adds the main DMA controller node to the Allwinner A733
devicetree and wires up the DMA request lines for the UART and I2C
controllers.

> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index e2222379765c6..108eb31031095 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi

[ ... ]

> @@ -546,6 +586,18 @@ mmc2: mmc@4022000 {
>  			status =3D "disabled";
>  		};
> =20
> +		dma: dma-controller@4601000 {
> +			compatible =3D "allwinner,sun60i-a733-dma";
> +			reg =3D <0x04601000 0x2000>;
> +			interrupts =3D <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH 0>;
> +			clocks =3D <&ccu CLK_BUS_DMA0>, <&ccu CLK_MBUS_DMA0>;
> +			clock-names =3D "bus", "mbus";
> +			dma-channels =3D <16>;
> +			dma-requests =3D <64>;
> +			resets =3D <&ccu RST_BUS_DMA0>;
> +			#dma-cells =3D <1>;
> +		};

[Severity: Low]
Should dma-requests be at most 63 rather than 64?

drivers/dma/sun6i-dma.c treats dma-requests as the inclusive highest
0-based DRQ port ID: sun6i_dma_probe() stores it in sdc->max_request and
allocates 2 * (max_request + 1) virtual channels, while
sun6i_dma_of_xlate() checks port > sdev->max_request.

Because sun6i_set_drq_h6() masks DRQs with DMA_CHAN_MAX_DRQ_H6 (0x3f),
port 64 passes translation and is silently truncated to DRQ 0 (SRAM).
It also allocates 2 extra virtual channels (130 instead of at most 128)
that sun6i_dma_tasklet() scans on each DMA interrupt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-a733-dma-s=
pi-v1-0-6c4db198b44e@baylibre.com?part=3D1

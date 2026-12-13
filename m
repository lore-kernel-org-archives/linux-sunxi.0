Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154395;
	b=meQai6A7hL9j2SaCKveHKdkUFUtQAXxHXI/51xVC+p/6d2rez1KL54klvdfyruP5fhpr
	 BjN4doyFTVylRGY2MclBJoKJoF48oO9Nx7494hWDX0k/zE8V4vs7DzM8g3DNa8FQwTnA/
	 zoPugJPnASo4NeuCi9RJntEs0Wyl/Az6IODFg3Y/asHKRR0EIQY2JrX+rS8fqfRBYeYwS
	 +qGu7LEiD9LCXPgZL22cyZ5RSuF59oNWDv0k2bLaDPLxLIeWAgFj7OkCOCYiGNiQ1orr+
	 yGWPL3ILPb+Q5aXw0Ts+oHO4+9e/NCaYVL7ilgpH/E0i8p7ipp2csyrJHMOjTdWX+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154395;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=IdK948JNX6O6SwNlmysipQ2vgEUApSbdTMR5IOqfjbw=;
	b=YKrkiCPQsenP/IZcdWDp7aaY32spRBN9uGY7KqYcDN9amWtkEVdt9tdxyTrkmNcMBiCT
	 MBsy4Rv8WHoEB4mkIvkAIs9y/Mr+s9SWU2qYnsuAMBkiKjHN1z20ug5Swl1Vr9cK5QlDq
	 zQl7Hj7M6IgzjShWlSlzYtgxP8MFkVqaRq5ZJ7Dgoz2BxXL9TtprjVb9ezNpbwOUAxVAV
	 qdoavrRI+uPgzvSX3cfXTJjDjeWuqx2hg5tE6aD/XMixhUZYti5vVs58DfWXLF40HQN2i
	 77LqPfowsffeJPP2ehHxJ/Kkdo5+Ug1rgtAqHOijSBUJ58p8qXDGPZZEVCUHFqmigzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmw13EjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E58606A32D;
	Sun, 13 Dec 2026 09:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmw13EjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD8E1F01562;
	Sun, 13 Dec 2026 09:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154395;
	bh=IdK948JNX6O6SwNlmysipQ2vgEUApSbdTMR5IOqfjbw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kmw13EjPBt4+NIRNxyhFMwAR56hKkovNGCf9fLRgoYQch//E+XjvmBNL2AVX7AWyu
	 gHIqSlDaIwcva1DhVXfisagrOTVx7IIr8IPhUDvDSkiCrN3t1aL/8FsmuG49KDp/za
	 BwmiopiSRSpEWRECuO1yNjp31C/6XtGxxStSeyzll9T8JZlJKyTqP7IG36rRQhIXpj
	 P5Nc+jRqTm9CeeznTd0g+0+EpCukeftHspKRMQkWRGLxv4rXKdjVKnMHUwxhICSALc
	 k8ARvW6+epkuqrN74lgCbFrJieVvCsBJjepbEu934FuRfnvXb/7DRgfw3enSrI/eO2
	 ZwJpeflHW1SNw==
From: Chen-Yu Tsai <wens@kernel.org>
To: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
 Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Cristian Filipescu <filipescu.cristian@gmail.com>, 
 Norman Herms <dockseed@proton.me>, Daniel Golle <daniel@makrotopia.org>, 
 Alastair D'Silva <alastair@d-silva.org>
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie
 A7 support
Message-Id: <179715439119.448095.3496145853804964874.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:33:11 +0800
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2

On Thu, 03 Dec 2026 11:24:50 -0500, Enzo Adriano wrote:
> Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
> A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
> VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.
> 
> Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
> V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/5] dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
      https://git.kernel.org/sunxi/linux/c/0c98115d5393
[2/5] arm64: dts: allwinner: add A733 SoC description
      https://git.kernel.org/sunxi/linux/c/87267954416b
[3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
      https://git.kernel.org/sunxi/linux/c/fcb1d7216142
[4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
      https://git.kernel.org/sunxi/linux/c/bfe1c1a87372
[5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
      https://git.kernel.org/sunxi/linux/c/05186677bce8

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


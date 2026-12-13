Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154379;
	b=vUCHJo19YyKi+y+XPXGOxJsQ6S7WX1+GsiRBEUD66ESMY5qNVhecroUPQEDWb9sforfc
	 LhiTeVnNhPCXixld2TbYPx56S+aGWa3ws1cJ2MnsiNKcyaOHSqghqZNFYvNm21XH1h2PP
	 uSQY9h0jgJ3uJY9Q0qRVO1Il1sBIJl/igSdF1SCBFxjSMF31UIQIpwYsTJYCF5RdB/eCC
	 7n7JK+HT9JL3z024I5wMPJzVc73j6rynyWeZudkCY6dmhvGkjzz+jNF+3If4dHFR5iXX4
	 Jjc5aJQhpQcqoJpYeUBArCIBjwrwgJZaWyr3SFYq0Ap8sYFRQrPbkMk/gPXzrqNtO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154379;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UwbgLvrwUd9fLt27cIgj8XRLb4nuQud45BfxlAbdu+c=;
	b=1Zdti7T4HmgfqDq0M9Cs/gmfjaBZDG9EidpT+ZKgklShQTmwKG2L8ZRFlSbYAXPUH6+/
	 1E5pdf+LNDxH6zy5j0/uVEU3MRz+yldVBCXXTvzh/pMM/ALJG4QAmwPlUy3g4DiF2XjY6
	 H6pkHgORXapPUnYhPPvq2FP1LodG/14zE4lSiQo7te70Mh9f1ewmwv6bAoUorSdU1DbO+
	 qqPWRLEUcHLrVscEQHf3sQeoZ8A0AdAJyUXHTNZ75lU5clNf69JfSnfL8w+ofzgNlzW3K
	 HK67636UrzaFvpL6FYxQY+gAlyE6seurN3weMecfv/gTtttA3wnDjQuJOC6FXmT1cMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu0ZP+SR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3462606A31D;
	Sun, 13 Dec 2026 09:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu0ZP+SR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579861F01562;
	Sun, 13 Dec 2026 09:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154379;
	bh=UwbgLvrwUd9fLt27cIgj8XRLb4nuQud45BfxlAbdu+c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Pu0ZP+SRdrRyDuJDDykUQ4Y0bsvR8AHX8gt2jlTwnmKGyr/upNhz4X+R47gk1bhIj
	 FiHK8tiOCofbZ4dLHFbsy2aPf9yM1r7JtxnjJp7BNgWBJGRlP0Ow9DhF/DSi5m7kOX
	 O2e6lPAKqAtW1UGNZC9Y6cIhMH09uMoKdWAej+9sbEnXuuHzkYOirPgHs6MjPJltv2
	 rv071hylrgBodz9NEuPnh2CRRWUcDF5HwpExi8K0rNmlQt1wKgMmtrREjytqbomugB
	 UmutdMsKSYGsyycEKANiWK81e3ZeGZWxXCxbuA5Bf6hqScgrpZ4tlB5AcCdiWV47Mt
	 2nhv+Ul0eqBJw==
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
 Lukas Schmid <lukas.schmid@netcube.li>
In-Reply-To: <cover.1795034153.git.enzo.adriano.code@gmail.com>
References: <cover.1795034153.git.enzo.adriano.code@gmail.com>
Subject: Re: [PATCH v4 0/3] arm64: dts: allwinner: add A733/Cubie A7S
 support
Message-Id: <179715437611.448095.17599463821507333509.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:32:56 +0800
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

On Thu, 19 Nov 2026 13:09:12 -0500, Enzo Adriano wrote:
> This series adds the initial Allwinner A733 and Radxa Cubie A7S device
> trees for UART0, the AXP318W PMIC and 3.3 V microSD.
> 
> Base: sunxi/for-next (03b3355ed7a39b4416f0d0a39061479b1aa13196).
> Previous posting (v3):
> https://lore.kernel.org/r/cover.1794227241.git.enzo.adriano.code@gmail.com
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/3] dt-bindings: arm: sunxi: document Radxa Cubie A7S
      (no commit info)
[2/3] arm64: dts: allwinner: add A733 SoC description
      https://git.kernel.org/sunxi/linux/c/87267954416b
[3/3] arm64: dts: allwinner: add Radxa Cubie A7S board
      https://git.kernel.org/sunxi/linux/c/fcb1d7216142

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


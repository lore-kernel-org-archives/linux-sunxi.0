Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154383;
	b=wIpYM2h/V/eyLcfxByCJEXoHPOojhTUABPy7ggW+KQdkR/vIwjw6Xh/kLbViL4KFId4Q
	 CkEguhdeXwTGmVDCMRDbw5dKrqT7EuO4NAZiQ84TltMPFVEA0a6o41Dh4dnYfx0LywFWa
	 AArjfbdJI/AYaDR86Sa6hMyFNUeE9DFPp0Ncm+iK/xHZdDtm069+FUo1FKptaqkpVBMMs
	 mz70Y+qyl+nNTcs1AauIJEcg7sBCP93saVgE73TqmxEZhVmzxSkQBaBxVRxMkOgqzi+jC
	 zOZnjd/EiJFL34OlmW5A9HVI2Kl3bbW9W4USxSkyCK2JF6bDp/bko4GidD/FImJIuBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154383;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=yJF6VPhF+d8I8bJW4DETvNoRCnq495UgCqU2PIos6mU=;
	b=X5EWBN7SeAEeXvFeLGiFU4UHkp0KSwD+DH2d6I3DLFSWf9IB5y4AGRfZNCw3p02EGC0x
	 wF8JqbszVgtJi9hQ1o2kM/wXd5oINQkU0xDLIfwiOOyPT201CNtsAlbYt3J5cDx6MqoNT
	 aJNoj3JjhNphbsocDvabOCenzLeTx2rZdZ603nmKfZvIcEAGkV8FqMO/+lVffb1md/qKz
	 WUZwMgiiQ28xMsQCNo5qg6B1iBzgap9aJVzExYvzfH+0sb7qCSy4o0nFKiH/4pYXRxrck
	 4cKmmkV19xhJCyQlKvPROBDMqlBcs8S2KK5ceNQq+2RmXU1Tm2TSxqg0XCdQveb1e4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDcNfwBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875E0606A329;
	Sun, 13 Dec 2026 09:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDcNfwBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F7C1F01562;
	Sun, 13 Dec 2026 09:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154383;
	bh=yJF6VPhF+d8I8bJW4DETvNoRCnq495UgCqU2PIos6mU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XDcNfwBNGCT6q40tSsc1Nbm+FJeRdgr7hBWGLpothcOl+l4DVr17eiti7TtsBQVXt
	 MlCz1h3EcDDZHs3uIebsQqHzdYn+HgOZs6+ZG/gi2HVoQKif3gf6DXDqgIXNCxduK6
	 FhFlGWHTTRl7rfMSVc8CnxVYrZt1TL2Nqi4XZ5gN1sjlqLFaKEs2MnWv81IjeVqIdT
	 qvIa3IVycrYpfcTHE2etRO8MvFcT9LZiwkkVOSvrXwpki7JWalww8wCJLjyOkQ+x15
	 0gAf0JL7RkDeIk9lKfuUMnokEq6OUUOJf+gF5LNXlzzifWP/2quoRFZbxNSC9VKaKa
	 M6vkCyNDYVirA==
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
In-Reply-To: <20261121-a733-cubie-a7s-dt-v5-0@gmail.com>
References: <20261121-a733-cubie-a7s-dt-v5-0@gmail.com>
Subject: Re: [PATCH v5 0/3] arm64: dts: allwinner: add A733/Cubie A7S
 support
Message-Id: <179715437983.448095.3395221402258328986.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:32:59 +0800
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

On Mon, 23 Nov 2026 12:42:18 -0500, Enzo Adriano wrote:
> Add initial Allwinner A733 and Radxa Cubie A7S device trees for the
> console, PMIC, microSD, LEDs and EEPROM. The Cubie A7A compatible is
> for Andre Przywara's forthcoming DTS:
> https://lore.kernel.org/r/20261122004008.0ee8e16d@ryzen.lan
> 
> Base: sunxi/for-next (2ba07dfcd45bb6ec414e68213620490548fd5aec).
> Previous version:
> https://lore.kernel.org/r/cover.1795034153.git.enzo.adriano.code@gmail.com
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/3] dt-bindings: arm: sunxi: document Radxa Cubie A7A and A7S
      (no commit info)
[2/3] arm64: dts: allwinner: add A733 SoC description
      https://git.kernel.org/sunxi/linux/c/87267954416b
[3/3] arm64: dts: allwinner: add Radxa Cubie A7S board
      https://git.kernel.org/sunxi/linux/c/fcb1d7216142

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


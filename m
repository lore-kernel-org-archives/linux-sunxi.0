Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154387;
	b=VGrmyHEKUh9SaZ4UgND3gGZFS610NeNoYTyP15ddufe2Ybq5wOuh84BueOjybWRRz7A9
	 gllqF2e51hlnFQpfg62yh6qF3AWq9dHO550ha2USDOzaCvVig4zOvZwg4vrH2+tVl3Oku
	 Qaz07nsAp5QFuiWcIKlyJTi85MIML07+EaSdCq7QsVhFwhi1IBS/l834xdPTWvlm4wyr3
	 52UzQB9iKuPxwndZjIxWqfAV+7u4Xlq2w+hMZ79/oiWbdoRUE63kkJL573bfl8I23my/i
	 2gR2n3QGnoxCPRtgc0T5+/IDDlt/kBQFTSX/1ghJruvvkbzpEXGuM+SCrj4Ib0K0vAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154387;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6UGs8TMHwYKiVB6WshQQIZmaSHOxJtEsTJd/8/0DuQ8=;
	b=dXlug/TG6SyazWb10Yp1bukN7W8s9pxugcVa0Hq+QJwmvjFjRRbStErWFfFMyB6nezHi
	 7D6oLTrlaaCFQ5dPkJTYz5kJjOq0FaMOvIpSV6ujSjjYPl4CIxDX3WDyYseQPNiBdHq4V
	 MwM7brvtRQIE8MrO88hSc56nCIjcBuYOZuYHMwqi3CHCeESXTWVMI22VtDcGEe2qiEjhp
	 lYD4Qp42Qf/92XKnFUJRUetaXuwtQA8uUfwE8htxguocG9zz7GCTrlLiyBXYYdWbp3Ixk
	 o3jJ73/nhiUNVGRmxqf5ZTahhI9y/FkbY+APKZ01uTnjqAuBfRPE/AeL6j9mt8za6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgoKLqPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4C1606A32D;
	Sun, 13 Dec 2026 09:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgoKLqPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97541F01566;
	Sun, 13 Dec 2026 09:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154387;
	bh=6UGs8TMHwYKiVB6WshQQIZmaSHOxJtEsTJd/8/0DuQ8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LgoKLqPmisTQK5NWZTjt76Sh7bmIkhfoQWpkGxIjPYG0/8pAydA3ipC3t1KNtMeLW
	 +AaTgDNP55JePB4mI2Wryn+9Td9vxlOFlgr7auMkdgCu5wrRhDjGQXdn9yOuTyN7xq
	 3rdVKwUC44ejzFolrCGWbrNkogRA1XMbAb98Lxmm6si047ugTUH/hcBOTsKj1xMugW
	 Sc+BzactKaRcuqqth5kHl5Rxm6I2vZR/ArTR8z4qvxiejF6qZZcA9vJDu5IOqeqyKe
	 ESBgkiTn3Ade9si7rEjsAxBg2ix6+fRpaUEaStet+Oj3cImQ9pQ/Zk3D6+VaNdHJXX
	 ZaFOohB0GzX/A==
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
 Norman Herms <dockseed@proton.me>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
Subject: Re: [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie
 A7 support
Message-Id: <179715438357.448095.14825350320665827464.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:33:03 +0800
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

On Thu, 26 Nov 2026 15:35:26 -0500, Enzo Adriano wrote:
> Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
> A7S and A7Z support. V6 adds the tested A7A and A7Z board descriptions
> and their shared pin and binding updates. The A7S ELDO1 voltage range
> remains open pending Chen-Yu's answer on LPDDR5 VDD2L.
> 
> Base: sunxi/for-next (abcb290978fbfddb56fc77171918dd8b8ef3e81b).
> V5: https://lore.kernel.org/r/20261121-a733-cubie-a7s-dt-v5-0@gmail.com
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925905;
	b=UBc43sb/kbMZbYT+bXD+h+FfK0xN1hnDAq8Ltc+3ANKwsen9ORSnzjES2jgKWmjRa9qO
	 MDqlYqGeEnFzvadbIA2rw35WiO2jrOaY0hMnolwybzDYG02AkUlSxV+LYngXofdUE4eHH
	 8Ve+V8TTBSBlw+pL7ObDqEFvsjUiAbnzhCajFfR2TQmiqIAcJ5Spa1/7Jp139FDjh1I0I
	 LNgzI4hddokYrPYdDNgNQKZGIxQDSKzxzw+nvWTOxSEetLxKpiErTaWo1jyhW+QXm06+K
	 nAebPXlzjBnto07pPDuxeZ3WFAftMqUIIykUkgrPbsDyv7mN0QD5gVSNJytzZqBU6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925905;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uy/WPCJet7GBvzquWgW+JGBZepCdy53jtO3assOJxjI=;
	b=ed3FDszifvwv+ZqRlOkpriAfwxyhaDB2zaGRCX6lfSMmY2HqIsuY/MPbVrb6+K6n8eyo
	 wNcD+6Jf/Y2XgBNeKAWipRsS67UCy8XeGzba32m6eJRciio94lF9RgSL0H9uN3UMYLZYa
	 Dbofb3tVlu9uDRLtulgYc43MN/i/2lFfiUAs858svYcK3/0x2PF5tMc09dbt3llEa0zC7
	 ovWhJ3VUGM4GHDXT4QK9llDf8rKZ85XY7SPcH29rm2DJovK1jWwBcIv2LAh+WG73yiUjQ
	 iWE2dND4FIcDqOYeY045K2HF5K1GXJY1iP8bBF1p5RWCkrqGLgCSeq5oTANbGSophtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvBbyptG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E1D606A325
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvBbyptG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246891F00936
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925905;
	bh=uy/WPCJet7GBvzquWgW+JGBZepCdy53jtO3assOJxjI=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=jvBbyptGRl1HstNV6jcXa22REs2fBJHNcPUdqoyrEUCu2DmiwUT2muFVoOlw0utYf
	 ezED1zUmLSXSdofkHfdd7FALqxjn7jabtu1/78my97n4WRpwHCeRg8J713I52v/o5Z
	 7xbw/cd4OVCkl2RP6KKw5+RpHSToSE6EIt3V5dmM8+4wAt3lkCvpwmDOAvg6yAIGiQ
	 shkdktMzPX47GHRDpUJHkB5WR3YS9UZeDLvZVu4JFWkegudMjdHWkz0zrkmFde7HxP
	 JoPLIVXfOkPEtxpXikR8sRMDkJlPXtRY4GKIYvVbS54CymwZm7UFOszBw2mcWmIZiG
	 f6ttcoaxgjHOQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so2079517e87.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:05:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEh96LCHHWZ6mN+uH5aFN6/VBfTe07PChrJUctrA9H1mk98y5Eh2fSz41tEQZCJG12nsQZHu2zwlMYZ2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uH7KDPHgSXUPj7pB79PbYr3Jtp7pZpdGI9VHgNn2X9ku2eRGyk5
	BS3fCLJGYEhDh8P9BCTjqycKRUsP5qwW5FMireWMYG2fFpe4Jz8/77p1Fc3gc+UFCnN/7W539Hu
	HI61/MGdyMiH0P+/37JIVaFWJFS0AGv4=
X-Received: by 2002:a05:6512:1310:b0:5b8:9ee1:10fd with SMTP id
 2adb3069b0e04-5c50558f275mr2638e87.32.1796925903449; Thu, 10 Dec 2026
 10:05:03 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <axrpHmIsFjcbXagX@home.wens.tw>
In-Reply-To: <axrpHmIsFjcbXagX@home.wens.tw>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 11 Dec 2026 02:04:49 +0800
X-Gmail-Original-Message-ID: <CAGb2v64iCS1X76SHsUOVM27QrAjoEz4kxb_05LkaJSyoPiuTyA@mail.gmail.com>
X-Gm-Features: Aa3M54rJWGl9FpFAoyWhm8Eoc1sz_LUdhEtk8wrONvb3H3JfzHZ-BsbcyC9KcnY
Message-ID: <CAGb2v64iCS1X76SHsUOVM27QrAjoEz4kxb_05LkaJSyoPiuTyA@mail.gmail.com>
Subject: Re: [GIT PULL 2/2] Allwinner device tree changes for 7.5
To: soc@kernel.org
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:02=E2=80=AFAM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/su=
nxi-dt-for-7.5
>
> for you to fetch changes up to 36f8ec4c77f60c9303e96a8063d55ac467697648:
>
>   arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LT=
S (2026-12-11 01:30:46 +0800)

Forgot to mention that we might get a second PR containing the initial
bits for the new(-ish) A733 SoC. This is the first 64-bit SoC with big
cores from Allwinner to get support on mainline Linux.

We're still waiting for a pinctrl DT binding fix to land (for v7.4).


ChenYu

> ----------------------------------------------------------------
> Allwinner Device Tree Changes for 7.5
>
> This cycle sees some SoCs gain DVFS and thermal throttling, and finally
> the inclusion of the AC200 companion chip co-packaged in the H6 SoC. We
> also have a new board supported: the Orange Pi 3 LTS, which is a respin
> of the original Orange Pi 3. Orange Pi H6 boards then had their common
> parts pulled into a common .dtsi file. The same factoring happened for
> the Orange Pi Zero Plus2 as well. On the older side of things, the old
> A33 SoC finally had its Cortex-A7 PMU enabled.
>
> The rest are some minor additions or fixes to existing boards.
>
> SoC additions and fixes:
> - A33: add Cortex-A7 PMU node
> - A100/A133: add CPU thermal trips and cooling maps
> - H6: add co-packaged AC200 companion chip (I2C3, PWM1 clock, RMII
>   pinmux, SID calibration) and include the GPU OPP table on all
>   remaining H6 boards
> - H616: add CPU cooling map, GPU OPP table, GPU thermal throttling, and
>   cover the audio codec RAMP register
> - A523: drop redundant status =3D "okay" properties
>
> Board additions, cleanups, and fixes:
> - Enable AC200 Ethernet on Tanix TX6/TX6 mini and TaiQiCat A01
> - Enable CPU frequency scaling on Orange Pi H6 boards and clean up the
>   shared sun50i-h6-orangepi.dtsi across One Plus, Lite 2, 3, and 3 LTS
>   (converting Orange Pi 3 to share it, fixing VCC-PG, and moving
>   board-specific regulators and common properties)
> - Orange Pi Zero Plus2 (H3 and H5): share common board .dtsi, disable
>   unused USB hosts, and add AP6212 LPO clock and Bluetooth support
> - Orange Pi Zero2/Zero3: fix Ethernet RX delay and SPI NOR supply, and
>   enable dual-line SPI NOR reads
> - YuzukiHD Chameleon: enable GPU
> - Miscellaneous fixes: A133 ethernet0 aliases (HelperBoard, Liontron
>   H-A133L), A64-OLinuXino phy-mode, Anbernic RG35XX RTL8821CS suspend
>   power, Banana Pi M2 Ultra eMMC clock limit, NanoPi NEO Air Wi-Fi LPO
>   clock, and Orange Pi 4A PHY enable delay
>
> New board:
> - Orange Pi 3 LTS (H6)
>
> ----------------------------------------------------------------
> Abel Vesa (1):
>       ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi pwrseq
>
> Andre Przywara (1):
>       arm64: dts: allwinner: a133: add ethernet aliases
>
> Arun Iyengar (7):
>       arm64: dts: allwinner: h616: Cover the codec RAMP register
>       arm64: dts: allwinner: orangepi-zero2: Let the PHY add the RX delay
>       arm64: dts: allwinner: h616: Add GPU OPP table
>       arm64: dts: allwinner: h616: Throttle the GPU from the GPU thermal =
zone
>       arm64: dts: allwinner: orangepi-zero2: Describe the SPI NOR supply
>       arm64: dts: allwinner: orangepi-zero2/zero3: Set the SPI NOR supply=
 by label
>       arm64: dts: allwinner: orangepi-zero2/zero3: Read the SPI NOR over =
two lines
>
> Chen-Yu Tsai (9):
>       arm64: dts: allwinner: h6: orangepi-3: Use common sun50i-h6-orangep=
i.dtsi
>       arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
>       arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dt=
si
>       arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to commo=
n dtsi
>       arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dts=
i
>       arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU core=
s
>       arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
>       arm64: dts: allwinner: h6: orangepi: Drop board model and compatibl=
e from dtsi
>       arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and =
3 LTS
>
> Chukun Pan (1):
>       arm64: dts: allwinner: a523: drop redundant status=3Dokay
>
> Daniel Drake (1):
>       arm64: dts: allwinner: t527: orangepi-4a: Add PHY enable delay
>
> Ivan Pfarher (6):
>       arm64: dts: allwinner: h5: orangepi-zero-plus2: Add LPO clock for A=
P6212
>       arm64: dts: allwinner: h5: orangepi-zero-plus2: Disable USB hosts
>       ARM: dts: allwinner: orangepi-zero-plus2: Add LPO clock for AP6212
>       ARM: dts: allwinner: orangepi-zero-plus2: Disable USB hosts
>       ARM: dts: allwinner: orangepi-zero-plus2: Share common board parts
>       ARM: dts: allwinner: orangepi-zero-plus2: Add AP6212 Bluetooth
>
> Jernej Skrabec (11):
>       arm64: dts: allwinner: h616: Add CPU cooling map
>       ARM: dts: sun8i: r40: bananapi-m2-ultra: Limit eMMC clock to 37.5 M=
Hz
>       arm64: dts: allwinner: h6: orangepi: Add regulator ramp delays
>       arm64: dts: allwinner: h6: Add GPU OPP table to all boards
>       arm64: dts: allwinner: h6: orangepi: Enable CPU frequency scaling
>       arm64: dts: allwinner: yuzukihd-chameleon: Enable the GPU
>       arm64: dts: allwinner: h6: orangepi: Raise CPU regulator max voltag=
e
>       arm64: dts: allwinner: sun50i-h6: Add AC200 companion chip
>       arm64: dts: allwinner: tanix: Enable Ethernet
>       dt-bindings: arm: sunxi: Add Orange Pi 3 LTS board
>       arm64: dts: allwinner: h6: Add Orange Pi 3 LTS
>
> Jun Yan (1):
>       arm64: dts: allwinner: h6: taiqicat-a01: Enable Ethernet
>
> Rajan Yadav (1):
>       arm64: dts: allwinner: a100: Add CPU thermal trips and cooling maps
>
> Roman Riabenko (1):
>       arm64: dts: allwinner: a64: olinuxino: Fix phy-mode
>
> Tim Douglas (1):
>       ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
>
> Yang Siyuan (1):
>       arm64: dts: allwinner: rg35xx: keep RTL8821CS powered during suspen=
d
>
>  Documentation/devicetree/bindings/arm/sunxi.yaml   |   5 +
>  arch/arm/boot/dts/allwinner/sun8i-a33.dtsi         |   9 +
>  .../boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts |   2 +
>  .../dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts | 127 +---------
>  .../dts/allwinner/sun8i-r40-bananapi-m2-ultra.dts  |   2 +
>  .../dts/allwinner/sunxi-orangepi-zero-plus2.dtsi   | 147 ++++++++++++
>  arch/arm64/boot/dts/allwinner/Makefile             |   1 +
>  arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi     |  29 +++
>  .../boot/dts/allwinner/sun50i-a133-helperboard.dts |   1 +
>  .../dts/allwinner/sun50i-a133-liontron-h-a133l.dts |   1 +
>  .../boot/dts/allwinner/sun50i-a64-olinuxino.dts    |   3 +-
>  .../allwinner/sun50i-h5-orangepi-zero-plus2.dts    | 130 +---------
>  .../dts/allwinner/sun50i-h6-orangepi-3-lts.dts     | 121 ++++++++++
>  .../boot/dts/allwinner/sun50i-h6-orangepi-3.dts    | 261 ++-------------=
------
>  .../dts/allwinner/sun50i-h6-orangepi-lite2.dts     |  46 ++--
>  .../boot/dts/allwinner/sun50i-h6-orangepi.dtsi     |  72 ++++--
>  .../boot/dts/allwinner/sun50i-h6-pine-h64.dts      |   1 +
>  .../boot/dts/allwinner/sun50i-h6-taiqicat-a01.dts  |  40 ++++
>  arch/arm64/boot/dts/allwinner/sun50i-h6-tanix.dtsi |  41 ++++
>  arch/arm64/boot/dts/allwinner/sun50i-h6.dtsi       |  53 +++++
>  .../boot/dts/allwinner/sun50i-h616-gpu-opp.dtsi    |  62 +++++
>  .../dts/allwinner/sun50i-h616-orangepi-zero.dtsi   |   3 +-
>  .../dts/allwinner/sun50i-h616-orangepi-zero2.dts   |   8 +-
>  arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi     |  27 ++-
>  .../dts/allwinner/sun50i-h618-orangepi-zero3.dts   |   4 +
>  .../allwinner/sun50i-h618-yuzukihd-chameleon.dts   |   5 +
>  .../allwinner/sun50i-h700-anbernic-rg35xx-plus.dts |   1 +
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi     |   1 -
>  .../boot/dts/allwinner/sun55i-a527-cubie-a5e.dts   |   1 -
>  .../boot/dts/allwinner/sun55i-h728-x96qpro+.dts    |   1 -
>  .../boot/dts/allwinner/sun55i-t527-avaota-a1.dts   |   1 -
>  .../boot/dts/allwinner/sun55i-t527-orangepi-4a.dts |   3 +-
>  32 files changed, 659 insertions(+), 550 deletions(-)
>  create mode 100644 arch/arm/boot/dts/allwinner/sunxi-orangepi-zero-plus2=
.dtsi
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lt=
s.dts
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h616-gpu-opp.dts=
i

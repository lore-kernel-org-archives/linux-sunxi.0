Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925730;
	b=eK6OpUaYGKyzjasCpmugS9K0VTIRt+vcmmG66GX+QnMcRB5GfJpgy27iWmMxOSr6kH4V
	 5PTwYFWh1cCKIwk+8pD9UfvgJHej5PWV/PrkmLDq7SIBQBQo95pdvsySEJ5Wv7N+3JkVW
	 U5sUYzd1xVPXyqBJA2Hps7ZcCvorZDr9cm2BqqqNrTT/PobUjO743KQyIdyQrT5OY8Iqo
	 SNx/P8CY0fqcODpk/801jrpdr+/3Jp8Whfgg487/uf+RiKs+X9WnvujkVW1GPWnZB9Lzx
	 dZKKXN037Ans0jhbsD1KL1dgOIlYRezS6BkT6seKbMQFpQfZ2AX14/ZtzOreRBfPPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=H2Y2dD/nbfitzps96Qe0ysPyJd0Zvgq6imF6P6IM/7E=;
	b=iDHptSIJt5UWzKztCCx/5LAIjHIdkSLQwsLGmM+QUUGkq6sPlm28mhlM18KhNwtDkNeR
	 fwN2uVsSQQlDpjd9gPpIwT0mOgvBdsMgmpFEY9jaR+BcMliYstufafaxP2DArwFKKVlST
	 Oz4HbL1RW/trQVhXogwf+a5Ky+gVgbibLGOKoYyzGcPgTpmsP0fShK/lHI5i9WZZJbAJw
	 UzV8+nJAoM3x+LyWzrxnPfYZHcfeaIHeNQLxz65R2bVH3UHjtbE82o9HXNTJ4KSE/Zit1
	 UZ1BpdpBy66A7mXrLuorqbk8Y048dDGalmaPYSC0wUK1F38Wh7HMfNP16lnbJvYXBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3klRmEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFC4606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3klRmEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A788F1F00936;
	Thu, 10 Dec 2026 18:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925729;
	bh=H2Y2dD/nbfitzps96Qe0ysPyJd0Zvgq6imF6P6IM/7E=;
	h=Date:From:To:Cc:Subject;
	b=j3klRmEWgshg9azB60d02Mr7RsMkg6vLX/0Ee2k+i1bAN/ZMghm5ORX1mXO5j8mp2
	 +x31mN+F2Z9xuFz7qH96ZHlgladj3uNrWViptVSLjcJofuVCc8FdR2SDIS2uNz4CFA
	 XJp7u/F6cqEpeYA2HBTuKR3rSR7uP+MLze0aXO63uOfJc/CHBRfXt28JBmprcNBU8Q
	 etTvAv7JffAPayj4zOQrN1Fk+rpcMqrFWQWh4n2g4VXgsedYn3hvH60HdcGdpIFD0Q
	 nQZHsxHqWHJ2RU4NfAzjwrwZF/IvUMb/7N7y2wGMGBfRrUr3D+p4sJo2L/B8Axg7pW
	 0j7g+01lVVnEA==
Date: Fri, 11 Dec 2026 02:02:06 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: soc@kernel.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 2/2] Allwinner device tree changes for 7.5
Message-ID: <axrpHmIsFjcbXagX@home.wens.tw>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="CIuha1ajuwM1xlKw"
Content-Disposition: inline


--CIuha1ajuwM1xlKw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-dt-for-7.5

for you to fetch changes up to 36f8ec4c77f60c9303e96a8063d55ac467697648:

  arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS (2026-12-11 01:30:46 +0800)

----------------------------------------------------------------
Allwinner Device Tree Changes for 7.5

This cycle sees some SoCs gain DVFS and thermal throttling, and finally
the inclusion of the AC200 companion chip co-packaged in the H6 SoC. We
also have a new board supported: the Orange Pi 3 LTS, which is a respin
of the original Orange Pi 3. Orange Pi H6 boards then had their common
parts pulled into a common .dtsi file. The same factoring happened for
the Orange Pi Zero Plus2 as well. On the older side of things, the old
A33 SoC finally had its Cortex-A7 PMU enabled.

The rest are some minor additions or fixes to existing boards.

SoC additions and fixes:
- A33: add Cortex-A7 PMU node
- A100/A133: add CPU thermal trips and cooling maps
- H6: add co-packaged AC200 companion chip (I2C3, PWM1 clock, RMII
  pinmux, SID calibration) and include the GPU OPP table on all
  remaining H6 boards
- H616: add CPU cooling map, GPU OPP table, GPU thermal throttling, and
  cover the audio codec RAMP register
- A523: drop redundant status = "okay" properties

Board additions, cleanups, and fixes:
- Enable AC200 Ethernet on Tanix TX6/TX6 mini and TaiQiCat A01
- Enable CPU frequency scaling on Orange Pi H6 boards and clean up the
  shared sun50i-h6-orangepi.dtsi across One Plus, Lite 2, 3, and 3 LTS
  (converting Orange Pi 3 to share it, fixing VCC-PG, and moving
  board-specific regulators and common properties)
- Orange Pi Zero Plus2 (H3 and H5): share common board .dtsi, disable
  unused USB hosts, and add AP6212 LPO clock and Bluetooth support
- Orange Pi Zero2/Zero3: fix Ethernet RX delay and SPI NOR supply, and
  enable dual-line SPI NOR reads
- YuzukiHD Chameleon: enable GPU
- Miscellaneous fixes: A133 ethernet0 aliases (HelperBoard, Liontron
  H-A133L), A64-OLinuXino phy-mode, Anbernic RG35XX RTL8821CS suspend
  power, Banana Pi M2 Ultra eMMC clock limit, NanoPi NEO Air Wi-Fi LPO
  clock, and Orange Pi 4A PHY enable delay

New board:
- Orange Pi 3 LTS (H6)

----------------------------------------------------------------
Abel Vesa (1):
      ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi pwrseq

Andre Przywara (1):
      arm64: dts: allwinner: a133: add ethernet aliases

Arun Iyengar (7):
      arm64: dts: allwinner: h616: Cover the codec RAMP register
      arm64: dts: allwinner: orangepi-zero2: Let the PHY add the RX delay
      arm64: dts: allwinner: h616: Add GPU OPP table
      arm64: dts: allwinner: h616: Throttle the GPU from the GPU thermal zone
      arm64: dts: allwinner: orangepi-zero2: Describe the SPI NOR supply
      arm64: dts: allwinner: orangepi-zero2/zero3: Set the SPI NOR supply by label
      arm64: dts: allwinner: orangepi-zero2/zero3: Read the SPI NOR over two lines

Chen-Yu Tsai (9):
      arm64: dts: allwinner: h6: orangepi-3: Use common sun50i-h6-orangepi.dtsi
      arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
      arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
      arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common dtsi
      arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dtsi
      arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
      arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
      arm64: dts: allwinner: h6: orangepi: Drop board model and compatible from dtsi
      arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS

Chukun Pan (1):
      arm64: dts: allwinner: a523: drop redundant status=okay

Daniel Drake (1):
      arm64: dts: allwinner: t527: orangepi-4a: Add PHY enable delay

Ivan Pfarher (6):
      arm64: dts: allwinner: h5: orangepi-zero-plus2: Add LPO clock for AP6212
      arm64: dts: allwinner: h5: orangepi-zero-plus2: Disable USB hosts
      ARM: dts: allwinner: orangepi-zero-plus2: Add LPO clock for AP6212
      ARM: dts: allwinner: orangepi-zero-plus2: Disable USB hosts
      ARM: dts: allwinner: orangepi-zero-plus2: Share common board parts
      ARM: dts: allwinner: orangepi-zero-plus2: Add AP6212 Bluetooth

Jernej Skrabec (11):
      arm64: dts: allwinner: h616: Add CPU cooling map
      ARM: dts: sun8i: r40: bananapi-m2-ultra: Limit eMMC clock to 37.5 MHz
      arm64: dts: allwinner: h6: orangepi: Add regulator ramp delays
      arm64: dts: allwinner: h6: Add GPU OPP table to all boards
      arm64: dts: allwinner: h6: orangepi: Enable CPU frequency scaling
      arm64: dts: allwinner: yuzukihd-chameleon: Enable the GPU
      arm64: dts: allwinner: h6: orangepi: Raise CPU regulator max voltage
      arm64: dts: allwinner: sun50i-h6: Add AC200 companion chip
      arm64: dts: allwinner: tanix: Enable Ethernet
      dt-bindings: arm: sunxi: Add Orange Pi 3 LTS board
      arm64: dts: allwinner: h6: Add Orange Pi 3 LTS

Jun Yan (1):
      arm64: dts: allwinner: h6: taiqicat-a01: Enable Ethernet

Rajan Yadav (1):
      arm64: dts: allwinner: a100: Add CPU thermal trips and cooling maps

Roman Riabenko (1):
      arm64: dts: allwinner: a64: olinuxino: Fix phy-mode

Tim Douglas (1):
      ARM: dts: sun8i: a33: Add the Cortex-A7 PMU

Yang Siyuan (1):
      arm64: dts: allwinner: rg35xx: keep RTL8821CS powered during suspend

 Documentation/devicetree/bindings/arm/sunxi.yaml   |   5 +
 arch/arm/boot/dts/allwinner/sun8i-a33.dtsi         |   9 +
 .../boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts |   2 +
 .../dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts | 127 +---------
 .../dts/allwinner/sun8i-r40-bananapi-m2-ultra.dts  |   2 +
 .../dts/allwinner/sunxi-orangepi-zero-plus2.dtsi   | 147 ++++++++++++
 arch/arm64/boot/dts/allwinner/Makefile             |   1 +
 arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi     |  29 +++
 .../boot/dts/allwinner/sun50i-a133-helperboard.dts |   1 +
 .../dts/allwinner/sun50i-a133-liontron-h-a133l.dts |   1 +
 .../boot/dts/allwinner/sun50i-a64-olinuxino.dts    |   3 +-
 .../allwinner/sun50i-h5-orangepi-zero-plus2.dts    | 130 +---------
 .../dts/allwinner/sun50i-h6-orangepi-3-lts.dts     | 121 ++++++++++
 .../boot/dts/allwinner/sun50i-h6-orangepi-3.dts    | 261 ++-------------------
 .../dts/allwinner/sun50i-h6-orangepi-lite2.dts     |  46 ++--
 .../boot/dts/allwinner/sun50i-h6-orangepi.dtsi     |  72 ++++--
 .../boot/dts/allwinner/sun50i-h6-pine-h64.dts      |   1 +
 .../boot/dts/allwinner/sun50i-h6-taiqicat-a01.dts  |  40 ++++
 arch/arm64/boot/dts/allwinner/sun50i-h6-tanix.dtsi |  41 ++++
 arch/arm64/boot/dts/allwinner/sun50i-h6.dtsi       |  53 +++++
 .../boot/dts/allwinner/sun50i-h616-gpu-opp.dtsi    |  62 +++++
 .../dts/allwinner/sun50i-h616-orangepi-zero.dtsi   |   3 +-
 .../dts/allwinner/sun50i-h616-orangepi-zero2.dts   |   8 +-
 arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi     |  27 ++-
 .../dts/allwinner/sun50i-h618-orangepi-zero3.dts   |   4 +
 .../allwinner/sun50i-h618-yuzukihd-chameleon.dts   |   5 +
 .../allwinner/sun50i-h700-anbernic-rg35xx-plus.dts |   1 +
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi     |   1 -
 .../boot/dts/allwinner/sun55i-a527-cubie-a5e.dts   |   1 -
 .../boot/dts/allwinner/sun55i-h728-x96qpro+.dts    |   1 -
 .../boot/dts/allwinner/sun55i-t527-avaota-a1.dts   |   1 -
 .../boot/dts/allwinner/sun55i-t527-orangepi-4a.dts |   3 +-
 32 files changed, 659 insertions(+), 550 deletions(-)
 create mode 100644 arch/arm/boot/dts/allwinner/sunxi-orangepi-zero-plus2.dtsi
 create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h616-gpu-opp.dtsi

--CIuha1ajuwM1xlKw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE2nN1m/hhnkhOWjtHOJpUIZwPJDAFAmsa6R4ACgkQOJpUIZwP
JDDeAhAA4w+YDXoU1JNQQe3tt88+j2AqvGdtruFsQLASY0Hv6MHmscQdflu0U4Ts
17BqIC6wSo+WthFHtUSe0NNyQVewqmWeinsMStatgHC0xzOKaO/aVQzDCV7DgYES
OGFhFjQK+X/G3pUCZFJWFFFctE+erEzG82oy7e1VklZyAWwA04W1qLEUjersdksO
GLCtJuy90iCkSW38fgGyqb8rPk60f/Q7gXPbGVUmKvlXVeibg0dOBtXGJ93xT2kc
HEkuiitEmkmRBC0T5YQiUxxfd1ApthG6iqs4Q6kVo4Tq8UKsiL8HIhSxrlekiz4v
OA9y/nA2F8RkAS7PQ56sG9pNG5KEXG9t0zfwVYjav/NrhCWAaVOjI1NfBo47V0Gh
L8rFigwrxGllOiKodAHn45ifV/Nn9OMRbJ3ydyCwxhYsZ3YT1QAP+eWtYe8KbVHH
S9ilhiZiJXYWQvG0k8JHCTUMiO47fQNXMG7nbHcSA/Uk4mz5YBQOaK2HXaGu5l6C
4g18Y4BJNw5byyRfnmpma9PwqrhPGm06Djs22AesyobI/7QkRSPhM15nJ6If4In/
WokgGREp9ySdL+s0mR6ay1U6CLLEPQpga+3QfnULVcAFgT1Tn30K/Lbrf0WjkpTa
Jc3pwTSAFhn0KQZW0Uep0pD3Fu/2sIQSyZMSQFmgLYtWAGpV2qc=
=dvP7
-----END PGP SIGNATURE-----

--CIuha1ajuwM1xlKw--

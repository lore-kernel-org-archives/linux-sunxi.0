Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404417;
	b=opjiTTl5ZSxvb5kQcy/b0jsLU9gY2HXHyigwa0P+bDpFTYcBf2/pDmmlxDmCd7VHmWGz
	 Z/3cRoiuHhqY1TG4HXUioVeJMBWZhn4xOivmwlQ/C/Q+1MurXO6HjxKCnfmiPsDwPzzGV
	 t24pe+AGURqeW4Kz6VnyiJnVCi9Xg1Su+SSBRZcpJ1cVVd+uEsY1SgsjFaptgfeIAD/bE
	 j/v52gksBPH+AtAPbTTr82AI/go8+6xTAhPE1WxsWEOnlCnXWD48sW6z5zXgcDFEW+LCI
	 ouoOutnUxo0iIf/DapdXQUZ0FFWoaUchyYnHbwsl1kw/lV+/bF7RHJLnM6OgEm1zU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pFymaCd8X2PNuNuPcHdV70T0ODBobdSZ1uC3PVTqxhE=;
	b=GBAhq5HJ+vPxIvJI1bYUqdKbzaS0nDuTghlVgxdc2DUpzg1274O2+Wb8kjFKQVzd+sC0
	 lHia/BiRkzgVYT78omSFqKHCIJ+IZxWsCfNzke3dIC2Lu51XOJpp5enejI+aS43ehzvVH
	 ofaWvw2KP78rJ722PeaqmohgWm7vOV18LJuWBejzR4Cfe8G8sDZojQEtAUf/qew9ZsrbX
	 DJ5os/vLxF8uTvAwhQwO5mdUWD8h13cQtuuTd2+wa17k+LThk8DfbHoqXn8K2O9hcCjT7
	 nl7LirH7y7BWbbUE9jXPVbcNQg4nJF0eMscaNK1w0tjhl+VMkhLz9wiqphaWhVaaTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKBKQepA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33301606A32D;
	Fri,  4 Dec 2026 17:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKBKQepA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F1E1F00A13;
	Fri,  4 Dec 2026 17:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404416;
	bh=pFymaCd8X2PNuNuPcHdV70T0ODBobdSZ1uC3PVTqxhE=;
	h=From:To:Cc:Subject:Date;
	b=MKBKQepATOu9rvD/luHcs054gyVmN/kCuz2G0tbvKojsrO/12pJ5vbburyQWSxKPU
	 dqeox7xzof9CSYBJZVhwi0+diiVGT/STlRVOujho6FwO3dqvy7TRx3C78Q4fMZjuZf
	 r3RI08xWtRV/9JhQ96c43tWgPDPC26cd6RANUFfICHTdu6imkdCNhyJqppV9n+xtL6
	 UiDqiwOpTqMLg4mVAszm1EGf8yYGSxLMIlCntYMkjurpaEUfGHZOOlDb49wNWHSBsg
	 UBqS8MAA+B5Rw52/NyV5D5fFZf4YAkXypE4X3kTNnMaXCHccmt8443SusIoupvMhvh
	 5cu82qwjIXKKA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 0/9] arm64: dts: allwinner: h6: orangepi: Common dtsi cleanups
Date: Sat,  5 Dec 2026 01:12:50 +0800
Message-ID: <20261204171319.745792-1-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi everyone,

This series is a set of cleanups for the Allwinner H6 Orange Pi boards
(One Plus, Lite 2, 3, and 3 LTS) to reuse the common
sun50i-h6-orangepi.dtsi file as much as possible and fix discrepancies
and board differences found when checking all four schematics.

Specifically, the series:
- Converts sun50i-h6-orangepi-3.dts to include sun50i-h6-orangepi.dtsi
  instead of duplicating most of it.
- Moves board-specific AXP805 regulators out of the common .dtsi
  (CLDO2/CLDO3 to Lite 2; ALDO3 to Orange Pi 3 and 3 LTS) and drops the
  leftover One Plus model/compatible from the .dtsi.
- Fixes pio vcc-pg-supply in the common .dtsi from ALDO1 (3.3 V) to
  BLDO3 (1.8 V) to match the One Plus, Lite 2, and 3 LTS schematics.
- Moves common hardware properties into the .dtsi: HDMI hvcc-supply
  (BLDO2), per-LED pinctrl selecting the weakest 10 mA drive strength
  (all four boards wire both LEDs to ground without series resistors),
  and cpu-supply on cpu1-cpu3.
- Drops unused usb0_id_det-gpios (all four boards force USB0 to host
  mode and Port C lacks IRQ support, causing unnecessary polling),
  leaving an inline comment documenting the pins.

This series is based on sunxi/dt-for-7.5 (on top of the Orange Pi 3 LTS
support). Each commit was verified by compiling and diffing all four
Orange Pi H6 DTBs against its parent to confirm only the intended
changes appear; none of the patches were hardware-tested.

The schematic cross-check, patches, and commit messages were drafted
with Antigravity (AI coding assistant) under my direction and review.

Thanks,
ChenYu

Chen-Yu Tsai (9):
  arm64: dts: allwinner: h6: orangepi-3: Use common
    sun50i-h6-orangepi.dtsi
  arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
  arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
  arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common
    dtsi
  arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dtsi
  arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
  arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
  arm64: dts: allwinner: h6: orangepi: Drop board model and compatible
    from dtsi
  arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3
    LTS

 .../allwinner/sun50i-h6-orangepi-3-lts.dts    |  55 +---
 .../dts/allwinner/sun50i-h6-orangepi-3.dts    | 262 ++----------------
 .../allwinner/sun50i-h6-orangepi-lite2.dts    |  46 +--
 .../dts/allwinner/sun50i-h6-orangepi.dtsi     |  62 +++--
 4 files changed, 93 insertions(+), 332 deletions(-)

-- 
2.47.3


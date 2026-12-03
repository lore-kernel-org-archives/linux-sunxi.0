Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315096;
	b=fcEg1cUmcOk3hBf9efJ2qyexes2bcEAJ7oU+IDik2naDHdQdkal/IDv60CaR0LGsaTzH
	 VjQS/H8VtEn3a9biQ3QEzpqKXTXT1/R2c7s4xdVVL8OzZQYSyKuKPMJTB64XVlJwUvD/z
	 kWIMMbPhJ3PeZWw01dXnKoB5kKbdkK/XM6WxikCMMxhQeiPCwdXSbQIndyg75sthoyugW
	 dHcE+O/4Bzrb0akrF2jU3xC/PLT2jQcBrUiWjnDrTy8oI9XwQUG8eXBq0lDJAIdUTuEba
	 kujPAkPkt7zRnyu6VzY/f3PGQlSvKFumi6bdHWslzYkkWKWk9jPuAYx4IzmThd/RjlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
	b=hEXxNbSFn9jkvEwvVcVELUEKudxyQtzDedIDTmyZs06OVhziuyhxwgsuwoyeSPTx3WjE
	 Du4uJ64IeEt1sdEbtS+BizSEfD3foOZiIH7babmYk27Es5x+2hi/CuQSHEnvtybvL3Jtt
	 4bAU1UkSTKZehw1oGs3rU3IIU++Arb+NYDhnK3z6/e2lO6QslAMe+A2VUwSeHJVY27cd0
	 MBWxezWzz5aXnOW3rTHQ1lN6mvx5S26z6l39XqVjYHtRSpQM7GAZVVgLIHwrijyLC9n/a
	 B4ON5Re8f55d1YwmgxTtlgFuvJTuLr7Fy1NAtMhrkbpT/BKUxZ83j4bvs6677OvKu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZFqZBas;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE33606A32C
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 16:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZFqZBas
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5edf97136aaso8528896e0c.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315094; x=1796919894; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=WZFqZBast0eChytQ9xWT4/VlTD2DaRZjQqMpo0NqozQijn7bm379oz5Y4GpSoyFfiO
         7ru/Bvtpdlp9ynXf+T+F5bINljB5beqm3s+8BZV9fylHE+PVgpEvqmNM93dRiXf7gYwj
         yY+ZzGGIHQMCVuCoK3Xv+aTKqiHH/mcDV51sD/5JHlE68iGoJ3qT1rBCCkytjLwQKVcJ
         idIbS6rGCLT1nHmTPKYyN/9N5q0GirLH8nGxZkWk8hnU8ezCr2GLbWQe26h4DO+6Tefv
         ePJJFZQgdKsEp4Me7cNyBSZsaxNad/+CL6PFnvlfqamPaidBm/LdKuF93xfX9hqeIkm0
         R8XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315094; x=1796919894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=aWk8KfOMC1zBBFBN5mSPuge/B0eTPpTTkkpBPS6q8wxIdQcqWOjP+t5+KaK8MuDa3W
         G04uCUGTGPgI/SNK8ONDzrfV+Mjdsl12ri1rev/t3nnypPIeN2pLtUesqADbGULytOv2
         15J88PVszarggxbCUifeK+OedLT3Ur+VPqqx3vawQv2GjvWPaAk+XjZlcNi3muvcFsDQ
         p3re5mD9F0ySx+taMvsKZ9egkW/O/1WrRcmsOLC8jbQ8hKInxi0/Qtbcsv5hpbzJSFZ8
         +TheYQX34M84r4X6KsNa6N+EYdNUuoFo+gJ7ve6FH1T8HLfk0nysQKUaM0gkdW4JrI9t
         TDKg==
X-Forwarded-Encrypted: i=1; AL+hErHXBF/E2fRQiMxpSdR4CFBDPZ4RhO2Z+0CfW3DjMrFiVcOmFp5D7UV3JdrMAdRAiofqv6IZxerthSYm1w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+GWJh+7HCH1QcALZY/e/xOQDUKuqIRnQ44hmi8KzlqnxIP3cEv
	MEzKXzi8Z5UKnAoAquUOerLg+7IXPxfHfIWGrvuin146e3WnA1acyLhl
X-Gm-Gg: AZFdTZdfA8XZqGi8KQ3lmBs99+ML1ZylN8uJ9YLCO0DW5Ais7Y8ulD41g27LD2NP6FQ
	myKvFSPFYpBN3T2RPF10UH/fyGm5U7YGlOdm3kI2OVIJRwx0aGfhct7nKLcVx1xm4lf0WZbzEGI
	8AhjvrNBKB9nlrCAPQWrL96xfYOBQwo8segF694oNCtrmthbjNHtHlWKBbr3y1by++Fj8cYvNv5
	lM4raG+cP3GRGxcOh7pwZQ4OdbdS+sPahlh+i9y+XZfUOhcx67hV920FhnGYYBqxnG1VIYNT/4b
	l/eeQ2zU1ZJF+L8mccgCWDy0CJyvowki4yQ60SzEmbCPhxbuGRW207BRDbHq+4sfIlVwvthiZCK
	WimakaNkMVKbNWfvF6gBidXL+Ks29KVdTmLXMW+ubOleca7uKTM8nKLmedBvHsFlTsq7nGfO5ye
	I+C9ojZtnepWijxbKMiHA2t5SccOjDqCzNlW+0KZ6MeClEqhjooREATFgQI+gO28qCpSiOBc9rA
	Rv3Sf7qaspZjbDWpO9xCUPKhh8ZiuGKxuNxZhwtHv/Gf5tYn9N31n8iaFv9E/pqWWLPhmcY66zI
	L6V/cGrjmewHPAd6NVltm78KZlo5Pgn2sdufO0RSdB63G2oGf6DPOMV3KtpnjjjR1qOpue/h9gc
	JAyYO
X-Received: by 2002:a05:6122:3b84:b0:5c9:a60b:e5a6 with SMTP id 71dfb90a1353d-5ee8af7690fmr31390313e0c.17.1796315094269;
        Thu, 03 Dec 2026 08:24:54 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10286939e0c.10.2026.12.03.08.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:24:53 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Thu,  3 Dec 2026 11:24:50 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.

Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com

Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
and W=2 CHECK_DTBS=y. The three schema prerequisites, in apply order:

  AXP318W PMIC v9, 3/5
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-3-986b68f3c4a0@baylibre.com
  Pinctrl IRQ-bank v4, 2/3
  https://lore.kernel.org/r/20261203024338.13729-3-pmazzini@gmail.com
  A733 UART binding v3
  https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

The A733 CCU support is in the base. The remaining runtime dependencies
are the full PMIC and IRQ-bank series, the UART driver patches, firmware
clocks for warm reboot with vendor firmware, and automatic pinctrl
voltage detection:

  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
  https://lore.kernel.org/r/20261203024338.13729-1-pmazzini@gmail.com
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com

Card-detect interrupts on the A7S also need Vinicius' "pinctrl: sunxi:
a733: do not switch the mux to read IRQ lines", in pinctrl fixes as
a256b8c8083e, outside the stated sunxi base.
https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedrosa@gmail.com

Boot: the v7 DTBs have yet to run on hardware. The DTB changes from v6
are listed in each patch.

- Norman tested v6 1-3 on A7S with his own firmware. The PMIC rails
  read back inside the v7 bounds. PMU counting and overflow on all
  CPUs, MMC reads and write/readback, EEPROM reads, warm reboot and
  power-off worked. Card hotplug worked with the EINT-mux fix.
  https://lore.kernel.org/r/z51JFKDjnRGxR5v8f-2sigY7Ih39S9_hQJF-C7-0jwRzGvAZcyniqmAsBFOyj_Vci0JDoXGMbuWcop6uSGRMUon5bqjJFMIjMk9jN8TbaLU=@proton.me
- Alastair booted the v6 DTSI on an Orange Pi 4 Pro.
  https://lore.kernel.org/r/20261127112608.2586434-1-alastair@d-silva.org
- Vinicius tested the v5 DTSI on A7Z v1.11, and Andre tested A7A with
  the board file in 5/5, as described in the v6 cover.

Still untested: physical rail voltages, EL2 interrupts, ITS/MSI,
stimulated PMIC/NMI interrupts, suspend, 1.8 V SD signalling, EEPROM
writes and write protection, the MMC2 eMMC pins, A7Z v1.10 pull-up
behaviour and A7Z v2.00.

Jernej asked for the board MMC0 supply to come from a Port F regulator
provided by the pin controller. That needs a pinctrl binding and driver
first, so v7 still uses SWOUT2.
https://lore.kernel.org/r/Z0TCXVcTQNqeYPeVJpqj-w@gmail.com

Andre Przywara (1):
  arm64: dts: allwinner: add Radxa Cubie A7A board

Enzo Adriano (3):
  dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
  arm64: dts: allwinner: add A733 SoC description
  arm64: dts: allwinner: add Radxa Cubie A7S board

Vinicius Pedrosa (1):
  arm64: dts: allwinner: add Radxa Cubie A7Z board

 .../devicetree/bindings/arm/sunxi.yaml        |   8 +
 arch/arm64/boot/dts/allwinner/Makefile        |   3 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 378 ++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 328 +++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 340 +++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 ++++++++++++++++++
 6 files changed, 1728 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi


base-commit: e100b2aed274024be7608900fafdc59a386edb3e
-- 
2.53.0


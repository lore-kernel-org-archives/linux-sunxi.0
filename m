Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354318;
	b=p3cOBJz2a245xJTjVshsO6r7Z28dOtPl8hkOAwMU2SmA2zyQSZ+hx2odf8SD+AN/HFc7
	 jeZvkBc7YRag5o/AeB35U0mWDaJvmNR+Ug2UCzNppDZ7Y7zmeXIwvsx6TC/0qV/H6tL/z
	 27OkVNwicWxzy3X32xGYwxLM6R3eD7My0vxGCKMDcAiKIDAJNvRBU53Rs6o/Z4M6ETBR9
	 MKO6gjMmeJpneNCd2tpB/A48xhnES8YNbo26EePQRSrpnZozXx8t1x3F5LekqiJZ+1Nq+
	 rNzbhUqw+nu+mVLNlhnBlY7LdDXhVXU5PplNSRX1jMFtHvddzLyMFpUDWqer4O/U1pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354318;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jY86/WebrkeqQf4d4XjL7++pScmr5cWEvKta8oSfdHw=;
	b=KhaPxa7qJ0wRxwRjyflJKZsZTea3Wm5oXnB9sEjkV5FrYVLapeqAEART/yi9vB0TRyGI
	 5gmRmiV3m898mgf9HKxEwjadyYHCR80SfqnfgTHHHL6ewpSvLNOUtmPw518KUtC2eUuTQ
	 FiTUgZNUKcnvjk0LzvuMHfG6xtYRq9hhfs3f8Q8kheLjaVm9AOPEoF8qUP/H43HTq+gzm
	 R0OtkDPPIFC5jICOsF8Yl9CAsi5f/n+VCBfjRcPs+ZokVQIItNg8H0WSOszKZplpHZhoA
	 KUAQswHaIbetlX2U8AT6FoedbhZTf5rnbvvAExsjwsEtxERw4PjpBv1VrcfECLQ+I0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoPv0qZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10C4606A334
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 03:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoPv0qZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9931F0093A
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 03:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354317;
	bh=jY86/WebrkeqQf4d4XjL7++pScmr5cWEvKta8oSfdHw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=QoPv0qZAskyTZZCGvnsXeRUeBeGz1NmMlQjcmdplOEVu5LBpFgSVH0078i8Dg0RpA
	 da9EShcHU0gUNsv7xBkIQfoBMJa1fu4ayUYJ4o9bH3MW++sehlaSxWu2jkHR/6Y5Nh
	 j3PdewaUgYVYRTJS/rszvVCBPA+6hzLSMl6BA27zK+a/1Ef31KmCeZYZiJHfYv4RJ1
	 KywSaGS5d//Le72ZAELjudFdcJk/C16W+9InjmUZxY2SjqpZegSjZA7Ae6hhzcgrRQ
	 ibIoeiH3rQwa817EaCUDaZYbuPMwPh3p0IeDrkxFCb+5WgG/xJ4gccyI92KVgqDMH6
	 EuKsOotoNWYHQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afeb9b16e8so3910391fa.0
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 19:18:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGBkmLSmPUK4Pk1qx0011z5fKeDQ/kNMoaaHkCxliBS3Wgh1/8c7XahqyZSicuYwJDz3mfco0G9BXSqeA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8vROOUiRwjpaQbpn6PFzJjORHsnbvICZYtailWdSJt8R/03rya
	nSnvlNtTCL1tHxDSZg3xS0g+cMWW3/A2hN+gSywN3FxNQWb/rt/YogQ+JOZjgE1IFRby0k1gLCQ
	bL0wtFBinlAcH+94zLMw1BPUXmxNJsKw=
X-Received: by 2002:a2e:a54d:0:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b00445d280mr1482151fa.19.1796354316206; Thu, 03 Dec 2026
 19:18:36 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-5@gmail.com>
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-5@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 12:18:22 +0900
X-Gmail-Original-Message-ID: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
X-Gm-Features: Aa3M54rMaoM7PDLrTXjveMgUvcyoCQZQdkhSCc_X0rIkYmxO4YQkEZ2DSd1crYo
Message-ID: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
Subject: Re: [PATCH v7 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>, 
	Daniel Golle <daniel@makrotopia.org>, "Alastair D'Silva" <alastair@d-silva.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:31=E2=80=AFAM Enzo Adriano <enzo.adriano.code@gmai=
l.com> wrote:
>
> From: Andre Przywara <andre.przywara@arm.com>
>
> The Radxa Cubie A7A is a single board computer using the Allwinner A733
> SoC. It features:
>   - Allwinner A733 SoC (6*Arm Cortex-A55 + 2*Arm Cortex-A76)
>   - Imagination BXM-4-64 MC1 GPU and 3 TOPS NPU
>   - 2-16 GiB LPDDR5 DRAM
>   - AXP318W PMIC
>   - eMMC and UFS socket
>   - single lane PCIe 3.0 via FPC connector
>   - microSD card slot
>   - bootable SPI NOR flash
>   - HDMI 2.0 and MIPI-DSI connector
>   - MIPI-CSI camera connector
>   - GBit Ethernet socket, with optional POE support
>   - unknown Bluetooth and WiFi
>   - USB-C 2.0 OTG port (also primary power supply)
>   - USB-A 3.1 host port
>   - 3* USB-A 2.0 host ports (via hub)
>   - 40 pin GPIO connector
>
> Add initial support for the peripherals we have DT bindings for so far,
> including UART, PMIC, SD card, some EEPROM and an external RTC chip.
> The PMIC rails assignment has been determined by the schematic.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> [enzo: use BLDO1 for vcc-pk as Jerome found, constrain ELDO1 to
>  0.87-1.12 V as agreed for LPDDR5 VDD2L, rename the 32 kHz clock node,
>  drop cap-sdio-irq and always-on from SWOUT2 and the fixed regulators,
>  use interrupts-extended and a level-low RTC interrupt, sort nodes and
>  drop unused labels]
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---

[...]

> +                       dcdc7 {
> +                               /* Voltage set by DRAM init routine */
> +                               regulator-name =3D "vcc-dram";
> +                               regulator-min-microvolt =3D <1050000>;
> +                               regulator-max-microvolt =3D <1100000>;

This is vcc-dram on the SoC side and VDD2H on the LPDDR5 DRAM side.
There's no given range for the SoC side, but for VDD2H it is 1.01 ~ 1.12V,
and nominally at 1.05V.

At least we should align the max with the other boards at 1.12V? Not sure
why the bootloader is pushing it so hard though. If nothing else comes up
I can fix it while applying.

> +                               regulator-always-on;
> +                       };
> +
> +                       dcdc8 {
> +                               regulator-name =3D "vcc-ufs-io";
> +                               regulator-min-microvolt =3D <1200000>;
> +                               regulator-max-microvolt =3D <1200000>;
> +                       };
> +
> +                       reg_dcdc9: dcdc9 {
> +                               regulator-name =3D "eldo-input";
> +                               /*
> +                                * The schematic says 1.25V, but the
> +                                * granularity of DCDC9 is 20mV in this r=
ange.
> +                                */
> +                               regulator-min-microvolt =3D <1240000>;
> +                               regulator-max-microvolt =3D <1260000>;
> +                       };
> +
> +                       dldo1 {
> +                               regulator-name =3D "vcc-efuse";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                               regulator-always-on;
> +                       };
> +
> +                       dldo6 {
> +                               regulator-name =3D "vcc-ufs";
> +                               regulator-min-microvolt =3D <2500000>;
> +                               regulator-max-microvolt =3D <2500000>;
> +                       };
> +
> +                       eldo1 {
> +                               regulator-name =3D "vcc09-lpddr5";
> +                               regulator-min-microvolt =3D <870000>;
> +                               regulator-max-microvolt =3D <1120000>;
> +                               regulator-always-on;

And just FTR, this is VDD2L, which is either 0.87-0.97V, nominally 0.9V,
for dual power rail operation, or the same as VDD2H for single rail operati=
on.


ChenYu

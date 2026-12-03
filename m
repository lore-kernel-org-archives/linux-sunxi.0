Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311843;
	b=BfbFUXL5dyeh1+Up7MgkJFHXaecvrPEa5zO3AxvZws8rxiU2as21ACTYA3Fufj8zo4TL
	 7RcC55iKuXmMOQqJ2NV/e4ylGdTWJkS5aYijk/DKq7a1sv/H5yzEG+2TjhYhea7nrzvlN
	 e3RZARhudyzKFUA1DGEJwsCOnezBOp2L0MrWakvXgK6rpyX/nitYHPW+FQ3+0fR26l53A
	 q5hPNAhXy62Ge69Ohk9XzkGFxVNRPOL+1j/kbpdTPnw2FfMX6aE5PlM1JbVg1mfG+QOSh
	 2ZcHaR7g8nKO/kqiODQ29QATBH0tqulp709C8h4JXvLfsiSjOJRcBinPteVsm4AMqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311843;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5wLPqBpo+jMPk4TlMkYbqwDSCz1LhOzpwgFaWrW0FUs=;
	b=LCblII1Fc7oEbrPRN7q+SQ0/60OjodmerHVsplP4TmkxZMrdcLSaBWOp4aWaymyex+Rh
	 ZY6elPCiLG23/OMyL8RswjhBfQCc2WL0HIuDt2/RMq8Lm4bHFvS+Sds+ZEj6rdoD/XCTg
	 9p8Av/0GZoLI7Cpg2J2Dr7Nq9cV1RRVYVZZ8FC4EFyVBp+l7b17wDRG4Dw0Vm8xtKfyNo
	 3blmhqpHw1yVKE8HHG+hQSJISv/fgr87QQsNXZPxP7hcoAb9iF2s38hYEJ+hLCYQ1xvOk
	 0YXBZkErS9x2hNuGDxhuXZZTBKl83f5fVdFo9OA11LgIQyXju+ozLCRBgI9fgKJkVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH8k5dPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88F7606A32F
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH8k5dPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA041F00933
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311843;
	bh=5wLPqBpo+jMPk4TlMkYbqwDSCz1LhOzpwgFaWrW0FUs=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=AH8k5dPNnSpS7MQd6odhq7YGuefG7RyIGU22A5spy/Tb/ZbjBAq2QwETZSURXi/53
	 c8ZA9KnD+3T8VuDjAMCkjAykrl93+E29q2x3r3G4zGDhBPM1QJlfnG0MGm4O/U6BuM
	 LfMb24WMx3Z7n3VtzV61ZPtDkdAd4bpwrJ/wjoh+DGC2sE3y6OrVtteYsyV6kmqlWQ
	 ivbz7mY5S00jg1T7DCdS6k6PLChtvoV6TvsZhIIWP3qsAawLARqmh3jmXuPvVhriPX
	 x6iMunzVbWKG7fne6qX44rj4mJtoLLeh+atOvSciumwDvF8xrlGOSHpzUMblK+oN0O
	 rJ+61ZETCFWgA==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so7073324e87.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 07:30:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDr0aEhcT12lpdGMrdXcSyphHNhbTgzVFUuS3SxxmOfsYIX2/NgO7n1Llf3O9xnExIL8dkfnGr1b72Nw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8UxkEmpGeX9u8RBpI9RMydhHd+Pwzhh9zQKT6+1ArkqR1pNYbt
	NDW8xAH52vaaXimri/WCz1EO/NWQmg9qJ75oqQOTVcc8vBvBLuJNoQsg9hwjXRuIV5gA0894U8K
	FP0wW+qZiCsjgfmxCV1REKLD/e4CEk6k=
X-Received: by 2002:a05:6512:1193:b0:5c3:36ad:3736 with SMTP id
 2adb3069b0e04-5c336ad3898mr6841353e87.52.1796311841719; Thu, 03 Dec 2026
 07:30:41 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-5@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-5@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:30:29 +0900
X-Gmail-Original-Message-ID: <CAGb2v667t-rGNaJJP5vS=EPryjOQ08nJ+XWpu3jjsODv+p26Eg@mail.gmail.com>
X-Gm-Features: Aa3M54oVRlwY8SyZCOTw09kMWg_rieTpTidwL5GurZG3u1uZDV8gaJvaiXqazwg
Message-ID: <CAGb2v667t-rGNaJJP5vS=EPryjOQ08nJ+XWpu3jjsODv+p26Eg@mail.gmail.com>
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:36=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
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
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since the DT series v5:
> - Add Andre's posted Cubie A7A board patch. It now gets its R-I2C1
>   pin group from the common DTSI. The board DTS is identical to the
>   posted version. The Makefile context includes the A7Z entry.
>
> Link: https://lore.kernel.org/r/20261126172253.1097838-3-andre.przywara@a=
rm.com
>
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 385 ++++++++++++++++++
>  2 files changed, 386 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.d=
ts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index 62fab1d727d0..cdeb966031ee 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -69,5 +69,6 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-a527-cubie-a5e.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> new file mode 100644
> index 000000000000..9017cadf6c6a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> @@ -0,0 +1,385 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (c) 2026 Arm Ltd.
> + */
> +
> +/dts-v1/;
> +
> +#include "sun60i-a733.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/ {
> +       model =3D "Radxa Cubie A7A";
> +       compatible =3D "radxa,cubie-a7a", "allwinner,sun60i-a733";
> +
> +       aliases {
> +               serial0 =3D &uart0;
> +       };
> +
> +       chosen {
> +               stdout-path =3D "serial0:115200n8";
> +       };
> +
> +       leds {
> +               compatible =3D "gpio-leds";
> +
> +               power-led {
> +                       function =3D LED_FUNCTION_POWER;
> +                       color =3D <LED_COLOR_ID_GREEN>;
> +                       /*
> +                        * The LED is connected between VCC and GND, so i=
t
> +                        * turns on as soon as the board gets power. But =
a
> +                        * transistor allows to pull down the anode to GN=
D,
> +                        * so the LED can be turned off.
> +                        */
> +                       gpios =3D <&pio 9 26 GPIO_ACTIVE_LOW>; /* PJ26 */
> +                       default-state =3D "on";
> +               };
> +
> +               status-led {
> +                       function =3D LED_FUNCTION_STATUS;
> +                       color =3D <LED_COLOR_ID_BLUE>;
> +                       gpios =3D <&pio 9 27 GPIO_ACTIVE_HIGH>; /* PJ27 *=
/
> +               };
> +       };
> +
> +       osc32k: osc32k-clk {

Name needs to be changed to match the current expected pattern, and
then the node moved accordingly.

> +               compatible =3D "fixed-clock";
> +               #clock-cells =3D <0>;
> +               clock-frequency =3D <32768>;
> +       };
> +
> +       /* discrete SY8089A DC/DC step-down regulator */
> +       reg_vcc2v4: regulator-2v4 {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ldo-input";
> +               regulator-min-microvolt =3D <2400000>;
> +               regulator-max-microvolt =3D <2400000>;
> +               regulator-always-on;

regulator-always-on on an uncontrollable fixed regulator can be dropped.

> +               vin-supply =3D <&reg_vcc5v>;
> +       };
> +
> +       /* board wide 5V supply from the USB-C connector */
> +       reg_vcc5v: regulator-5v {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "vcc-5v";
> +               regulator-min-microvolt =3D <5000000>;
> +               regulator-max-microvolt =3D <5000000>;
> +               regulator-always-on;

Same here.

[...]

> +&mmc0 {
> +       bus-width =3D <4>;
> +       cap-sd-highspeed;
> +       cap-mmc-highspeed;
> +       cap-sdio-irq;

No SDIO.

> +       cd-gpios =3D <&pio 5 6 GPIO_ACTIVE_LOW>;   /* PF6 */
> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};
> +
> +&hosc {
> +       clock-frequency =3D <26000000>;
> +};

References by label should be ordered by the label name. So this goes above
&i2c0.

> +
> +&pio {
> +       vcc-pb-supply =3D <&reg_swout2>;  // via VCC-IO

Use C style (/* ... */) comments.

> +       vcc-pc-supply =3D <&reg_cldo5>;
> +       vcc-pd-supply =3D <&reg_swout1>;
> +       vcc-pe-supply =3D <&reg_bldo1>;
> +       vcc-pf-supply =3D <&reg_swout2>;  // via VCC-IO

Same here.

> +       vcc-pg-supply =3D <&reg_aldo1>;
> +       vcc-ph-supply =3D <&reg_swout2>;  // via VCC-IO

And here.

> +       vcc-pj-supply =3D <&reg_swout1>;
> +       vcc-pk-supply =3D <&reg_aldo1>;
> +};
> +
> +&r_i2c0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&r_i2c0_pl_pins>;
> +       status =3D "okay";
> +
> +       axp318w: pmic@36 {
> +               compatible =3D "x-powers,axp318w";
> +               reg =3D <0x36>;

> +               interrupt-parent =3D <&nmi_intc>;
> +               interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

Use interrupts-extended.

> +               interrupt-controller;
> +               #interrupt-cells =3D <1>;
> +

Drop the empty line.

> +               aldo156in-supply =3D <&reg_vcc5v>;
> +               aldo234in-supply =3D <&reg_aldo1>;
> +               bldoin-supply =3D <&reg_vcc2v4>;
> +               cldoin-supply =3D <&reg_vcc2v4>;
> +               dldoin-supply =3D <&reg_vcc5v>;
> +               eldoin-supply =3D <&reg_dcdc9>;
> +               ips-supply =3D <&reg_vcc5v>;
> +               vin19-supply =3D <&reg_vcc5v>;
> +               vin23-supply =3D <&reg_vcc5v>;
> +               vin45-supply =3D <&reg_vcc5v>;
> +               vin678-supply =3D <&reg_vcc5v>;
> +
> +               regulators {
> +                       reg_dcdc1: dcdc1 {
> +                               /* VCC3V3 on GPIO connector and power LED=
 */
> +                               regulator-name =3D "vcc-wifi-hub-pci-gpio=
-led";
> +                               regulator-min-microvolt =3D <3300000>;
> +                               regulator-max-microvolt =3D <3300000>;
> +                               regulator-always-on;
> +                       };
> +
> +                       reg_dcdc2: dcdc2 {
> +                               regulator-name =3D "vdd-sys-dram-ve-combo=
";
> +                               regulator-min-microvolt =3D <800000>;
> +                               regulator-max-microvolt =3D <800000>;
> +                               regulator-always-on;
> +                       };

Child nodes should be in alphabetical order when there are no addresses
involved. I know we didn't do this in the past, but the coding style
says so. So please fix the order of all the regulator nodes.

[...]

> +                       reg_swout2: swout2 {
> +                               /* SoC VCC-IO and USB 3.3V supply #2 */
> +                               regulator-name =3D "vcc-io-sd-emmc-ph-usb=
";

[...]

> +&r_i2c1 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&r_i2c1_pl_pins>;
> +       status =3D "okay";
> +
> +       rtc@51 {
> +               compatible =3D "haoyu,hym8563";
> +               reg =3D <0x51>;
> +               #clock-cells =3D <0>;
> +               interrupt-parent =3D <&r_pio>;
> +               interrupts =3D <0 3 IRQ_TYPE_EDGE_FALLING>;       /* PL3 =
*/

Should be IRQ_TYPE_LEVEL_LOW. And please switch to interrupts-extended.


Thanks
ChenYu

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307659;
	b=oXMvxBsNgoeO4FTf2B6BCk0mPKNcj+5+RHePmwyRorV01m9C56uONVKTHG0M0PBf9YtO
	 Dn1d2WOsQJmMFfJqQ66l0aF1H9xbQFtSoBNjUTiJ/8koYnx4T14QApcNzBo2FYP0/+ufh
	 kGeKzSAXwAA23h49H73ZO1SKkRTuH0oFPwhgvr7M7kdCtQAmVb0cQx8KvpnxIuienpK3r
	 J2WMgR7G1eFIsm4C69ZnDL1tVFX05B/1zyd2lOAPWNkoF2pFWILZgz5canE9mpN7IXFPv
	 vU9z0COCjGZeSBpo9iVWdfGXZS/aIx0ktFbqSWsHjtCC1SfLeSW+m6mjTnmloPYqiIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307659;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=klN/VUFq6QYBlKikZRyfJgem6CncbzXrJ+mnsC6UNyA=;
	b=Z9JHwvCVf6XhVziBs9Vl60MNJ18rXDLAB6u6UYgWfIJz9F+hymtVsRbBROIIK+vNBHgu
	 Wl41gnkIWZtFnon/jNfJWyGdsrNlDwZoMNnyLfMru4J70/XTdADxwv4OIN9E17OENZpVD
	 YPSWfYfgwuWDAYNg72HEFveERXPjDj/gT2sDVB66kb167p9IGCdzqQa1WyPU7rvGXUK0r
	 Er23XYvE2g+/1oJ/3izPt11BSNEjLkLIfApBmtapMxT8TYuR5xjOMD7weysGHyPAyglCR
	 cnGS2yJNFKps5rfG1km6g5XPFbC1t4EethJBnJk+6Aq9xc1926t1BzSFCaU/ro6ATCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/ISogb6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AD1606A33A
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 14:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/ISogb6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27E41F00935
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 14:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307658;
	bh=klN/VUFq6QYBlKikZRyfJgem6CncbzXrJ+mnsC6UNyA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=l/ISogb64kNhVm+Pd9phhoG6Jeal0iRvFYlaoeXfqBVj5tXWREfC+/aDde74dSbQ4
	 9Qbk8rTciw/lEDJJi6p93Ar8Relapmg0HuDSzNO9Kp0Yl6XI2TdQHSzCsB2bpwIAye
	 kwO3l3wptvWf03+4o1nOcMcCcPr+59HTyfpFrmcWbtpCRQcvH8OPJyi6iO9tsYtOsn
	 O5jSMl3MD+0eml7MuIOuoXFdxXOhjSxZF/0YNW09nsfq+cw/8MWwjWk43pA7Q67bDr
	 F7+O8FidMQU3bjjVttEYGCuSxmedP3kvSkREKFMcUg2GpfcTruroFHvPTu3J2plJ0O
	 vln2xg+OOGnDQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so7017309e87.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 06:20:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpWEKW/ZgU695rXrOkRAWiZaPyI8jnjkSseFmPCtUZ26MFxuqBdLqmklIdt8AnxLgnMJL4Qz65JOOxhA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9/SW1HyeO91dhJkqRUddpcVSpLtrz85DyC8zvVnbphzwxUscry
	YFzJcAM0C3RRoAMyvbMMhGQ/gjy3oQv+SN1hBmYAD6PUDri9oyMps1miIKfXBbZYJJ148fc6AzQ
	HkW0XFATY1ZLCEw9w8c3VFUiK9XfXSoE=
X-Received: by 2002:a05:6512:318f:b0:5c3:4757:7e60 with SMTP id
 2adb3069b0e04-5c3475782b6mr5601665e87.57.1796307657198; Thu, 03 Dec 2026
 06:20:57 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261001022415.913959-1-iuncuim@gmail.com> <20261001022415.913959-5-iuncuim@gmail.com>
In-Reply-To: <20261001022415.913959-5-iuncuim@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 23:20:44 +0900
X-Gmail-Original-Message-ID: <CAGb2v64H9P9Q+ogGxPRQdzYdzJRwHcs-gK-ZjiqxFY6LpOTBYw@mail.gmail.com>
X-Gm-Features: Aa3M54p6sRbhDVhMJESkycpeI08NAYnIM56N9a6FDExqGRvKvVYM76PMq0UimFk
Message-ID: <CAGb2v64H9P9Q+ogGxPRQdzYdzJRwHcs-gK-ZjiqxFY6LpOTBYw@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: allwinner: add Teclast P85T tablet
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 1, 2026 at 11:24=E2=80=AFAM Mikhail Kalashnikov <iuncuim@gmail.=
com> wrote:
>
> The Teclast P85T is an 8-inch tablet that was announced in 2023
> based on the Allwinner A523 (sun55i) SoC.
>
> Hardware summary:
>   - Allwinner A523, 8x Cortex-A55 (2 clusters)
>   - 4 GiB LPDDR3 DRAM
>   - 64 GiB eMMC
>   - microSD card slot
>   - AXP717 and AXP323 PMICs
>   - USB-C port wired to the USB2 OTG controller
>   - combined WiFi and Bluetooth module based on AIC8800 (SDIO+UART)
>   - 800x1280 MIPI-DSI panel (no mainline binding yet)
>   - Silead GSL1680 touchscreen
>   - MiraMEMS DA280 accelerometer
>   - AXP717 battery/charger
>   - USB-C OTG port (also for charging)

Combine this with the USB-C port item above. Or are there two USB-C ports?

>   - secure boot, but takes any key
>
> This initial submission enables only what mainline supports today:
> both PMICs, battery/charger, GPU (Panfrost), eMMC, SD card,
> SDIO WiFi (can be used with out of tree driver), USB device (without
> otg function), UART0 console, UART1 Bluetooth, I2C0 touchscreen, I2C1
> accelerometer and the RTC with the external 32 kHz oscillator.
>
> Display (DE/TCON/DSI), PWM backlight, audio codec, camera (CSI/VIN)
> and LRADC keys are deliberately left out, as those blocks don't have a
> binding yet.
>
> The tablet uses secure boot, so it needs a signed TOC0 wrapped image to
> boot, but it has no key hash burnt into the efuses, so it accepts an
> image signed with any key. U-Boot support in progress.
>
> Later, a tablet with an Allwinner A537 processor and 3 GB of DRAM was
> released under the same name. This version is not supported by mainline.
>
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> ---
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../allwinner/sun55i-a523-teclast-p85t.dts    | 386 ++++++++++++++++++
>  2 files changed, 387 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-a523-teclast-p85=
t.dts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index aa21f58a4..7025ba959 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -63,6 +63,7 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h700-anbernic-rg35=
xx-2024.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h700-anbernic-rg35xx-h.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h700-anbernic-rg35xx-plus.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h700-anbernic-rg35xx-sp.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-a523-teclast-p85t.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-a527-cubie-a5e.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523-teclast-p85t.dts b=
/arch/arm64/boot/dts/allwinner/sun55i-a523-teclast-p85t.dts
> new file mode 100644
> index 000000000..d144f81d8
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523-teclast-p85t.dts
> @@ -0,0 +1,386 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2026 Mikhail Kalashnikov <iuncuim@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun55i-a523.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +
> +/ {
> +       model =3D "Teclast P85T";
> +       compatible =3D "teclast,p85t", "allwinner,sun55i-a523";
> +       chassis-type =3D "tablet";
> +
> +       aliases {
> +               serial0 =3D &uart0;
> +       };
> +
> +       battery: battery {
> +               compatible =3D "simple-battery";
> +               constant-charge-current-max-microamp =3D <800000>;
> +               voltage-max-design-microvolt =3D <4400000>;
> +               charge-full-design-microamp-hours =3D <5000000>;
> +               energy-full-design-microwatt-hours =3D <19250000>;
> +       };
> +
> +       chosen {
> +               stdout-path =3D "serial0:115200n8";
> +       };
> +
> +       ext_osc32k: ext-osc32k-clk {
> +               #clock-cells =3D <0>;
> +               compatible =3D "fixed-clock";
> +               clock-frequency =3D <32768>;
> +               clock-output-names =3D "ext_osc32k";
> +       };
> +
> +       reg_vcc5v: vcc5v {
> +               /* board wide 5V supply from the USB-C connector */
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "vcc-5v";
> +               regulator-min-microvolt =3D <5000000>;
> +               regulator-max-microvolt =3D <5000000>;
> +               regulator-always-on;
> +       };
> +
> +       reg_vmmc1: vmmc1 {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "vcc-wifi";
> +               regulator-min-microvolt =3D <3300000>;
> +               regulator-max-microvolt =3D <3300000>;
> +               vin-supply =3D <&reg_aldo3>;
> +               gpio =3D <&r_pio 0 7 GPIO_ACTIVE_HIGH>;   /* PL7 */
> +               enable-active-high;
> +       };
> +
> +       wifi_pwrseq: pwrseq {
> +               compatible =3D "mmc-pwrseq-simple";
> +               reset-gpios =3D <&r_pio 1 1 GPIO_ACTIVE_LOW>; /* PM1 */
> +               post-power-on-delay-ms =3D <200>;
> +       };

The nodes are supposed to be ordered by their node names, not labels.
So pwrseq would go before the regulators.

> +};
> +
> +&gpu {
> +       mali-supply =3D <&reg_dcdc2>;
> +       status =3D "okay";
> +};
> +
> +&i2c0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&i2c0_pins>;
> +       clock-frequency =3D <400000>;
> +       status =3D "okay";
> +
> +       touchscreen@40 {
> +               compatible =3D "silead,gsl1680";
> +               reg =3D <0x40>;
> +               interrupt-parent =3D <&pio>;
> +               interrupts =3D <7 9 IRQ_TYPE_EDGE_FALLING>; /* PH9 */
> +               power-gpios =3D <&pio 7 10 GPIO_ACTIVE_HIGH>; /* PH10 */
> +               touchscreen-size-x =3D <1786>;
> +               touchscreen-size-y =3D <1128>;
> +               touchscreen-inverted-y;
> +               touchscreen-swapped-x-y;
> +               silead,max-fingers =3D <5>;
> +               avdd-supply =3D <&reg_cldo2>;

firmware-name property?

Also, is vddio-supply known?

> +       };
> +};
> +
> +&i2c1 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&i2c1_pins>;
> +       status =3D "okay";
> +
> +       accelerometer@26 {
> +               compatible =3D "miramems,da280";
> +               reg =3D <0x26>;
> +               interrupt-parent =3D <&pio>;
> +               interrupts =3D <7 11 IRQ_TYPE_LEVEL_LOW>; /* PH11 */
> +       };
> +};
> +
> +&mmc0 {
> +       vmmc-supply =3D <&reg_cldo3>;
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 =
*/
> +       bus-width =3D <4>;
> +       status =3D "okay";
> +};
> +
> +&mmc1 {
> +       vmmc-supply =3D <&reg_vmmc1>;
> +       vqmmc-supply =3D <&reg_bldo1>;
> +       mmc-pwrseq =3D <&wifi_pwrseq>;
> +       bus-width =3D <4>;
> +       non-removable;
> +       status =3D "okay";
> +
> +       wifi@1 {
> +               reg =3D <1>;
> +               interrupt-parent =3D <&r_pio>;
> +               interrupts =3D <1 0 IRQ_TYPE_LEVEL_LOW>; /* PM0 */
> +               interrupt-names =3D "host-wake";
> +       };
> +};
> +
> +&mmc2 {
> +       vmmc-supply =3D <&reg_cldo3>;
> +       vqmmc-supply =3D <&reg_cldo1>;
> +       bus-width =3D <8>;
> +       non-removable;
> +       cap-mmc-hw-reset;
> +       mmc-ddr-1_8v;
> +       mmc-hs200-1_8v;

Is the drive strength enough?

> +       status =3D "okay";
> +};
> +
> +&pio {

vcc-pb-supply and vcc-ph-supply for pins you are using are missing.
supplies for all the banks should be present though.

> +       vcc-pc-supply =3D <&reg_cldo1>;
> +       vcc-pf-supply =3D <&reg_cldo3>;
> +       vcc-pg-supply =3D <&reg_bldo1>;
> +};
> +
> +&r_i2c0 {
> +       status =3D "okay";
> +
> +       axp717: pmic@34 {
> +               compatible =3D "x-powers,axp717";
> +               reg =3D <0x34>;
> +               interrupt-controller;
> +               #interrupt-cells =3D <1>;

> +               interrupt-parent =3D <&nmi_intc>;
> +               interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

Please use the interrupts-extended property instead.

> +

Drop the empty line.

> +               vin1-supply =3D <&reg_vcc5v>;
> +               vin2-supply =3D <&reg_vcc5v>;
> +               vin3-supply =3D <&reg_vcc5v>;
> +               vin4-supply =3D <&reg_vcc5v>;
> +               aldoin-supply =3D <&reg_vcc5v>;
> +               bldoin-supply =3D <&reg_vcc5v>;
> +               cldoin-supply =3D <&reg_vcc5v>;
> +
> +               axp717_adc: adc {

This label is no longer referenced. Please drop.

> +                       compatible =3D "x-powers,axp717-adc";
> +                       #io-channel-cells =3D <1>;
> +               };
> +
> +               battery-power {
> +                       compatible =3D "x-powers,axp717-battery-power-sup=
ply";
> +                       monitored-battery =3D <&battery>;
> +               };
> +
> +               regulators {
> +                       /* Supplies the "little" cluster (1.0(?) GHz core=
s) */

Fix the frequency in the comment and drop the "?".

[...]

> +               };
> +
> +               usb-power {
> +                       compatible =3D "x-powers,axp717-usb-power-supply"=
;
> +                       input-current-limit-microamp =3D <1750000>;
> +               };
> +       };
> +
> +       axp323: pmic@36 {
> +               compatible =3D "x-powers,axp323";
> +               reg =3D <0x36>;
> +               #interrupt-cells =3D <1>;
> +               interrupt-controller;
> +               interrupt-parent =3D <&nmi_intc>;
> +               interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

Were you somehow able to test this? And please use the
interrupts-extended property instead.

> +

Drop the empty line.

> +               vin1-supply =3D <&reg_vcc5v>;
> +               vin2-supply =3D <&reg_vcc5v>;
> +               vin3-supply =3D <&reg_vcc5v>;
> +
> +               regulators {
> +                       /*
> +                        * ALDO1 (1.8V) and DLDO1 (3.3V) have no consumer=
s,
> +                        * although BSP enables them; the board works fin=
e
> +                        * with both rails disabled.
> +                        */

Please put an empty node for them. It's weird I know, but that is how
we get Linux to turn unused ones off.


Thanks
ChenYu

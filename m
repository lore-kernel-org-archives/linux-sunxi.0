Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126631;
	b=V1+Cq2BxuNwHGWKzBaim43wEsj3V1ZwXXffDuQqf8h+3ugEuotV80W8EGAHywvFBO+Ac
	 scnJq1/5dSd/3mWF7KwfP67GPYqJWK2sJLs1LrMp5A1AeYl7YHSf4BB9qZGuHCtioTHir
	 I6GuFz6mV/ARbJbWtlU+IXc7cfycLWe1OKm5g1NEDHEtPdkJUGNkIlQQFabV46AzLtIN+
	 11LMf9iM7SGDNjcZCYs/NX1CTdaf8paPC6IMguz043xpL5LIl6nhvV98oyVXSNtrM5kaz
	 ObKkQaf6xikHm2q/7coany/47aNFAjLUQmMr2wgE/EbOhuoj66BqijGd1C3XpVBek2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126631;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cc4T5n/8LX33z4hKplc8+24xsZKXnIhD0tejrMLfYU4=;
	b=Zx3awdz4c98jUVjBHGnSUDnezHpWN//PsejrLhR5CGr3Kn7keuf43hHPfoTW7WFihTY1
	 45mf8JIYrycYdwUjZ5D6L7rBpoVcwodmkSVq8tsILkDQhdXHrQw1+ebF4fh4Ma1y1t5C3
	 pHcAzyHZg0xgmXB+plseU/BfPcq0HN+wOwNOq5pS3J0YZChLvgu6B4YtJnn2ZJUhdFlXS
	 HjGQA9Ca2nP1TwwRuu0sIkoIythEes8pvUocaR/DZ5g7ZchyrLSmpKcv50fbKckvCMm9S
	 tsOB+5dNNPpNf53ewosvSKHhYaEAJZa3BMIrlKR2YWpwwkA5WIq9dpp+fmMc3WQ2wLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dhEfweLP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0CB2606A325
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 12:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CB2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dhEfweLP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 682AF497;
	Tue,  1 Dec 2026 04:03:47 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F1833F871;
	Tue,  1 Dec 2026 04:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796126630; bh=xgfuvZjvhmRoYG6o8Ln2PoWebmzKrhuzdrQtQlWXN7U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dhEfweLPAHUqVXQ+eELQUjQbFonAza6/aJcqrIlzNubvmQ7GuJlg0yblHIOJGTl/q
	 Dn5QTj8u13qoj/5zXvn5jf6fVaCehcMwoL6yTWc8xXjxl2KYoAyiT4oR041A8rDlZk
	 o2SK1k4Iq9d5Nishy3/c/GRRvCCA5g3z2pwixZEw=
Message-ID: <363b6dd1-a990-41e5-a207-e6492256656b@arm.com>
Date: Tue, 1 Dec 2026 13:03:42 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: rajanyadav0307@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Paul Kocialkowski <paulk@sys-base.io>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
 <20261128-k5c-dt-v1-v2-4-eac2647049cd@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261128-k5c-dt-v1-v2-4-eac2647049cd@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 11/29/26 00:32, Rajan Yadav via B4 Relay wrote:
> From: Rajan Yadav <rajanyadav0307@gmail.com>
> 
> The KickPi K5C is a Single Board Computer (SBC).
> It uses an Allwinner A133.
> Add a device tree for PCB V1.3.
> 
> Features:
> - 2 GB DDR3, 8-bit eMMC (HS200), microSD (card detect on PF6)
> - the AXP707 PMIC, DCDC2 + DCDC3 in dual phase for CPU
> - HYM8563 RTC on I2C3 (PH12/PH13)
> - power input: 12V jack or USB-C (5V)
> - 2 USB-A ports are behind a USB hub, power switch on PL8
> - blue status LED on PL10
> - debug UART on PB9/PB10
> 
> The values come from board schematic V1.3.
> Checked them on the running board; register reads and the tests
> (eMMC, SD, USB, RTC, LED).

Thanks for the changes, compared against the schematic those look 
correct to me. I checked the power supply rails, voltages and pins used.

So with the empty lines before the status property removed (marked 
inline), this is:

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

> 
> Not described yet:
> - Ethernet: V1.3 schematic shows a Realtek RTL8211F PHY;
>    this board has a Maxio MAE0621A-Q2C (PHY ID 0x7b744411);
>    so left out for now.
> - Wi-Fi/BT module on MMC1
> - USB data on the USB-C port (not yet tested)
> - RTC alarm interrupt

For those peripherals we have bindings. The RTC int should be very 
straight-forward to add (PB8 using &pio as the interrupt-parent).
The USB-OTG looks interesting, we have all OTG-ID, VBUS detect and VBUS 
driver signals connected, so could describe the proper OTG port.
The WiFi chip (AW859A) doesn't have a mainline binding, but we could at 
least describe the MMC port, plus the GPIO used for wake and reset, also 
the power supply.
But I guess this should be done in a follow-up patch.

Cheers,
Andre

> - display, camera, audio, IR, fan, battery
> 
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@arm.com/
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v2:
> - rebased on next-20261127; DTS unchanged
> - dropped the AXP707/AXP803 explanation (Andre)
> - corrected Ethernet note: v1 only discussed Maxio PHY,
>    now it also says schematic's RTL8211F (Andre).
> - moved AI note below "---" line
> 
> Anthropic's Claude Code (Opus 5.5) drafted board file and Makefile in v1
> from board schematic (V1.3), KickPi's documentation,
> vendor's device tree (only for reference values), board measurements.
> For v2 it rebased the patch onto next-20261127;
> ran dtbs_check, a W=1 build and checkpatch.
> I reviewed the code line by line, ensuring correctness and purpose
> of change. I tested it on my K5C board.
> ---
>   arch/arm64/boot/dts/allwinner/Makefile             |   1 +
>   .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 228 +++++++++++++++++++++
>   2 files changed, 229 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
> index da39f02252d4..0176de509fb7 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -25,6 +25,7 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a64-teres-i.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h64-remix-mini-pc.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a100-allwinner-perf1.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-helperboard.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-kickpi-k5c.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-liontron-h-a133l.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-a133-teclast-p80.dtb
>   dtb-$(CONFIG_ARCH_SUNXI) += sun50i-h5-bananapi-m2-plus.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> new file mode 100644
> index 000000000000..ce977e9edbd2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> @@ -0,0 +1,228 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (c) 2026 Rajan Yadav <rajanyadav0307@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun50i-a100.dtsi"
> +#include "sun50i-a100-cpu-opp.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/{
> +	model = "KickPi K5C";
> +	compatible = "kickpi,k5c", "allwinner,sun50i-a133";
> +
> +	aliases {
> +		serial0 = &uart0;
> +	};
> +
> +	chosen {
> +		stdout-path = "serial0:115200n8";
> +	};
> +
> +	leds {
> +		compatible = "gpio-leds";
> +
> +		led {
> +			function = LED_FUNCTION_STATUS;
> +			color = <LED_COLOR_ID_BLUE>;
> +			gpios = <&r_pio 0 10 GPIO_ACTIVE_HIGH>; /* PL10 */
> +		};
> +	};
> +
> +	reg_usb1_vbus: regulator-usb1-vbus {
> +		/* USB-A port power switch, also powers the on-board USB hub */
> +		compatible = "regulator-fixed";
> +		enable-active-high;
> +		gpio = <&r_pio 0 8 GPIO_ACTIVE_HIGH>; /* PL8 */
> +		regulator-min-microvolt = <5000000>;
> +		regulator-max-microvolt = <5000000>;
> +		regulator-name = "usb1-vbus";
> +		vin-supply = <&reg_vcc5v>;
> +	};
> +
> +	reg_vcc5v: regulator-vcc5v {
> +		/* 5V rail, powered from the USB-C port or the 12V DC jack */
> +		compatible = "regulator-fixed";
> +		regulator-always-on;
> +		regulator-min-microvolt = <5000000>;
> +		regulator-max-microvolt = <5000000>;
> +		regulator-name = "vcc-5v";
> +	};
> +};
> +
> +&cpu0 {
> +	cpu-supply = <&reg_dcdc2>;
> +};
> +
> +&ehci1 {
> +	status = "okay";
> +};
> +
> +&i2c3 {
> +	pinctrl-0 = <&i2c3_ph_pins>;
> +	pinctrl-names = "default";
> +

Please no empty lines in the list of properties.

> +	status = "okay";
> +
> +	rtc@51 {
> +		compatible = "haoyu,hym8563";
> +		reg = <0x51>;
> +		#clock-cells = <0>;
> +	};
> +};
> +
> +&mmc0 {
> +	bus-width = <4>;
> +	cd-gpios = <&pio 5 6 GPIO_ACTIVE_LOW>; /* PF6 */
> +	disable-wp;
> +	vmmc-supply = <&reg_dcdc1>;
> +

Same here, drop the empty line.

> +	status = "okay";
> +};
> +
> +&mmc2 {
> +	bus-width = <8>;
> +	cap-mmc-hw-reset;
> +	mmc-ddr-1_8v;
> +	mmc-hs200-1_8v;
> +	non-removable;
> +	vmmc-supply = <&reg_dcdc1>;
> +	vqmmc-supply = <&reg_eldo1>;
> +

drop empty line

> +	status = "okay";
> +};
> +
> +&ohci1 {
> +	status = "okay";
> +};
> +
> +&pio {
> +	vcc-pb-supply = <&reg_dcdc1>;
> +	vcc-pc-supply = <&reg_eldo1>;
> +	vcc-pd-supply = <&reg_dcdc1>;
> +	vcc-pe-supply = <&reg_dldo2>;
> +	vcc-pf-supply = <&reg_dcdc1>;
> +	vcc-pg-supply = <&reg_dldo1>;
> +	vcc-ph-supply = <&reg_dcdc1>;
> +};
> +
> +&r_i2c0 {
> +	status = "okay";
> +
> +	axp803: pmic@34 {
> +		compatible = "x-powers,axp803";
> +		reg = <0x34>;
> +		interrupt-parent = <&r_intc>;
> +		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
> +#include "axp803.dtsi"
> +
> +&reg_aldo1 {
> +	/* AVCC, PLL and DRAM 1.8V */
> +	regulator-always-on;
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pll-avcc";
> +};
> +
> +/* ALDO2 is for LPDDR and not used with the DDR3 on this board */
> +
> +&reg_aldo3 {
> +	/*
> +	 * Supply of the PL pin bank. It is not given to r_pio as
> +	 * vcc-pl-supply: the PMIC is reached through PL0/PL1, so r_pio and
> +	 * the PMIC would each wait for the other and the boot stops.
> +	 */
> +	regulator-always-on;
> +	regulator-min-microvolt = <3300000>;
> +	regulator-max-microvolt = <3300000>;
> +	regulator-name = "vcc-pl";
> +};
> +
> +&reg_dcdc1 {
> +	/* SoC I/O, USB analog, eMMC and SD card */
> +	regulator-always-on;
> +	regulator-min-microvolt = <3300000>;
> +	regulator-max-microvolt = <3300000>;
> +	regulator-name = "vcc-3v3";
> +};
> +
> +&reg_dcdc2 {
> +	regulator-always-on;
> +	regulator-min-microvolt = <810000>;
> +	regulator-max-microvolt = <1200000>;
> +	regulator-name = "vdd-cpux";
> +};
> +
> +/* DCDC3 runs in dual phase with DCDC2 for VDD-CPUX and has no node */
> +
> +&reg_dcdc4 {
> +	/* VDD-SYS, also used as VDD-USB */
> +	regulator-always-on;
> +	regulator-min-microvolt = <950000>;
> +	regulator-max-microvolt = <950000>;
> +	regulator-name = "vdd-sys";
> +};
> +
> +&reg_dcdc5 {
> +	/* DDR3 */
> +	regulator-always-on;
> +	regulator-min-microvolt = <1500000>;
> +	regulator-max-microvolt = <1500000>;
> +	regulator-name = "vcc-dram";
> +};
> +
> +/* DCDC6 is not connected */
> +&reg_dcdc6 {
> +	status = "disabled";
> +};
> +
> +&reg_dldo1 {
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pg";
> +};
> +
> +&reg_dldo2 {
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pe";
> +};
> +
> +&reg_eldo1 {
> +	regulator-min-microvolt = <1800000>;
> +	regulator-max-microvolt = <1800000>;
> +	regulator-name = "vcc-pc";
> +};
> +
> +&reg_fldo1 {
> +	/* VDD-CPUS */
> +	regulator-always-on;
> +	regulator-min-microvolt = <900000>;
> +	regulator-max-microvolt = <900000>;
> +	regulator-name = "vdd-cpus";
> +};
> +
> +&uart0 {
> +	pinctrl-0 = <&uart0_pb_pins>;
> +	pinctrl-names = "default";
> +

no empty line
> +	status = "okay";
> +};
> +
> +&usb_power_supply {
> +	status = "okay";
> +};
> +
> +&usbphy {
> +	usb1_vbus-supply = <&reg_usb1_vbus>;
> +
> +	status = "okay";
> +};
> 


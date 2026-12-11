Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010317;
	b=2V3EKA0wsSSoSbBXQLhxa5yKDtibHPgQkX6jPJb5cweJwdyXIobqx1ZkvMEk1IvJW9Ex
	 ABd7rGXdN/nctLexwGIWJrJ9pmcADtugFKqaXAFWyTtTQ2n81ehgPibUqlgjk2CGiTgMw
	 yHz+0X9WQYsVMZkq8b0mB0uRTfaEb2Qv319PE/PgZFjf0S9Zn4TX4GH7oaatb5Jm5N1+8
	 0PCMDRDzoPAxpGp014jsfvnzxESYYt8GOyWkNshySOcGMKGet5ctL3pETNHLLLMycj6H9
	 Q5Giq+XQeN2SMnOQu7ddHaP+q+Icz3KLjqI1OSSKXkzuhdqqurzEheGMlbFApFcz6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
	b=kIU1iKMEkGdvOBMCfoAhpMDAcTIwo3DLkj1Wk0O5qosEQqbhA69vt+CXmimS4+4U6xuD
	 DOyOKa8D5r8zPoxQr2DXqM/87r55b7HzUeqZUiItB9X6vASsn1X5keydSIBxxljI0V7Ze
	 1++QMNjzPwSXN5olJknecptJHNtK8EOKE9j6gASaPCmRjT51yiD9A6+LmToV842FBnYXr
	 eD8xUUg8sigHP5gig9KwepevbkEpliU8NOAQOtKoRFLwKPrzDABeLunzcS2F6lZTgWykp
	 RuwaciXOvLKnZedJEPcVwr7RAE2MjMRumvVJ+C8IzC+1b+a4uS6+6tFpjBzEh7ao1WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T94KcJbw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63500606A327
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 17:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63500606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T94KcJbw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so11107105e9.3
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 09:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010316; x=1797615116; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
        b=T94KcJbw0O647j6oUTvrX31tfGqDWV8WbGeCqhf+YqBC4UPjfixftZv4LR6786HJNg
         qWrW57ICPlCgBQUmuJ0zXTVcE65Is1ISzOy6E8+AzNdFF60cutLHA5ZdnHe0+1T8BcbW
         DvQ+XdvcZE41aygJSquG9ydiHNFWMQpJFMusL4HMRZB1UKKN6qC8GE5o3V3P+BiGFRoU
         EP2flA9gCJW3H8w2TYFhY19jex+pR9C+WhqBhW/U08lZwbzFXO7kuX4gWNwx9CyKanC0
         n4gL1WbA7B9WlLUKtsEn+OsrviQJntzqPIZo94C++LxAQ+Y6EAuHseugtHW7PbSh0F5a
         hrcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010316; x=1797615116;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
        b=oPYB+PxLfby8bvx9hUzww3ppH0YVRuSfEkacCS9FXMzC90MFpRyfkMCAhCmEKSF91R
         AnnPdG5ubX2N3aLM0DVY5tS1CTtyxLM2n/d2Fgg2V7pToKrUdCLxi0exSGkxtWJjWQJA
         6UGpUlENkMsj9JLBpnUFhYIOY/VboXAIDaYwZOu9IDk2002wBln3az0faxYgsadM0O/n
         sOIDotBnRXfA5mv7uZEdoP8jy/uUiOY/b+Od2ALRZAdv5jBlFccNrPjgf/14fs+urMvd
         +WWQeF/+JsB8jimHhzxfgp+6eqdqToYdx0CKpZUyiXFRJWT/IF07gH6gvtX+0zbMiDRK
         Sw2Q==
X-Forwarded-Encrypted: i=1; AL+hErH/ckgGHsTpjkZWfrlvL1k5NoDMz5hb9V+K4E/o6H6qJ+MgKft7H+plRGSQQPCHmwPpqDiQbHQXy157vQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ZspLXu18sp0ls5XZ2YazIgFKXGv/21BDencSw8BiDG86LXesL
	3vruBNLTH17zNCPfktFj3nAtaa5zC+6sJVJvvcVBQprbOz3McwPvzVll
X-Gm-Gg: AZFdTZetUGdmaPhjh2pp0pAMxClmho7OOfbGdDcawMzx3gHt4ggcSz+1lkwSyl2JYlA
	6vcCm/4NlhP0wVt3EARSDLcFuxrlHl/nAXcT56LUhXtZUm05915V+muslqgzNHnSl17/LaMjdHd
	XnqdMH25NgCXLHFXSjHIRyFw3YNg2wHNoWwnl5qEu99xcCA4LOua9wknmzPQzAv5Y7YtCL5zzUf
	L2jzLArSDZzlxtpmWgQWcT+6DR+UeOXsIOTyMwQB/5RdTbIi1LD7Jh0pGJZKuKgx4Ac6urzwR0B
	THjTryZX6FROG0aBhZOoHiwVqvuRW4Ws+RU4c/hMNQBIBG6Pk9NtfXCLNIRk6og+159tKIZ8W7q
	Kp2PncnDz40SK3EKn43zKz7coTXJdHAOSnr0m2cdtpoK5vqjRcCfzMdOKXXTW6KdVSYvvsaU26r
	OVPAx0PKIAWCWh4JMgDmyLNkktpDiYdzX4KTw5vIVXpTiY5WCAkXTCCcg91G4BXihyOnLwHUkED
	KJWB2guVJUa4ahySsEyq9S/OwDyif48lQ+FlMGLVJVp+6C6HiV4i39cEbtxu62jjxiX48fD9Ppi
	Ums24naOAnd/p8EGrfpFHP21tsbg/FpEW72rEB9SsH3L/sxRjQ219Ge4n4snADqNhzZDIqjFWfw
	zAhDRoEPcLGswc67jVXFNYvwGcankB7BcjG1Opu/X3wZdHAQFWyfjNpEGOq9hqYY2VAu3YpD3Mw
	wjgC5qeyM3LuzyE3PXltL/l2cjc5OmPxmEmcEe9x/6r77jf+X7hcu1pc7ogwHWGyRjDqdn8fTBS
	flf8iCz8ZZfiCQhWGDGrlT1VJwvgT2iP6IvOV4z5B7gGV+yM57AGbpSHnFjAYiIhw==
X-Received: by 2002:a05:600c:8b6f:b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc27a3df65mr62355725e9.26.1797010315612;
        Fri, 11 Dec 2026 09:31:55 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm67876235e9.15.2026.12.11.09.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:31:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 rajanyadav0307@gmail.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Andre Przywara <andre.przywara@arm.com>,
 Paul Kocialkowski <paulk@sys-base.io>, Rajan Yadav <rajanyadav0307@gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
Date: Fri, 11 Dec 2026 18:31:53 +0100
Message-ID: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
References:
 <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 8. december 2026 ob 03:19:39 Srednjeevropski standardni =C4=8Das=
 je Rajan Yadav via B4 Relay napisal(a):
> From: Rajan Yadav <rajanyadav0307@gmail.com>
>=20
> The KickPi K5C is a Single Board Computer (SBC).
> It uses an Allwinner A133.
> Add a device tree for PCB V1.3.
>=20
> Features:
> - 2 GB DDR3, 8-bit eMMC (HS200), microSD (card detect on PF6)
> - the AXP707 PMIC, DCDC2 + DCDC3 in dual phase for CPU
> - HYM8563 RTC on I2C3 (PH12/PH13)
> - power input: 12V jack or USB-C (5V)
> - 2 USB-A ports are behind a USB hub, power switch on PL8
> - blue status LED on PL10
> - debug UART on PB9/PB10
>=20
> The values come from board schematic V1.3.
> Checked them on the running board; register reads and the tests
> (eMMC, SD, USB, RTC, LED).
>=20
> Not described yet:
> - Ethernet: V1.3 schematic shows a Realtek RTL8211F PHY;
>   this board has a Maxio MAE0621A-Q2C (PHY ID 0x7b744411);
>   so left out for now.
> - Wi-Fi/BT module on MMC1
> - USB data on the USB-C port (not yet tested)
> - RTC alarm interrupt
> - display, camera, audio, IR, fan, battery
>=20
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@ar=
m.com/
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v3:
> - empty lines before the status were removed in
>   &i2c3, &mmc0, &mmc2, &uart0 and &usbphy as asked
>   by Andre
> - long comment on ALDO3 dropped;
>   PL supply shown as comment in &r_pio (Andre)
> - Andre's Reviewed-by was added
>=20
> Anthropic's Claude Code (Opus 5.5) removed the empty lines,
> moved ALDO3 comment into &r_pio, added Andre's Reviewed-by,
> re-ran dtbs_check, a W=3D1 build and checkpatch.
> I reviewed the code line by line, ensuring
> correctness and purpose of change.
> I tested it on my K5C board.
>=20
> Changes in v2:
> - rebased on next-20261127; DTS unchanged
> - dropped the AXP707/AXP803 explanation (Andre)
> - corrected Ethernet note: v1 only discussed Maxio PHY,
>   now it also says schematic's RTL8211F (Andre).
> - moved AI note below "---" line
>=20
> Anthropic's Claude Code (Opus 5.5) drafted board file and Makefile in v1
> from board schematic (V1.3), KickPi's documentation,
> vendor's device tree (only for reference values), board measurements.
> For v2 it rebased the patch onto next-20261127;
> ran dtbs_check, a W=3D1 build and checkpatch.
> I reviewed the code line by line, ensuring correctness and purpose
> of change. I tested it on my K5C board.
> ---
>  arch/arm64/boot/dts/allwinner/Makefile             |   1 +
>  .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 226 +++++++++++++++=
++++++
>  2 files changed, 227 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index d1f768dd6461..43c347ce1300 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -25,6 +25,7 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a64-teres-i.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h64-remix-mini-pc.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a100-allwinner-perf1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-helperboard.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-kickpi-k5c.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-liontron-h-a133l.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-teclast-p80.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h5-bananapi-m2-plus.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/a=
rch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> new file mode 100644
> index 000000000000..75ea2a107481
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> @@ -0,0 +1,226 @@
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
> +	model =3D "KickPi K5C";
> +	compatible =3D "kickpi,k5c", "allwinner,sun50i-a133";
> +
> +	aliases {
> +		serial0 =3D &uart0;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};
> +
> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led {
> +			function =3D LED_FUNCTION_STATUS;
> +			color =3D <LED_COLOR_ID_BLUE>;
> +			gpios =3D <&r_pio 0 10 GPIO_ACTIVE_HIGH>; /* PL10 */
> +		};
> +	};
> +
> +	reg_usb1_vbus: regulator-usb1-vbus {
> +		/* USB-A port power switch, also powers the on-board USB hub */
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpio =3D <&r_pio 0 8 GPIO_ACTIVE_HIGH>; /* PL8 */
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "usb1-vbus";
> +		vin-supply =3D <&reg_vcc5v>;
> +	};
> +
> +	reg_vcc5v: regulator-vcc5v {
> +		/* 5V rail, powered from the USB-C port or the 12V DC jack */
> +		compatible =3D "regulator-fixed";
> +		regulator-always-on;
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "vcc-5v";
> +	};
> +};
> +
> +&cpu0 {
> +	cpu-supply =3D <&reg_dcdc2>;
> +};
> +
> +&ehci1 {
> +	status =3D "okay";
> +};
> +
> +&i2c3 {
> +	pinctrl-0 =3D <&i2c3_ph_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	rtc@51 {
> +		compatible =3D "haoyu,hym8563";
> +		reg =3D <0x51>;
> +		#clock-cells =3D <0>;
> +	};
> +};
> +
> +&mmc0 {
> +	bus-width =3D <4>;
> +	cd-gpios =3D <&pio 5 6 GPIO_ACTIVE_LOW>; /* PF6 */
> +	disable-wp;
> +	vmmc-supply =3D <&reg_dcdc1>;
> +	status =3D "okay";
> +};
> +
> +&mmc2 {
> +	bus-width =3D <8>;
> +	cap-mmc-hw-reset;
> +	mmc-ddr-1_8v;
> +	mmc-hs200-1_8v;
> +	non-removable;
> +	vmmc-supply =3D <&reg_dcdc1>;
> +	vqmmc-supply =3D <&reg_eldo1>;
> +	status =3D "okay";
> +};
> +
> +&ohci1 {
> +	status =3D "okay";
> +};
> +
> +&pio {
> +	vcc-pb-supply =3D <&reg_dcdc1>;
> +	vcc-pc-supply =3D <&reg_eldo1>;
> +	vcc-pd-supply =3D <&reg_dcdc1>;
> +	vcc-pe-supply =3D <&reg_dldo2>;
> +	vcc-pf-supply =3D <&reg_dcdc1>;
> +	vcc-pg-supply =3D <&reg_dldo1>;
> +	vcc-ph-supply =3D <&reg_dcdc1>;
> +};
> +
> +&r_i2c0 {
> +	status =3D "okay";
> +
> +	axp803: pmic@34 {
> +		compatible =3D "x-powers,axp803";
> +		reg =3D <0x34>;
> +		interrupt-parent =3D <&r_intc>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
> +&r_pio {
> +	/*
> +	 * PL0/PL1 are the I2C connection to the PMIC, so this would
> +	 * create a circular dependency:
> +	 * vcc-pl-supply =3D <&reg_aldo3>;
> +	 */
> +};
> +
> +#include "axp803.dtsi"
> +
> +&reg_aldo1 {
> +	/* AVCC, PLL and DRAM 1.8V */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pll-avcc";
> +};
> +
> +/* ALDO2 is for LPDDR and not used with the DDR3 on this board */
> +
> +&reg_aldo3 {
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <3300000>;
> +	regulator-max-microvolt =3D <3300000>;
> +	regulator-name =3D "vcc-pl";
> +};
> +
> +&reg_dcdc1 {
> +	/* SoC I/O, USB analog, eMMC and SD card */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <3300000>;
> +	regulator-max-microvolt =3D <3300000>;
> +	regulator-name =3D "vcc-3v3";
> +};
> +
> +&reg_dcdc2 {
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <810000>;
> +	regulator-max-microvolt =3D <1200000>;
> +	regulator-name =3D "vdd-cpux";
> +};
> +
> +/* DCDC3 runs in dual phase with DCDC2 for VDD-CPUX and has no node */
> +
> +&reg_dcdc4 {
> +	/* VDD-SYS, also used as VDD-USB */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <950000>;
> +	regulator-max-microvolt =3D <950000>;
> +	regulator-name =3D "vdd-sys";
> +};
> +
> +&reg_dcdc5 {
> +	/* DDR3 */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <1500000>;
> +	regulator-max-microvolt =3D <1500000>;
> +	regulator-name =3D "vcc-dram";
> +};
> +
> +/* DCDC6 is not connected */
> +&reg_dcdc6 {
> +	status =3D "disabled";
> +};

This node is redundant.

Best regards,
Jernej

> +
> +&reg_dldo1 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pg";
> +};
> +
> +&reg_dldo2 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pe";
> +};
> +
> +&reg_eldo1 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pc";
> +};
> +
> +&reg_fldo1 {
> +	/* VDD-CPUS */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <900000>;
> +	regulator-max-microvolt =3D <900000>;
> +	regulator-name =3D "vdd-cpus";
> +};
> +
> +&uart0 {
> +	pinctrl-0 =3D <&uart0_pb_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +};
> +
> +&usb_power_supply {
> +	status =3D "okay";
> +};
> +
> +&usbphy {
> +	usb1_vbus-supply =3D <&reg_usb1_vbus>;
> +	status =3D "okay";
> +};
>=20
>=20





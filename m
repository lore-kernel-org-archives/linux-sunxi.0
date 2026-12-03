Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311279;
	b=nEWn1oFvroMNCIaHx7AkazvJ2a9Cs1dpYmEdFNJVVP+PYF1SlsVKQjw3NLBlYwicuPbP
	 x6O6k8eWopzreHztk74A2ghGmLEmVX9Dw1T0O12vcW7RO3K9mo5YMLv6iA987vd9q1p50
	 rBk076xnZR0MRJoMyNamZyR/IWCtiohd00y6SryZ4Vt27RCSg7cyPwoPGayvgNesIe7Mv
	 nxl8ZHy+mv2lSKMJ3vprL9OLPkrSOeXx5EI9GH0gTxclQzRlrdQJ8/QdTa60VCbNb4leN
	 2V7AeH8xH2n+h4um/48w6CKw4D+wp2oNx3mU1sxQhH/UQkVRbegnn2yHbZgcUERoEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311279;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d70zkISP+0fivUQSBfUs5Z7UVY/LH9lYXZkImucZUBs=;
	b=c9gr44QxYkxmofD0Kvm4qyybv2AiCIT4GGekye1SqaASZAm9VoGvh5be/K8k5IaMDdDx
	 Z3dyj+Kr7yVhxYdy3khOhoO9wKYBcbcVk4ksNbTxthqm8NaMKsV/YBbwRKpo17E6zkcnX
	 +vq3YxgnpyAy+xJlK8GMU8ROuEkTV76mdprF/REf5QKCBqpKm+33QHKislDYlZOVRsflt
	 MInagakY8R8lfptmMP+4YgEfoHCmESJU6PYYOMz03LB7gYklb3LR7dP2XTIySdVr7QJCI
	 lwFUaN16RXdY7CReeX3ujOghdLMJjR96kbB9aVk7bOM+xdurbYHMEQ/x+QYA1W1ZH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJDjNSUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DF3606A322
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJDjNSUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA4C1F00923
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 15:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311279;
	bh=d70zkISP+0fivUQSBfUs5Z7UVY/LH9lYXZkImucZUBs=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=RJDjNSUxIeToP0GUgPKZirqoUR/Fg/cIQ6ueL3Vn9pVOnjseEPDNj7ZT4KZ18W+ka
	 qeiOl6U/hPO1IcuEkYDyKwZzMXhqQmlvs8ciQcTva5OytHFwEEIt9/E5tYH+DJSWjx
	 E9ltZtfKr1ruY8WO4J0nMvhSzpfL8oTKu2pAqd5zef+cLyr/XSZwTMYkP4kH98CWui
	 KGt1HV03B2z9iwpcOMwyXIpSsWBNTvSHPuGNnnaE5r1EKZuxbFWJum6fEFf9c6BUct
	 Q4Wn+jm3ekjB4sHDaZ3r4uBTyKxXTaNx4VE+Ah8XsQKk4iUqmSVfooYc74V0R14b6r
	 zbwPTF1u/YKPg==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so115546611fa.1
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 07:21:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBLAIeWkZVNcixvQK9PjHp8cceCiSfYXCAppm931l/mRmUVzMr2OdjUT69F/+uZMY589RRKbSxDvFe/g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9mHkV3B1Y+/2HIPAI0v1ju8iUr8oh87LFcxj1oTJccrmECxP1L
	yXbkqLVqJlSc0OuvKpdPJw826S2HQYs7t4qfYwO78tLkDjIRlA8fHBDms4J4hbVHeFEFcL9uwK7
	sFJAMBEm9wYua2b70PSUWHJbVkYzj+Pg=
X-Received: by 2002:a05:651c:a0c3:10b0:3af:9509:95b1 with SMTP id
 38308e7fff4ca-3af95099631mr65615671fa.3.1796311277645; Thu, 03 Dec 2026
 07:21:17 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com>
 <0a7f4a31-81ac-44ee-8cd2-7b5526af7442@arm.com>
In-Reply-To: <0a7f4a31-81ac-44ee-8cd2-7b5526af7442@arm.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:21:05 +0900
X-Gmail-Original-Message-ID: <CAGb2v67AAb3zfMe1NEhUnGqjieYTriKcYOc65BStR8+y_6-usg@mail.gmail.com>
X-Gm-Features: Aa3M54rqb86_F4ZCwDrPzmXjhVcgTh3p8MbtnBStOZsagRoKkGIeuS-kEmS0gBQ
Message-ID: <CAGb2v67AAb3zfMe1NEhUnGqjieYTriKcYOc65BStR8+y_6-usg@mail.gmail.com>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
To: Andre Przywara <andre.przywara@arm.com>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>, robh@kernel.org, krzk+dt@kernel.org, 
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

On Fri, Nov 27, 2026 at 9:24=E2=80=AFAM Andre Przywara <andre.przywara@arm.=
com> wrote:

[...]

> > +     /* AXP318W PS output, routed back to the PMIC and to UP11. */
> > +     reg_ps: regulator-ps-output {
> > +             compatible =3D "regulator-fixed";
> > +             regulator-name =3D "ps-output";
> > +             regulator-always-on;
> > +             vin-supply =3D <&reg_vcc5v0_sys>;
> > +     };
> > +
> > +     reg_vcc5v0_sys: regulator-vcc5v0-sys {
> > +             compatible =3D "regulator-fixed";
> > +             regulator-name =3D "vcc5v0-sys";
> > +             regulator-min-microvolt =3D <5000000>;
> > +             regulator-max-microvolt =3D <5000000>;
> > +             regulator-always-on;
> > +     };
>
> I understand that Chen-Yu somewhat suggested that, but it still looks
> odd to have these two regulators. I don't think we have that for any
> other board, even though most use a very similar connection.
> Chen-Yu, is that what you thought of? Is that the model we should go
> forward with from now on?

On older PMICs when they also had a battery charger or dual inputs, PS
could come from either ACIN (IIRC the name) or VBUS or the battery. It's
like an internal switch / mux / power blender, but it doesn't have real
regulation. But then they fed the regulators directly within the chip.

Whereas on this PMIC the inputs to the regulator banks are separated and
on the outside. I know it looks kind of weird but there really is an extra
stage between. And we would probably want to model it correctly if some
regulator banks come from vcc5v0 directly while others come from PS.

Ideally the PS regulator would actually live under the PMIC though.


ChenYu

> > +};
> > +
> > +&cpu0 {
> > +     cpu-supply =3D <&reg_dcdc5>;
> > +};
> > +
> > +&cpu1 {
> > +     cpu-supply =3D <&reg_dcdc5>;
> > +};
> > +
> > +&cpu2 {
> > +     cpu-supply =3D <&reg_dcdc5>;
> > +};
> > +
> > +&cpu3 {
> > +     cpu-supply =3D <&reg_dcdc5>;
> > +};
> > +
> > +&cpu4 {
> > +     cpu-supply =3D <&reg_dcdc5>;
> > +};
> > +
> > +&cpu5 {
> > +     cpu-supply =3D <&reg_dcdc5>;
> > +};
> > +
> > +&cpu6 {
> > +     cpu-supply =3D <&reg_dcdc3>;
> > +};
> > +
> > +&cpu7 {
> > +     cpu-supply =3D <&reg_dcdc3>;
> > +};
> > +
> > +&hosc {
> > +     clock-frequency =3D <26000000>;
> > +};
> > +
> > +&i2c0 {
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&i2c0_pg_pins>;
> > +     status =3D "okay";
> > +
> > +     eeprom@50 {
> > +             compatible =3D "belling,bl24c16f", "atmel,24c16";
> > +             reg =3D <0x50>;
> > +             pagesize =3D <16>;
> > +             vcc-supply =3D <&reg_aldo1>;
> > +             wp-gpios =3D <&pio 2 7 GPIO_ACTIVE_LOW>; /* PC7 via Q2 */
> > +     };
> > +};
> > +
> > +&mmc0 {
> > +     bus-width =3D <4>;
> > +     cap-mmc-highspeed;
> > +     cap-sd-highspeed;
> > +     cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_DOWN)>;
>
> Since the Allwinner GPIO notation with bank and pin number is hard to
> read, we always add the pin name (PF6) as a comment, see other .dts files=
.
>
> > +     disable-wp;
> > +     no-1-8-v;
> > +     vmmc-supply =3D <&reg_swout2>;
> > +     status =3D "okay";
> > +};
> > +
> > +&pio {
> > +     vcc-pb-supply =3D <&reg_swout2>;  /* via VCC-IO */
> > +     vcc-pc-supply =3D <&reg_cldo5>;
> > +     vcc-pd-supply =3D <&reg_swout1>;
> > +     vcc-pe-supply =3D <&reg_bldo1>;
> > +     /* PF uses VCC-IO at 3.3 V, with CLDO5 as the 1.8 V input. */
> > +     vcc-pf-supply =3D <&reg_swout2>;
> > +     vcc-pg-supply =3D <&reg_aldo1>;
> > +     vcc-ph-supply =3D <&reg_swout2>;
> > +     vcc-pj-supply =3D <&reg_swout1>;
> > +     vcc-pk-supply =3D <&reg_bldo1>;
> > +};
> > +
> > +&r_i2c0 {
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&r_i2c0_pl_pins>;
> > +     status =3D "okay";
> > +
> > +     axp318w: pmic@36 {
> > +             compatible =3D "x-powers,axp318w";
> > +             reg =3D <0x36>;
> > +             interrupt-parent =3D <&nmi_intc>;
> > +             interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;
> > +             interrupt-controller;
> > +             #interrupt-cells =3D <1>;
> > +
> > +             aldo156in-supply =3D <&reg_ps>;
> > +             aldo234in-supply =3D <&reg_aldo1>;
> > +             bldoin-supply =3D <&reg_ldo_input>;
> > +             cldoin-supply =3D <&reg_ldo_input>;
> > +             dldoin-supply =3D <&reg_ps>;
> > +             eldoin-supply =3D <&reg_dcdc9>;
> > +             ips-supply =3D <&reg_ps>;
> > +             vin19-supply =3D <&reg_ps>;
> > +             vin23-supply =3D <&reg_ps>;
> > +             vin45-supply =3D <&reg_ps>;
> > +             vin678-supply =3D <&reg_ps>;
> > +
> > +             regulators {
> > +                     reg_aldo1: aldo1 {
> > +                             /* Port L powers the PMIC's own I2C bus. =
*/
> > +                             regulator-name =3D "vcc-pl";
> > +                             regulator-min-microvolt =3D <3300000>;
> > +                             regulator-max-microvolt =3D <3300000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_bldo1: bldo1 {
> > +                             regulator-name =3D "vcc-pe-pk-mcsi";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                     };
> > +
> > +                     reg_bldo2: bldo2 {
> > +                             regulator-name =3D "vcc-lvds0";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                     };
> > +
> > +                     reg_cldo1: cldo1 {
> > +                             regulator-name =3D "vdd18-lpddr";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_cldo2: cldo2 {
> > +                             regulator-name =3D "vcc18-hdmi";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                     };
> > +
> > +                     reg_cldo3: cldo3 {
> > +                             regulator-name =3D "vcc-pll-dram";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_cldo5: cldo5 {
> > +                             regulator-name =3D "vcc18-pc-comb0";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                     };
> > +
> > +                     reg_dcdc1: dcdc1 {
> > +                             /* Board 3.3 V loads and the SWOUT1/2 inp=
ut. */
> > +                             regulator-name =3D "vcc-3v3";
> > +                             regulator-min-microvolt =3D <3300000>;
> > +                             regulator-max-microvolt =3D <3300000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_dcdc2: dcdc2 {
> > +                             /* System and DRAM core/PHY supply. */
> > +                             regulator-name =3D "vdd-sys";
> > +                             regulator-min-microvolt =3D <800000>;
> > +                             regulator-max-microvolt =3D <800000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_dcdc3: dcdc3 {
> > +                             /* Powers the running Cortex-A76 CPUs. */
> > +                             regulator-name =3D "vdd-cpub";
> > +                             regulator-min-microvolt =3D <800000>;
> > +                             regulator-max-microvolt =3D <1050000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_dcdc4: dcdc4 {
> > +                             regulator-name =3D "vdd-gpu";
> > +                             regulator-min-microvolt =3D <800000>;
> > +                             regulator-max-microvolt =3D <960000>;
> > +                     };
> > +
> > +                     reg_dcdc5: dcdc5 {
> > +                             /* Powers the running Cortex-A55 CPUs. */
> > +                             regulator-name =3D "vdd-cpul";
> > +                             regulator-min-microvolt =3D <800000>;
> > +                             regulator-max-microvolt =3D <1050000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_dcdc6: dcdc6 {
> > +                             /* DRAM PHY and LPDDR4X/LPDDR5 VDDQ (via =
RP15). */
> > +                             regulator-name =3D "vcc-draml";
> > +                             regulator-min-microvolt =3D <500000>;
> > +                             regulator-max-microvolt =3D <600000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_dcdc7: dcdc7 {
> > +                             /* DRAM PHY and LPDDR5 VDD2H (VCC-DRAM). =
*/
> > +                             regulator-name =3D "vcc-dram";
> > +                             regulator-min-microvolt =3D <1050000>;
> > +                             regulator-max-microvolt =3D <1100000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_dcdc9: dcdc9 {
> > +                             regulator-name =3D "eldo-input";
> > +                             regulator-min-microvolt =3D <1240000>;
> > +                             regulator-max-microvolt =3D <1240000>;
> > +                     };
> > +
> > +                     reg_dldo1: dldo1 {
> > +                             /* SoC eFuse supply has no SID regulator =
consumer. */
> > +                             regulator-name =3D "vcc-efuse";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_eldo1: eldo1 {
> > +                             regulator-name =3D "vdd2l-lpddr";
>
> So I saw the same issue on the A7A, also with LPDDR5: the schematic says
> 0.9V, but at boot time it was 1.075V. The kernel corrected it to 0.9V,
> without apparent problems, but I didn't stress it at all, so can't say
> whether this is stable. Various LPDDR5 datasheets suggests VDD2L should
> be 0.9V, or at least in the range between 0.87V and 0.97V, though in
> some configurations it can also be tied to VDD2H at 1.05V.
> So we are none the wiser, I guess, it would be good to figure out what
> the PMIC reset value is for ELDO1, so to know whether it's the
> vendors(?) DRAM init that deliberately programs EDLO1 to 1.075V, or if
> it's just left untouched.
>
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_eldo6: eldo6 {
> > +                             /* Standby CPU and USB supply. */
> > +                             regulator-name =3D "vdd-cpus";
> > +                             regulator-min-microvolt =3D <800000>;
> > +                             regulator-max-microvolt =3D <800000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_rtc_ldo: rtc-ldo {
> > +                             regulator-name =3D "vcc-rtc";
> > +                             regulator-min-microvolt =3D <1800000>;
> > +                             regulator-max-microvolt =3D <1800000>;
> > +                             regulator-always-on;
> > +                     };
> > +
> > +                     reg_swout1: swout1 {
> > +                             regulator-name =3D "vcc33-lcd";
> > +                     };
> > +
> > +                     reg_swout2: swout2 {
> > +                             /* VCC-IO to the console and microSD. */
>
> I guess you mean "GPIO headers" instead of console?
>
> Cheers,
> Andre
>
> > +                             regulator-name =3D "vcc-io-card";
> > +                             regulator-always-on;
> > +                     };
> > +             };
> > +     };
> > +};
> > +
> > +&r_pio {
> > +     /* PL powers the PMIC bus itself; firmware must keep ALDO1 enable=
d. */
> > +     vcc-pm-supply =3D <&reg_aldo1>;
> > +};
> > +
> > +&rtc {
> > +     clocks =3D <&r_ccu CLK_BUS_R_RTC>, <&hosc>, <&r_ccu CLK_R_AHB>,
> > +              <&osc32k>;
> > +     clock-names =3D "bus", "hosc", "ahb", "ext-osc32k";
> > +};
> > +
> > +&uart0 {
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&uart0_pb_pins>;
> > +     status =3D "okay";
> > +};
>
>

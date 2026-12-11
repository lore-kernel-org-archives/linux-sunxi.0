Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032738;
	b=hcSne+SuT2ogijl3NzfvVmlUh39HplOjNRcdSz/cedJQq9weEQPHXTWh5tN79T9Smgwm
	 jcPuiuS8JZKlE3csFHbN1Brusup3VKj0NfYtyQ/Ejktkr5/IKVN9goUvaiz4JnZ78NKKs
	 6k0iuufI44kcMHzCZ7Ysuo2304YVy6nd5YZyBv0Pg8Fix++r055uSKTmF2u/fdMStlfTh
	 yAvU1MO3Fhb8FYA1mvceso5EscvF/tNFyaZz741XuHay8oWizl07ky3PCfCalHa6Ty/v4
	 BiI67UxicEYipQEQrkEFpVOlTrAz6f+jGS++mQq1bB3veNfkgBWsQMkChMFR6nJAlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032738;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=4csH+4T+1kMyiaDdG/G0IfC05IPYpDp2IKkymk4ZddA=;
	b=gCVmeTqVS9JAI1UhlgYDbCcZAtnghCBwzz3PzEGkTjE4D68MZ1E9Mc8w8jIf69OgHE5D
	 J2w9csFNcRcAt3RaXbwrtU2PZdfAB10echPsso4/6xNAKhtNDYV1oZgx5GPnba+CMVEiR
	 qonTxCUP1s+HEgvAWtmaunl88KKkTuNVJTiSdZw5jRTIi4GhvewtKZ1Ocrjb8cX0xc/Xi
	 KzKfdNNzCLyPpQkXQXGLi4lJGhqws6xbd8FzGj8j3UhQPGFxnKhaNNIkXvF2cbDax/RWO
	 gGz54vref/ve/RL7qocnuTmORSB/u8tvAwkkbP6at8Zqbk37FNreX1kvvQET26DwCqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="XiunPX/+";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705CF606A31D;
	Fri, 11 Dec 2026 23:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=XiunPX/+
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id A28574015B;
	Sat, 12 Dec 2026 10:45:32 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797032732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4csH+4T+1kMyiaDdG/G0IfC05IPYpDp2IKkymk4ZddA=;
	b=XiunPX/+UWzKiNgSvKv+qXDcbOyk9uA9k8EJJdTxmFtBIbrIccg1Zl60TXyL3ZPkjugBls
	geVGFOSTzVd386tmmIA7FPXbkN6y1Ifz5PpM8z0oYE/qW8Pfej9bNjvCHXFV7aWmRTn7ri
	kdcGRwM4N8jTSwR1Kofy8KGKaUm9ggTUhjmVs+ScUnTWSfKGV4gy11w5u+61uA4RU8AI29
	xmQxPI7cSPn349lwi02D5I8jSHxUMyGa1fmJ+DNakbEdfwAN35p4+z8+JUF3eKUEq6bDMA
	XCm4/TsZTrvWtdTp3hAdPqn0i9IWO7BumuDcF0B+qQR+TEobjM50MNozi7J3sQ==
Message-ID: <82c6ecf3a7ee678f8e400897535259674a4251f9.camel@d-silva.org>
Subject: Re: [PATCH v4 2/2] arm64: dts: allwinner: Add Xunlong OrangePi 4
 Pro board
From: Alastair D'Silva <alastair@d-silva.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 12 Dec 2026 10:45:32 +1100
In-Reply-To: <sashiko-outbox-262964@kernel.org>
References: <20261211085430.3084217-1-alastair@d-silva.org>
	 <20261211085430.3084217-3-alastair@d-silva.org>
	 <sashiko-outbox-262964@kernel.org>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 09:10 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] arm64: dts: allwinner: bldo3/bldo4 voltages contradict 0.8V
> =C2=A0 rail names
> - [Medium] arm64: dts: allwinner: vcc-efuse (dldo1) omits
> =C2=A0 regulator-always-on
> - [Low] arm64: dts: allwinner: SoC pinmux node r_i2c2_pl_pins defined in
> =C2=A0 board DTS
> --
>=20
> commit 6c36d6c39127557f20a08cbdc1a350c840776980
> Author: Alastair D'Silva <alastair@d-silva.org>
>=20
> arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board
>=20
> This commit adds the initial devicetree for the Xunlong OrangePi 4 Pro
> board, enabling UART0, MMC0, the AXP318W PMIC and its regulators on
> R-I2C0, the HYM8563 RTC on R-I2C2, and the status LED.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.d=
ts
> > b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> > new file mode 100644
> > index 0000000000000..1af2c4370eaa8
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> > @@ -0,0 +1,371 @@
>=20
> [ ... ]
>=20
> > + bldo3 {
> > + regulator-name =3D "vdd08-ufs";
> > + regulator-min-microvolt =3D <1200000>;
> > + regulator-max-microvolt =3D <1200000>;
> > + };
> > +
> > + bldo4 {
> > + regulator-name =3D "vdd08-hdmi";
> > + regulator-min-microvolt =3D <1800000>;
> > + regulator-max-microvolt =3D <1800000>;
> > + };
>=20
> [Severity: High]
> Are the voltages on bldo3 (1.2 V) and bldo4 (1.8 V) right for rails named
> vdd08-ufs and vdd08-hdmi?

Re-checking the V1.3.2 schematic, VDD08-UFS and VDD08-HDMI
are both supplied by DCDC2 (0.8 V), not BLDO3/BLDO4:
- bldo3 is unconnected -> changed to empty `bldo3 { };`.
- bldo4 supplies VCC-1V8-AUDIO at 1.8 V -> voltage is correct; renamed
  to "vcc18-audio".
- bldo5 supplies VCC-PG at 1.8 V -> voltage is correct; renamed to
  "vcc-pg".

I also fixed cldo4 (unconnected -> `cldo4 { };`) and aligned the
remaining bank supplies (vcc-pg, vcc-ph, vcc-pi, vcc-pj, vcc-pm) with
the schematic.

>=20
> cldo2 already defines vcc18-hdmi at 1.8 V, which points to bldo3 and
> bldo4 being 0.8 V rails.=C2=A0 With both min and max voltages set,
> machine_constraints_voltage() reprograms both outputs at PMIC probe even
> without consumers, risking overvoltage damage to the SoC.
>=20
> If the schematic really wires 1.2 V and 1.8 V there instead, the vdd08-*
> regulator names should be updated to match.
>=20
> [ ... ]
>=20
> > + dldo1 {
> > + regulator-name =3D "vcc-efuse";
> > + regulator-min-microvolt =3D <1800000>;
> > + regulator-max-microvolt =3D <1800000>;
> > + };
>=20
> [Severity: Medium]
> Should dldo1 (vcc-efuse) have regulator-always-on?
>=20

Yes, added `regulator-always-on;` to dldo1.

> Without a consumer or regulator-always-on, regulator_late_cleanup()
> disables dldo1 30 seconds after late_initcall_sync() if firmware left it
> enabled.
>=20
> Because the allwinner,sun60i-a733-sid binding has no supply property and
> sunxi_sid.c requests no regulator, powering off vcc-efuse can break later
> SID/eFuse reads.=C2=A0 The sibling sun60i-a733 Cubie boards all keep dldo=
1
> marked regulator-always-on for this reason.
>=20
> [ ... ]
>=20
> > +&r_pio {
> > + /*
> > + * Specifying the supply would create a circular dependency.
> > + * vcc-pl-supply =3D <&reg_aldo1>;
> > + */
> > + vcc-pm-supply =3D <&reg_aldo1>;
> > +
> > + r_i2c2_pl_pins: r-i2c2-pl-pins {
> > + pins =3D "PL10", "PL11";
> > + function =3D "r_i2c2";
> > + allwinner,pinmux =3D <3>;
> > + };
> > +};
>=20
> [Severity: Low]
> Should r_i2c2_pl_pins live in sun60i-a733.dtsi with /omit-if-no-ref/
> rather than in the board DTS?
>=20
> All other Allwinner arm64 peripheral pinmux groups, including
> r_i2c1_pl_pins, are defined in the shared SoC dtsi.=C2=A0 Keeping this on=
e in
> the board file means future A733 boards using r_i2c2 on PL10/PL11 would
> have to duplicate it or modify this file to avoid label collisions.

Agreed. Since sun60i-a733.dtsi is still in flight, I will coordinate
moving `r_i2c2_pl_pins` into sun60i-a733.dtsi (with `/omit-if-no-ref/`)
or move it once the SoC DTSI lands.

These fixes are queued locally. Because bldo3 is unconnected and
bldo4/bldo5 already use 1.8 V, I will hold off on sending v5 until
further reviews are received.

--=20
Alastair D'Silva

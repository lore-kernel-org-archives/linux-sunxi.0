Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980229;
	b=luWcguwg748lSy/jWH99XWn9Vn/bUF7ljRlnBvCM9yPUeZ7zw+pyNCjxSaUxhnfEgVSW
	 HcSFir4xPA/Rs810LNz7Es6OG2L86Ei4SX7E/L+4f4YOqQsk63ml09wmoGMgo1koa6oiD
	 LfuiAymYlr+hwO6PAMdkFrHic6NvXjdJLd5ELJudie4OeXoRdcjsENvI1yaOECefSxTTd
	 1xi00fwB4grqcrBTGLyDoU5/pA1kqIeJc8ybHz7Miw834p3DhsF2q7E2mnlVLoYZ5rQ/a
	 63h3vzmEy94w5zEb86GaXZcsn9I5dPteHFH3zz/nu4GaYbKEXfMj2FW/Tloo5F9W22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D1qZ4589OKRw3J7QY4Vz8naJ0ay26OlS7WJ7XakL9VY=;
	b=2r3uQ6qenPApbHh91J5572vxD5OetA/dlxpV927eG0hwVV5OW6Cuvm/Je0sXp49ap4z7
	 IwB0YRpQqW9NA70ve04JBciEll7yCSgH6kRfC3j39aSsqV8f1CA9ew/k6oJu25XY9Hq3y
	 KnFc5/Px4UldCHvy0MNZluu+n/LYgGiUCQepf7Hy9CILE0Et9u9kd4LnBxD10Ns+/20s/
	 WdHcCMuZes7CCcclJ5O0fVe5Wsg7ev8kPDhiWIhI1NmsZiSNmTYmd6uEcPm7CnmD7JvXp
	 s3szmBFfGhPtZNVHbTcff7qdbkpbcmtmdPEM/4zIOMpeZsjXnT4RmoKJ5ySryscHn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUKFB0Zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D820606A325;
	Fri, 11 Dec 2026 09:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUKFB0Zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8201F00A07;
	Fri, 11 Dec 2026 09:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980228;
	bh=D1qZ4589OKRw3J7QY4Vz8naJ0ay26OlS7WJ7XakL9VY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUKFB0ZcboHI59uFMGf9sEABRkvcFZM4PP40iT6iKVWlwrMyYUJxFxO8DRVtoohEG
	 wUDTTzBCCn3CgEAM1lqkl20k+TFwhKf+HpseaLEW5PwCnHcnBgENQZY3I/Lwz4kDPL
	 Ts7Tn/fTMN7WniocjQ3ilolfJqr7oysIiGj6RFB38eLvhBgYrmMaaYNmBL5FmFf0mJ
	 l4Prz1zisMCBuQCfbpPAO61+SKj0JyqH2fHnAmfbNZodc42OwvD7DmKPeHpltxSiYw
	 RVye5+intURcYOU6pp4PRhKw+vbDiuPLtEF1cEdQZX926yPPB13qkUDho5WBAR0R24
	 M/zqWseQ0lw2A==
Message-ID: <sashiko-outbox-262964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: allwinner: Add Xunlong OrangePi 4
 Pro board
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxhc3RhaXIgRCdTaWx2YQ==?= <alastair@d-silva.org>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211085430.3084217-3-alastair@d-silva.org>
References: <20261211085430.3084217-1-alastair@d-silva.org>
 <20261211085430.3084217-3-alastair@d-silva.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:10:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: allwinner: bldo3/bldo4 voltages contradict 0.8V
  rail names
- [Medium] arm64: dts: allwinner: vcc-efuse (dldo1) omits
  regulator-always-on
- [Low] arm64: dts: allwinner: SoC pinmux node r_i2c2_pl_pins defined in
  board DTS
--

commit 6c36d6c39127557f20a08cbdc1a350c840776980
Author: Alastair D'Silva <alastair@d-silva.org>

arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board

This commit adds the initial devicetree for the Xunlong OrangePi 4 Pro
board, enabling UART0, MMC0, the AXP318W PMIC and its regulators on
R-I2C0, the HYM8563 RTC on R-I2C2, and the status LED.

> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts=
 b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> new file mode 100644
> index 0000000000000..1af2c4370eaa8
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> @@ -0,0 +1,371 @@

[ ... ]

> +			bldo3 {
> +				regulator-name =3D "vdd08-ufs";
> +				regulator-min-microvolt =3D <1200000>;
> +				regulator-max-microvolt =3D <1200000>;
> +			};
> +
> +			bldo4 {
> +				regulator-name =3D "vdd08-hdmi";
> +				regulator-min-microvolt =3D <1800000>;
> +				regulator-max-microvolt =3D <1800000>;
> +			};

[Severity: High]
Are the voltages on bldo3 (1.2 V) and bldo4 (1.8 V) right for rails named
vdd08-ufs and vdd08-hdmi?

cldo2 already defines vcc18-hdmi at 1.8 V, which points to bldo3 and
bldo4 being 0.8 V rails.  With both min and max voltages set,
machine_constraints_voltage() reprograms both outputs at PMIC probe even
without consumers, risking overvoltage damage to the SoC.

If the schematic really wires 1.2 V and 1.8 V there instead, the vdd08-*
regulator names should be updated to match.

[ ... ]

> +			dldo1 {
> +				regulator-name =3D "vcc-efuse";
> +				regulator-min-microvolt =3D <1800000>;
> +				regulator-max-microvolt =3D <1800000>;
> +			};

[Severity: Medium]
Should dldo1 (vcc-efuse) have regulator-always-on?

Without a consumer or regulator-always-on, regulator_late_cleanup()
disables dldo1 30 seconds after late_initcall_sync() if firmware left it
enabled.

Because the allwinner,sun60i-a733-sid binding has no supply property and
sunxi_sid.c requests no regulator, powering off vcc-efuse can break later
SID/eFuse reads.  The sibling sun60i-a733 Cubie boards all keep dldo1
marked regulator-always-on for this reason.

[ ... ]

> +&r_pio {
> +	/*
> +	 * Specifying the supply would create a circular dependency.
> +	 *	vcc-pl-supply =3D <&reg_aldo1>;
> +	 */
> +	vcc-pm-supply =3D <&reg_aldo1>;
> +
> +	r_i2c2_pl_pins: r-i2c2-pl-pins {
> +		pins =3D "PL10", "PL11";
> +		function =3D "r_i2c2";
> +		allwinner,pinmux =3D <3>;
> +	};
> +};

[Severity: Low]
Should r_i2c2_pl_pins live in sun60i-a733.dtsi with /omit-if-no-ref/
rather than in the board DTS?

All other Allwinner arm64 peripheral pinmux groups, including
r_i2c1_pl_pins, are defined in the shared SoC dtsi.  Keeping this one in
the board file means future A733 boards using r_i2c2 on PL10/PL11 would
have to duplicate it or modify this file to avoid label collisions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085430.3084=
217-1-alastair@d-silva.org?part=3D2

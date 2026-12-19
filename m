Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712865;
	b=F1B+QPaV9YMqCfyBER5AK9WIx91o8/1Kspk+NHFV1D6vOSyoK6jvrATLE954qPWmDV0V
	 v2yI0lhIlvbW1AcSsBHJ08ClauFgbd/WRSLj+gdiqJ2tkmyyGWkUcWFv1JJ+Fk7aH84OY
	 yG2KFRGZ1rj2KfPbnsY7b+Sf60trJaNAo9uP+py87TgpYWkF1v403WTmSRtb1eBPtyFij
	 d8L9fOCZEB27bt+AdgnV7YRk31ItzqeNatRxPHvS6fWGdmnW3biZ0NsG+2x+UkC9yy+xu
	 +bB1JvK3CnrW3/vzeQCdTSSCGAr9pXy8aCZnOjDNzGEwutRgyVFt7uLWamWWnAbQpNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WiRVUQcY0Pjddmhk79H8k2FkWkFK4Og49sc0TLPowcM=;
	b=eYVpKv3acuZqn7ZhGTrRNeWawoeyYpmKXdXvp3zOF/ghkIPdkk/IExEm0uj+aHSoy6SR
	 4EZkpxgoucGcH8zntX7IzP4GejCQXtdYci+On2+sgdlRa/qsq2gtX8K2E2vGU4u+MSaPC
	 ZZq15fUL3HJarJRJ65DRgnB0U+p8+5XGQs48sOrORgZ29fP91SfRSFmxUx2I02PjbTA5y
	 HIFi637wibBgX+wC6k/I6j6yi/+rIRsWJwT1ljh35QeEiP9B5A9gqx55sVz+tS3spSVZa
	 YYoV1+f5j874gxeaoWrI+Z08iPmf3uwS4IXC5HFthgDOZR8oamZE7OCfDJ1S2tTXj2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+zSqjxa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC689606A32F;
	Sat, 19 Dec 2026 20:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+zSqjxa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1443A1F000D9;
	Sat, 19 Dec 2026 20:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712865;
	bh=WiRVUQcY0Pjddmhk79H8k2FkWkFK4Og49sc0TLPowcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C+zSqjxasrU1sRHoBWXPp/lDA42xucQY2Y5EtCQLxoPckOQxy1nmGX9WY6gC6h4Ph
	 OJYz/aPCPT4jda7qOa69gsEGrz5vTfvrqvYzIASjxdQZqb3HTgI2ok3EspWmFCuMnc
	 lariiXdpdim8xE376c0iNARf6UBEjW63m6BAi5CJc7GacoMJ6qLEYmIBTkcJM/xWQg
	 VpBiuo47Da3CYdZeoBI6stnhIHwBpo19Qic9lW8jjKDP4UZzW+rohg70olnDOk5DUQ
	 VNAcyS0I+ccVDp6xqkgd6D7F0fwCOJQPqvLFyOfUbJQon4oIUUl0UyztQUNcxa2SNp
	 5i0VQctzHI5wA==
Message-ID: <sashiko-outbox-279823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable
 audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Sverdlin" <alexander.sverdlin@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219203215.343285-6-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-6-alexander.sverdlin@gmail.com>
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
Date: Sat, 19 Dec 2026 20:41:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: allwinner: missing pin-switches in helperboard
  sound node
--

commit 349ecac82c0cbeb7d945b40ae4bdb8c38b475409
Author: Alexander Sverdlin <alex@sverdlin.org>

arm64: dts: allwinner: a133: helperboard: Enable audio

This commit enables the A100 audio codec and sound card on the Baijie
HelperBoard A133, wiring up the codec supplies, external speaker amplifier,
and audio routing.

> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts b/=
arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> index 694c0cacf9064..d93dcb408f4ca 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts

[ ... ]

> @@ -127,6 +138,26 @@ &rgmii0_pins {
>  	drive-strength =3D <30>;
>  };
> =20
> +&sound {
> +	simple-audio-card,name =3D "HelperBoard A133";
> +	simple-audio-card,aux-devs =3D <&speaker_amp>;
> +	simple-audio-card,widgets =3D "Headphone", "Headphone Jack",
> +				    "Microphone", "Headset Microphone",
> +				    "Microphone", "Internal Microphone",
> +				    "Speaker", "Internal Speaker";
> +	simple-audio-card,routing =3D "Headphone Jack", "HPOUTL",
> +				    "Headphone Jack", "HPOUTR",
> +				    "Speaker Amp INL", "LINEOUT",
> +				    "Speaker Amp INR", "LINEOUT",
> +				    "Internal Speaker", "Speaker Amp OUTL",
> +				    "Internal Speaker", "Speaker Amp OUTR",
> +				    "Internal Microphone", "MBIAS",
> +				    "MIC1", "Internal Microphone",
> +				    "Headset Microphone", "HBIAS",
> +				    "MIC2", "Headset Microphone";
> +	status =3D "okay";
> +};

[Severity: Medium]
Should this node declare simple-audio-card,pin-switches so userspace can
independently disable or power down the headphone and speaker paths?

In sun50i-a100-codec.c, Headphone Amp and Line Out Amp are unconditional
DAPM output drivers with no codec-level DAPM switches, and
simple-audio-amplifier controls the PB7 enable GPIO solely through DAPM
power state.

Without simple-audio-card,pin-switches, every playback stream powers on
both outputs at once and plays simultaneously through headphones and the
internal speaker, with no ALSA control to mute or power down either path
independently.

Capture likewise enables both MBIAS and HBIAS with no switch to gate an
unused microphone.  Listing "Headphone Jack" and "Internal Speaker" (and
the microphone widgets) in simple-audio-card,pin-switches would let
userspace select and power-gate each path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219203215.3432=
85-1-alexander.sverdlin@gmail.com?part=3D5

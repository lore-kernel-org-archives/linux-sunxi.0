Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965252;
	b=pnhilvhaS3OUDmuNQgHzo+ZGHjFdMoKKxwN9PZtXNTMwxSYd0pJcdqEwRqo1+HA/TEeJ
	 B0NnhzOi/TeZWcdG7lWMkfYsUvgwnb1zDxYUKLeKCkIiKCkvIGMOP8DQlbbKQ/Y/hcL04
	 VTCWrn4Ec7IPpzf9d12ptJObwRcUuiwgEdD6z0NfLrqUSvCAjYlxOcuc35F1eJYDpGR8t
	 df7M84GyilV+o6ay2csTLZBwhA8t36GQA6BmHH59zaWGSPECoIPoW2nOcLEXWhUnEvRtJ
	 SMkT75MIw3if3PTBN9ZHP5XF8zP6XPs3q/3JjjwbwSWq7T+H9jc5H7WeTZrKimOd1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EK1SiNddERhuZkuMvtfSD5csDe8DFU5CrqJhX3o2/58=;
	b=31xBtEQ9lrglTF1WJ/gFx34ORyUqt7cRG5uLrrGAwzoNA12wzMmarg9vNyHEGIhw+kgy
	 aIn68fyno5lfYkEwkT3ZpkbYNBIX2eyOgcoz1NrNKY8OxBff+6JEakEjjLVIbUURIRCF1
	 vadU6+oRN2eZNz3IDBCpy+DNqM9QmQC7199yNA2NH0sV+c2zFW3E2+tSvBVctWsBtmvxb
	 AyD8DZO0lA45XmNupz81ilbndgUBcMrB9wq5Q2xPrYOS+qAzeFzUvW8wrdziWqVTyr0U5
	 Q/kzI6TUZY9ausEMCBVSoL5JhrBMWUvzCGoWCHYJUJrB0nXLEGQYHJWTolZi7zXWerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbkQTDwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578EA606A31A;
	Fri, 11 Dec 2026 05:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbkQTDwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0264D1F00A04;
	Fri, 11 Dec 2026 05:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965252;
	bh=EK1SiNddERhuZkuMvtfSD5csDe8DFU5CrqJhX3o2/58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WbkQTDwXBRWMEWMIcsAjDEutIH1tfg/+9ruRNoutnaPobYHhImZKEcD6XvINebbN8
	 zChXS7y0aqbXrtEUDutDBqwPz/8Xc3mFTFJ80HhZqjdAt7NBaJf21PST4872BY66DH
	 oLM1dx6rhLYwbR7SKBf3wtVt6GpmBH00N4cg0dArbVylBl89G1nEy5wDstF13lTr2C
	 LWELnBELPMHDuf8IwTluUgKOI4Il3+HzL5xjG00Sn9DGLBt9bmN3I8Ldh4iOkmaGFL
	 +TzxWJtD0S+hiSTBqWGZDr5uOZQ8PuYM0VWyMVZ6MOgRtMjN8J0ihfv/30aG3N2+2G
	 rZVTZ+IpltF/Q==
Message-ID: <sashiko-outbox-262588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: allwinner: orangepi-zero2: Enable
 GPU DVFS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-h616-zero2-dt-v4-2-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
 <20261211-h616-zero2-dt-v4-2-51730d5bcd90@gmail.com>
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
Date: Fri, 11 Dec 2026 05:00:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: allwinner: orangepi-zero2: missing ramp delay on
  reg_dcdcc
--

commit 857fd603ca2ea87a64d5a5efd46142317241791e
Author: Arun Iyengar <aiyengar1990@gmail.com>

arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS

This commit includes the H616 GPU OPP table in the Orange Pi Zero2
devicetree to enable Mali-G31 GPU DVFS.

> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts=
 b/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
> index 7053b725e3b9e..cb096817c4616 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
> @@ -7,6 +7,7 @@
>
>  #include "sun50i-h616-orangepi-zero.dtsi"
>  #include "sun50i-h616-cpu-opp.dtsi"
> +#include "sun50i-h616-gpu-opp.dtsi"
>
>  / {
>  	model =3D "OrangePi Zero2";

[Severity: Medium]
Does reg_dcdcc also need a regulator-ramp-delay property now that GPU DVFS
is enabled?

reg_dcdcc omits regulator-ramp-delay, and axp806_regulators in
axp20x-regulator.c leaves ramp_delay at 0 with no settling callbacks.  When
_set_opp() scales the GPU up from 900 mV to 910-950 mV (540-600 MHz),
_regulator_set_voltage_time() returns 0 and the clock is raised immediately.

Raising the clock before the rail settles risks GPU undervoltage, hangs, or
rendering corruption.  Adding regulator-ramp-delay =3D <2500> to reg_dcdcc,=
 as
done in 6442683b687c ("arm64: dts: allwinner: h6: orangepi: Add regulator
ramp delays"), would let the supply settle before the clock increases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-h616-zero2=
-dt-v4-0-51730d5bcd90@gmail.com?part=3D2

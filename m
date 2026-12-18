Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576746;
	b=rwwOHSWSwPOlX4R67UoIWCSfD4KCHiVJ4Sg1MZzG1ToAgSTx15UPOwXgsOI+7cwMM2eu
	 rqiixseSLg+HHZ8gT03FXDkEIAR65bEfLZI+HtGsPKqcicrPCrpSonPSgpaaJBtF1BjzJ
	 Bu5XAdiWaDYF/bCrRtji/2eb6s9Nl16yKu2od8N5l9q3WkwXAgz4QC7dYejPlMPXOZYOM
	 9ZZomuBRULRskAL8rpvHNGNrBC6LrLm5ElR+tt6BHK42k90+O9sL8pnJsrec6ULSM7cfu
	 L9hfLEoZsDqc0hZVY5D6flXe4aXdVV72guCX9NaWNNZotB3pLOvzzfc8v/yt5S61FZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576746;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	b=alT0xTlgg2YAhUxvxbfqeT9d0YlU1mc+VzRNy6KgZwEDZJfPFETwJP4E2RXWb63zYJaE
	 gO4NgemC9UM1Hr8E9tuuTySE2Bc8hlrp+lYdz+FAQIOa/ulT3i0/NiZRp13P2iNTTxTfX
	 tp3R0VYcncGZGMNfRlKBoSvHpb1OKwRw0LRd8YKs1SK9pZlfio30GGZDNZOFHoSZX/Pwb
	 B3oGnUkl0gEJC2W2o4B5JislAWd26JIhJGLM+YbQhaHsNt2ORh3Uc8t40iW7FJ2B0s2cC
	 OmIh9En3SbgmMIRzbtnJWjJrgdDWeB8/d2GQnV3mXSzMRhAay79GAtX8vZjlwmwZfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21D4606A339
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8181F008B5
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576745;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ZFaZT4rEGHCM2eo/FC1oTf31LxCUfG6vEW4ZD+0lpzgPenUXNso3CgUV9H5kF94I5
	 N+aKBGGIh7Jr9eqfn8NfwFxsdnxfQc+zmdZE7tquJJGcoMMRHESSfLz4ERylcTIGu3
	 X+K9fUB63zCdYqhFrOSroCeGvI7zaW6HY99X//qfIrdz016fWjjLps5942zqiBHRtq
	 D0dyVJjgzGk3vzn5+HHuJ7XcmMMd5+bL0ULwGHn87h+zqWXLyt9gH9Ay2WQr2omxGh
	 CpYHPYPmF2EUax3xCETFpK5z/SWZq4cIoJLfFCVpvo731aGQVfx3zg8cHA6Qi2wKZQ
	 kTsfqyx6z/h7w==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ace304021eso16156441fa.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 22:52:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZMBKSv+LfnlwtApfLBsc8ui6j2r8ztCMHExkHKctOq/iF7zi0K5Zmfi2IUw2wWIH6VXIAKZJqjpjlXQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfxKsRyMKZ29ojMccybAVWRG+t08lpipMPiHl7SAC2snXHqr2L
	QZeR3NDFfLS8eeiXrmJVvRKgLwADoJnFPjcSuzSzhcVOWfEFyIPL1Iukng6xoAjLbpNZ9ZEmZIo
	fLdvupiKzKGk57IxPeI5R0tmkMuQcq7s=
X-Received: by 2002:a05:651c:1581:b0:3b0:4272:9201 with SMTP id
 38308e7fff4ca-3bba5500b77mr10222041fa.7.1797576743938; Thu, 17 Dec 2026
 22:52:23 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org> <20261218-thundering-automatic-sheep-e2ae79@quoll>
In-Reply-To: <20261218-thundering-automatic-sheep-e2ae79@quoll>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 14:52:11 +0800
X-Gmail-Original-Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
X-Gm-Features: Aa3M54o12KSmKOz5xawVQYhlf2C9ikptt7TNNHWMNzuKa7EjJqmSpy8nRmixYBM
Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
>
> On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > controllers.
> >
> > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
> > DMA) and two resets. The OHCI controller requires four clocks and one
> > reset.
> >
> > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > ---
> >  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
> >  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
> >  2 files changed, 149 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ehci.yaml
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ohci.yaml
> >
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Rob was saying that the MSI-lite clock probably should be an interconnect
or power domain provider. I would agree. The clock does not feed this
peripheral directly.


ChenYu

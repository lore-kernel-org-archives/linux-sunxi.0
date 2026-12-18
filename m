Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581167;
	b=TfE9Ium7/6DKD4fDq+H/qXPUe+q1aOJo7lHDPAM9OapaE8enkVE93L1otDqVXr/udo8I
	 MaS/sHLVi26kORty7DGum+eC/wv5WDYFZdd5nWIbZjIS6wOKC4mC76PzDXVU829NToYCI
	 LofrClYPLOqnr+cE4OQlmQhbnazKRhzSYnC5dPXwYG1A1YXfnECByG7Y4kQSpVAFw5cHn
	 YHztqghNpg4EaKCVeut0gssebe2zprQxg0ZUJMUnQ9SerIdZZJfBaTYVKcJo0ndVItzxZ
	 I3e48tRIdDCJ7Bx+056UwFjhSJMuMJLrvlUEgj52IRfYqi9ufmYefdjPTDq3p8ITIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581167;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ck0fHRm5GoQgyz4Gc8Z7S5VnZRsl35UdM2goYJvA+Z8=;
	b=vPYTVPziQzk0H7Zw/F4pV+QShRZV0fpiybBBQeU1OcyNMZw0PQ0bgVFjLAXcHS2NB8/6
	 WXbmIQIRJr2EZxKaYDJBdxzLNRs8syJgiJbifmQAQNGaDkK2Z7HG320xmwWVwnM3l0Stj
	 IOQr6IamiP1ajhP5G7VlVa4heRmrJniKQYWZbnXf0g91aL+/TvjQ7xOxCsnpmV3VG4yl5
	 UNEX0GlTtNj+qtYyWjJ/5pmqs7fUia+4CGklwFwkoVdzDB2Hxl1NZET4XaDnz+TOUpwVZ
	 IXTHeShjwX+Jref3JCfi2glD/XO7VsZiKwxCXKb+dEI9FLcVDkcGG6S+Lc58jbg9L1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DgUMbo8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE213606A688
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 08:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgUMbo8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490E51F000DD
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 08:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581167;
	bh=Ck0fHRm5GoQgyz4Gc8Z7S5VnZRsl35UdM2goYJvA+Z8=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=DgUMbo8/WDsoyn6RXvTCFGe7AYS8qnNwGbIXerypXtLrTV+Skzbfv5pZE+1Zl6ocx
	 o7rtVpm88qTGH3ug19bkpdx4juNWp8WafF6945gOpZOw3CWx0/FrnK98xTVF96tvMT
	 cNFTOjCd1KQzgEEgXAatMbnmlqWzJ+AgmqrM+XvEhJmZny+PXEJEPp2iRQD02f4WKQ
	 Le1/D3ppVGWD0iZzrOKBJOZUlBeD4IRIUyzx4nBtcTkYMyh2RARSaFoJSMjigTliLz
	 JRAOoOnphOpPACcCPtjPD/IyQaQbrgHufH0jwK/nl9RE5j0TPW2hQvTVuP0z9/tNe4
	 bLyw7Z13vQuDw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso2455111fa.1
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 00:06:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGXec2R9ZurFKCpmfoBCF9BcD4EepxPvzoH2Nv4vAVf0pBdvLrEzkdCeQDE09kbrf1Bq1ZjZQ2TEjkS1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGrr3EURE/+l3PWXALKP3JlpreaVGokjNLx0KDCL8EwjBgH8WuG
	pbA47K/TIvksojJttE6S/7QsT8OHTEInOVArTb4A/aKW14StRCEZz3jZAen+rzAh2isj2j+IckW
	T9BofrDh/se+sOjA30sj262xjczQR3lM=
X-Received: by 2002:a05:6512:1195:b0:5c3:7f98:6dc3 with SMTP id
 2adb3069b0e04-5c55ac86c52mr1069258e87.36.1797581165699; Fri, 18 Dec 2026
 00:06:05 -0800 (PST)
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
 <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com> <b9c4d3136f9e2d5e426f997c6987ec84d89ce222.camel@d-silva.org>
In-Reply-To: <b9c4d3136f9e2d5e426f997c6987ec84d89ce222.camel@d-silva.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 16:05:51 +0800
X-Gmail-Original-Message-ID: <CAGb2v64F8yGc5umw8_o5_qexrWDnt_MaEJMxcqZjqMfZPG7xVg@mail.gmail.com>
X-Gm-Features: Aa3M54r0PVzqBHIaEMu_A4jGZhetp9ngx0HV3mSywULhLROmW_-ztpBFheNifrY
Message-ID: <CAGb2v64F8yGc5umw8_o5_qexrWDnt_MaEJMxcqZjqMfZPG7xVg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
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

On Fri, Dec 18, 2026 at 3:49=E2=80=AFPM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> On Fri, 2026-12-18 at 14:52 +0800, Chen-Yu Tsai wrote:
> > On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kerne=
l.org> wrote:
> > >
> > >
> > > On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > > > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI =
host
> > > > controllers.
> > > >
> > > > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > > > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 =
MBUS
> > > > DMA) and two resets. The OHCI controller requires four clocks and o=
ne
> > > > reset.
> > > >
> > > > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > > > ---
> > > >  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++=
++++
> > > >  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++=
++
> > > >  2 files changed, 149 insertions(+)
> > > >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner=
,sun60i-a733-ehci.yaml
> > > >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner=
,sun60i-a733-ohci.yaml
> > > >
> > >
> > > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.co=
m>
> >
> > Rob was saying that the MSI-lite clock probably should be an interconne=
ct
> > or power domain provider. I would agree. The clock does not feed this
> > peripheral directly.
> >
> >
> > ChenYu
>
> Agreed, this will affect a number of peripherals.
>
> I asked Rob on the GMAC thread [1] how best to model the shared MSI-Lite
> blocks (affecting A733 GMAC0, USB 2.0, and USB 3.0), but have not had a
> reply yet. I also saw your note on the CCU thread [2].
>
> Which DT representation vould you recommend for MSI-Lite0 and
> MSI-Lite2?
>
> 1. A "simple-pm-bus" node wrapping the masters behind each MSI-Lite
>    block and holding its MBUS/AHB clocks.

simple-pm-bus is probably not the right one, since the bus view is only
for the AHB side. Plus we also have peripherals like the GMAC that sit
behind the MSI-Lite but have a dedicated MBUS (NSI) gate.

And then we have peripherals not behind the MSI-Lite, but whose address
is in between two peripherals that are. The whole design is just weird.

> 2. A power-domain provider node per MSI-Lite block (managing the MBUS
>    clock via pm_clk / genpd), referenced via "power-domains" from each
>    master (ehci0/1, ohci0/1, dwc3, gmac0).
>
> 3. An interconnect provider for MSI-Lite (and NSI), referenced via
>    "interconnects".

The NSI is definitely the interconnect provider. The MSI-Lite is a bit
iffy, partially because it covers both the AHB side and the MBUS side.
Also we don't have any information about the actual MSI-Lite bridge.

So a power-domain provider covering the MBUS side (with the AHB side
covered by proper clock parents) is probably the better compromise.
We'd have a small stub driver that enables the clock (since there's
no information about any other registers to poke).

> Also, following your comment on the CCU thread about AHB bus gates:
> should bus-ehci0/1, bus-ohci0/1, and bus-otg be reparented under
> ahb-usb-sys in ccu-sun60i-a733.c instead of listing ahb-usb-sys in the
> EHCI/OHCI nodes?

Yes.

I had my coding agent try to come up with a system bus diagram and fixes
for the clock parents, but I haven't reviewed it yet. You can send your
patches and I'll check them against the diagrams in the user manual and
my agent's output.


Thanks
ChenYu

> Once we agree on the structure, I will align the USB 2.0, USB 3.0, and
> GMAC series to match.
> [1] https://lore.kernel.org/r/20261211221313.1154022-1-alastair@d-silva.o=
rg
> [2] https://lore.kernel.org/r/CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukP=
LoWHeiWg@mail.gmail.com
>
> Cheers,
>
> --
> Alastair D'Silva
>

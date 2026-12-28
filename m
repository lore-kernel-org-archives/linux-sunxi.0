Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468423;
	b=D/GY/PRBAZrNmCSiaUuYSK++ySrflrKpAjBOqXeQ+pVpjtn+b2LPywgumSsY9awr808T
	 /Kaac2GDz2NiShvHtiLQhs186dRTi8ztDiczhabJIfGr9VAXYsKFhlooU2ihpuIQKIKOv
	 AM74NLuDRgyEXbYr/On+HzmbL+k6hrcTuHd0IHl5YQcmUwiERSyxz+NSkVwYpwjhimXqK
	 /3HSJ68UXN4Shi0ipBgo68kquryHRP/A9b9ql34PZnjNR9IEPTHZZTwowGO7sauQVLR+J
	 5NY/1Zhp/yACaEVelnihp+kigrtpQo/MOOq+2AEBdPJoBXIe/yBKHJZtKpZOXrausNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468423;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NflZqLQWhGjvjxosZxpl4jS2Gc3qHfewcp3ifuw8KR4=;
	b=S7vkpLd1fjlKFv+HRhTivVlbfZ9B+9DqR9nPSIQGjl/lwXFAeGll/+4lsaj33VnUJFrx
	 0sTgEiGlDiv7N8kfJxf7qv8aoR3QxaR/wQ1Icst+8Tfh2eNgRPWTXemtgDPaisUBDyQWA
	 RkL56SLKr9XrM9XYrKI8QNFRhuWyfLDMr4XgxESYFZ2HRnJZ+w7S42GiEdAS04C2SOKWP
	 UYS0nevHF3caF2D4KlZmsNzZkhP97XZIkDMYfxSMAQBSvYw79u6ib7DUQrfYBbnlJl3nB
	 tqKn/QIMw8QtRMNZGdXJBiVS6glTlvBQau1ErmQuFQLF/AZ8133lR/KI0DykXnUXgig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZWtV8iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79D2606A697
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 14:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZWtV8iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B18B1F000DC
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 14:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468423;
	bh=NflZqLQWhGjvjxosZxpl4jS2Gc3qHfewcp3ifuw8KR4=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FZWtV8iuLHrabX3PSrJ0O72UKFBjbbE+09lftGFSjds+pNWKmHMDWPssvnf1AB0NT
	 enXeppdjhK4+PrhInYrRS14M3Hom8deOFScPpg5uwl3KX2mIGivABUcqpVl18UlyKE
	 h6jFM1ihZkOi4Ji8s9leQMnTZMFzNraD7Wy0IQRNId1mfv67KrS+u/PdUCG0q2Zja9
	 2FM80A7alQNj4qz4E2NseNhoIBcmCtF6GgibDII8OtYaZIzPeJUfX7dsLDlWoc/55g
	 KCG5tUwIJQYq9AcfaR3uBsvEvwVFCMriB1EAWcprvQujk1m1RTRlP1j2SsAMV2Zw1R
	 qyZErjnELBSJg==
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so3428390e0c.2
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 06:33:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFQfL4li+MFH6i04uWYXRr2gSOaVGWsrSWG7UQN/dDc88fVGkDM8u1Bgwef7rlT5g2W2DqEFJLeniLiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPZOd+rSDgyNRbljmoOHkuJly4l8aqFqomAsHY84Ap6QRgzWA9
	DEA39MkgJP4BCoaEfHBxFfEcD69qS/TLefzv1AOaAoaVH4zUSvifdm7Cl4Il5yt7+X8L+1xOwmm
	FoQZ0EzRLcbJPer4l1d2zjUa4G2w8nak=
X-Received: by 2002:a05:6122:88b:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1f4b93f61mr6343878e0c.8.1798468422536; Mon, 28 Dec 2026
 06:33:42 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261228094136.3743207-1-alex092lap@gmail.com> <CAGb2v67p-gYPt7zi2Q-DGFwnDrpFfjdpnirUEkeDjqh73w0bjQ@mail.gmail.com>
 <20261228124032.860183-1-vinicius.eduardo.pedrosa@gmail.com>
In-Reply-To: <20261228124032.860183-1-vinicius.eduardo.pedrosa@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 28 Dec 2026 22:33:29 +0800
X-Gmail-Original-Message-ID: <CAGb2v65MdDGf5_Tu-1_rjPk6F07_y+e=FH_jqQ9r6-hSeR5s-w@mail.gmail.com>
X-Gm-Features: Aa3M54qO2VikBkaA-_Hha9ym4iusRomi9bGIV-BCQ_DW-7YJuPXSNYlC43C0Eog
Message-ID: <CAGb2v65MdDGf5_Tu-1_rjPk6F07_y+e=FH_jqQ9r6-hSeR5s-w@mail.gmail.com>
Subject: Re: A733 CPU CCU: one clock per CPU domain?
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Alexander Grec <alex092lap@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 8:41=E2=80=AFPM Vinicius Pedrosa
<vinicius.eduardo.pedrosa@gmail.com> wrote:
>
> Hi Chen-Yu, Alexander,
>
> On Mon, Dec 28, 2026, Chen-Yu Tsai wrote:
> > On Mon, Dec 28, 2026 at 5:41 PM Alexander Grec <alex092lap@gmail.com> w=
rote:
> [...]
> > > Just switch the mux to the 26 MHz osc while you change the PLL. I did=
n't
> > > at first and the board hung, because P changes before the new N kicks=
 in.
> >
> > That's why we have the cpu clk notifier that switches the mux over to a
> > stable clock before touching the PLL. This is solved.
>
> I'll have another look at the CPU clock notifier.
>
> I'll try keeping the mux separate and handling P as part of
> the PLL, as Alexander suggested.

Our rule of thumb: if it's in the same register, it's the same clock;
unless it has different outputs controlled within the same register,
then you split the outputs out as separate gates (with possible dividers).

And the P is just a configurable pre-divider. The sunxi-ng clk library
has support for this. So it's simply one clock.

> > > boot0 leaves the PLLs on here though, so no idea about starting with
> > > them off.
>
> The problem I ran into was getting the PLL started in the first
> place. On my Cubie A7Z the A76 PLL is off even in cold FEL,
> before any bootloader runs.
>
> With the PLL off, writing N updates CTRL_STAT but CTRL still
> reads the old value. I got it working by enabling the PLL at
> its reset N first, then programming the new N and requesting
> an UPDATE.

That just means the clock itself hasn't updated, but probably will once
it starts running? If you want the clock to run while you configure it,
then you should set the CLK_SET_RATE_UNGATE clk flag. And you should
set the update bits in the sunxi-ng clk def as well, since it has the
update bit feature.

Nothing we haven't seen before on the A523.


ChenYu

> Since then I've done some more experiments outside the CCF,
> programming the registers directly. I got the six A55s running
> at 988 MHz and both A76s at 1014 MHz. A dependent ADD loop gave
> me about 979 and 1010 MHz respectively.
>
> > > I can test it when you post it.
>
> Alexander, thanks for offering to test it. It would be good
> to cover both initial states of the PLL.
>
> Thanks,
> Vinicius

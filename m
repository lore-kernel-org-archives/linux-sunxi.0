Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451337;
	b=bzLJbnC/Gf9xNNHZ/lZ3U9POhfcns8Uf5VJmWnzHDVdHKt1pDasoyfeDpzyu1nhADNYV
	 SkpUWPT1TbseLbIzFbvs23F4Ys5Ac/TV5ayhKgZ2HU0LYJbcgzjsor5Q+rYkHBZ7fn5AB
	 bqT3B+37OI+S0q1ChZcu8Da5dgj2yoRF08Eumzhqi0V3oWpuEwANLN9sCZasLccBAnL27
	 6N8s4QVBTScEugzLz+TrIqUyZY0DwJ4hvOSDAzrzoQ6N7W9YyHrpJAcNBtQmgeCeHw624
	 2jg6UGpvRAaEtosE2XzLwJctG088U0yqAKsyvrYSAyYf3ZQA5DlUQVXlbXZnrwUXB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451337;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3G3NaY90I6vZ4yBcqmYKy7AZcioJEued2k+5QEoY3iQ=;
	b=WEJIct81Xdbis6h0HZYRTw3ceH0NdbpByHnpiPMcXAQ1IkSJhIDcbjHRMCITz6TZGlXD
	 SL6kGPUuH6VNKHKr/Bka4mnpd/usl/vTOB79i6adl1yDVtSAjeBBatb8dN02lfTnUqbRC
	 LkYeoHqcbrXRUfRrQVret8rL5I6xsp+b2ojpnueU1O1gAGWI61cS1oskzOQBe4gYZTsR8
	 cbZdXS5wtr/N6pK+XR5n0NeJuyMcEll50sDuRJ/lFDlATEUKQ+FT6MwqxCEJvUAEwvcqt
	 Cd7V3JzXSTysOipCALoWUdX79ijgMZKZjh7X9YXj8Ap/Lrzo3UlAL/yaAbZ2GsiNTdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy7m1Vt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACFF606A682
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 09:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy7m1Vt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC8A1F000DA
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 09:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798451336;
	bh=3G3NaY90I6vZ4yBcqmYKy7AZcioJEued2k+5QEoY3iQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Cy7m1Vt7+FJ+pA0RdosnjrFMsGx4NlBcYVXVkdRjp8P602ixU317eicPKk9P++kCG
	 Cw4NS6EvNNXz4g9HaCPxAWLcZTKOztnTmD7OE0b5rZnDJOMtMfAwK4Lh1PkQyx/bvM
	 VJEeZegvXaiPOPueL+mWxe4I5PoqDZK8fD3Z2Ju8R3MS2YqfTw+qaVUP/ZsAzy7wYA
	 X+JpEJY23bqWuA54ciRRyuBhMWHdqacF0v7j+qk4GvD3QZOUJn8EbQ/J6fqBs5vzBV
	 aggftzpw7yzxisfn1m/rpcG2ghFHeebBND1WvI+D7tY7K7LerIdDgb5mYtLg9X4QGs
	 VFfXnmgbATOZg==
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dbbdb25f95so2853282137.3
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 01:48:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElEr7nheDZHg/HdwhYj3m7bdWuoEiHXI580jo6eBzgB4m42JlIUNvlKF0/sqEaAKmFzvLE++rSZf1C/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEN4h2qA9Xf1WLPpEWwWOUcIp6rEEPdYFgiJ1sgBro2P6IP2hzk
	uNTHM9IMf/ZaFtti4Uv0hwK2vCC6tO+mx8CwtTk2z9uhXrm4YB9t8bWGPpz6B2LZn9So9ybHNcK
	TuLKKmpG1f3SC03TuAwx8DGXdHe3D4UI=
X-Received: by 2002:a05:6102:8484:20b0:7dd:8599:9414 with SMTP id
 ada2fe7eead31-7ddc0037053mr3834985137.10.1798451335912; Mon, 28 Dec 2026
 01:48:55 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com> <20261228094136.3743207-1-alex092lap@gmail.com>
In-Reply-To: <20261228094136.3743207-1-alex092lap@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 28 Dec 2026 17:48:45 +0800
X-Gmail-Original-Message-ID: <CAGb2v67p-gYPt7zi2Q-DGFwnDrpFfjdpnirUEkeDjqh73w0bjQ@mail.gmail.com>
X-Gm-Features: Aa3M54onyF2rzaqHNsOPDXKYDafj-bp2iQGA9LHqMHUveVTp8qMhn6WvcKf3Aoo
Message-ID: <CAGb2v67p-gYPt7zi2Q-DGFwnDrpFfjdpnirUEkeDjqh73w0bjQ@mail.gmail.com>
Subject: Re: A733 CPU CCU: one clock per CPU domain?
To: Alexander Grec <alex092lap@gmail.com>
Cc: vinicius.eduardo.pedrosa@gmail.com, andre.przywara@arm.com, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 5:41=E2=80=AFPM Alexander Grec <alex092lap@gmail.co=
m> wrote:
>
> On Sat, 5 Dec 2026, Vinicius Pedrosa wrote:
> > Before I go further with the driver: does a single clock per CPU
> > domain make sense to you for the A733, or would you keep the PLL,
> > divider and mux separate?
>
> Hi Vinicius,
>
> I'd keep the mux separate. I have it like that in my own tree on an
> Orange Pi 4 Pro, with P as part of the PLL clock, and it's fine up to
> 1992 MHz on the A76s.
>
> Just switch the mux to the 26 MHz osc while you change the PLL. I didn't
> at first and the board hung, because P changes before the new N kicks in.

That's why we have the cpu clk notifier that switches the mux over to a
stable clock before touching the PLL. This is solved.

> boot0 leaves the PLLs on here though, so no idea about starting with
> them off.
>
> I can test it when you post it.
>
> Alexander
>

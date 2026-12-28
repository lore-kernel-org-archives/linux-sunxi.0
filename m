Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481522;
	b=1e1aWrivbZa5ABTydWySKfYwjT0yJTp5LhWIt/u4RxKFBzUBMBtkXrfc/EQCNTdBpn11
	 LWUrG0aAvrJMcm+S8uS2AESF0BtISGJd2OBG725Lw1cZMDQdL/q+DUxIMXVqdBUsPqKi9
	 bxGrc4fX6ElJMsnfgaiaPkK2riVA/77i1PKoEj45mtfdHuydxN2NE1ARQwXc+FU5dj8GV
	 /jyt5fDcD4/+hKUTQb73rac6pv23zLh1DO0zaKwbKhYCzPp/q2f3KGNKkxHBcyHsob5rA
	 0QDc9xTx8fe+sNkJ5SlMpKOVTGl8Um2+o6LTds8Pj/sCnh2oADGru7BbBRutD9MHqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481522;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0Masm+Gk1XMb/+ACh/wyY5VjlzVlsqdRJow7olvG8Vk=;
	b=BchdyNgy3TwLfGJdwZGuDmo4Tb852RpQx1v4UypLpKGJYkA+HHoapnR50QuApkZlDe0D
	 63pih0IW11r+5oe3wR0JpuCmccyrcGmtWDwwRNzn0UPZh5b0dYLO/9VkqcuYZ9H89Vea1
	 lwEkcgPt7Bioit4HXE5bidbVC46SBN6uN5BVzbLFJKy2M3zOEsDRzeCFul1+Q/OTp8alr
	 f0L5d7XhC3ii+ASNNzHZhkuECPHWueVCvTi7St1TIefIfMD/0MxKylWNuEbz4PbQmAh7N
	 p+l05ISlvrrexmExCELdhLxyRJhMvmoAnG4OrjqNBfzjJQe7tdpzhqowAJpSipPTZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgJQuCbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25548606A31F
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 18:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgJQuCbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D711F000DA
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 18:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481521;
	bh=0Masm+Gk1XMb/+ACh/wyY5VjlzVlsqdRJow7olvG8Vk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=PgJQuCbxvLvGZos5DO8zYHCZ+KcpKdouygxtncyoyYQAjnA7pHMC2/6weff0ynkd1
	 j6uK9kfQW/45Xfi08lK79N2v3sCHEMAiNSxMfc9GI2OXvoPgqBtEJTzYtB9ZVjW6+k
	 SLXFyEfYZoDEE2A2vIUHP4xQK8JHbiHElD8E1WWRKvt2jxePHwTyOIYoP7QiA1noi4
	 VsLbA99fKn8KFdiOpcWtDzeAV/Hl5V9uxKaOy0B1xzH8sgod4GRWT21ZObecvkJCNC
	 bWJ9Dcz20jK4/M+CiHiIdjfqxiGUTZEh7fnY56KBr7qWvsWyb/H6fnC5lw1Xlz4MA/
	 sB0zgbeMoE2tA==
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so3086590e0c.3
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 10:12:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZELZeC7Ud68pkeMf8BnFrs3xnpUQ/7rpk0KKQV0OOXInF7XVv3U1Qmn8vHL6kEFsMhDgczS05xbgy0w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRQKNSdkadC3WKMsZjpIvWI8pOx/9CCGn723VM9xkGdQ1ewySt
	izeWimhI7UqzTH4RtWVACamJNfCpXRHp+KbLmRgRZL9BotjSAhUws543xltWe+00fdeXl8HokYL
	/kFrSxMPri64Nm0MH4O0yO7rPONMS878=
X-Received: by 2002:a05:6122:2224:b0:5f0:452a:79ef with SMTP id
 71dfb90a1353d-5f1f4bc3c42mr6579016e0c.7.1798481520871; Mon, 28 Dec 2026
 10:12:00 -0800 (PST)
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
 <CAGb2v65MdDGf5_Tu-1_rjPk6F07_y+e=FH_jqQ9r6-hSeR5s-w@mail.gmail.com> <20261228175514.1004161-1-vinicius.eduardo.pedrosa@gmail.com>
In-Reply-To: <20261228175514.1004161-1-vinicius.eduardo.pedrosa@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 29 Dec 2026 02:11:48 +0800
X-Gmail-Original-Message-ID: <CAGb2v67+Z7TEbmeLr1yd=d1_TwnGf_irXgpH3Ui63zr59MUpZQ@mail.gmail.com>
X-Gm-Features: Aa3M54qnpLyEGPdmxYv9mXsweAVoj3drlwriIhx0luQ6_0Kx7vz_kh-7GfkxU5E
Message-ID: <CAGb2v67+Z7TEbmeLr1yd=d1_TwnGf_irXgpH3Ui63zr59MUpZQ@mail.gmail.com>
Subject: Re: A733 CPU CCU: one clock per CPU domain?
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Alexander Grec <alex092lap@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 1:55=E2=80=AFAM Vinicius Pedrosa
<vinicius.eduardo.pedrosa@gmail.com> wrote:
>
> Hi Chen-Yu,
>
> On Mon, Dec 28, 2026, Chen-Yu Tsai wrote:
> > Our rule of thumb: if it's in the same register, it's the same clock;
> > unless it has different outputs controlled within the same register,
> > then you split the outputs out as separate gates (with possible divider=
s).
> >
> > And the P is just a configurable pre-divider. The sunxi-ng clk library
> > has support for this. So it's simply one clock.
>
> I did another test on the Cubie A7Z today.
>
> With the A76s running from the 26 MHz oscillator, I changed P
> from 0 to 1 and back to 0. Neither the dependent ADD loop nor
> a separate workload on both cores showed any significant change
> in throughput. I'd expect it to halve if P applied to that parent.
>
> On the same cores running from their own PLL at 832 MHz, P=3D1
> gave me about 416 MHz.
>
> This looks similar to what Andre describes in his A523 v3,
> where the divider is modelled separately despite sharing the
> register with the mux.
>
> Looking at ccu_mux.c, I see support for reading a variable
> pre-divider per parent, but I couldn't find where it programs
> the pre-divider on a rate change. Am I missing something?

Apologies. It seems we never implemented the rate change part, likely
because this was only used on parents for the bus clocks, which never
change.

> Would you prefer extending that to handle P, or keeping the
> divider separate as in the A523 v3?

Yes, that would be preferable.


Thanks
ChenYu

> > That just means the clock itself hasn't updated, but probably will once
> > it starts running? If you want the clock to run while you configure it,
> > then you should set the CLK_SET_RATE_UNGATE clk flag. And you should
> > set the update bits in the sunxi-ng clk def as well, since it has the
> > update bit feature.
>
> Thanks, I'll use CLK_SET_RATE_UNGATE and update_bits, and try
> starting the PLL at probe time as in the A523 v3.
>
> Thanks,
> Vinicius

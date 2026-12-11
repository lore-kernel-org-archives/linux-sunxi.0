Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994239;
	b=TN/1I2mnOTbb+0Yb66dnRgMH3Q1p0d3jjMAbO6teaff4TWF+eM2vdOiDsHkd6X/KT2BA
	 7puN+ISFhCGBGbfD9g3KVqSkMSLfyciXl37iKS7iRd7mUtPS6tTA9hgUA3mk6pINSUyzF
	 PXGIqE9AKVmzHnjaIhMeULyXH6tsn45233+xweJMgKnEyU4oRh35DLTtJNPBRu4rlJLA9
	 LsWKJmMsFR89rnm3xlq7nnnlD+4ajPf/wHLYlJuP1QtR13i1aK79S1vTmDNEPSgg4fms1
	 U3ALgl3sF2NgQp44k4JMF2ZkXFRg0CmqM313GqzEirxnTyWDzdF31n9UNPjiJOd85yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994239;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d4WQ18BOIwPVxBWYFt56Zo1p+v6kYSApjOzJgFewhAc=;
	b=wnTcJK0f2MzOtK+vLTn7FOc9atGrZZrS9zb11YJSXBy3kVwNRG5K/NaQW4HxEs/0ubKV
	 uiRhi+HRvUNuapv3vrnforU+hegFacT33+yemabz00R4F+ZvO+784VUNC4DAoJb98M/eh
	 OUXCZ7mTqDQUzEPUWl9Vy2pN9yAMqaXUjSZLB7FDmsjEhwxRDYy8q+XBgYTj8BrEs/Abg
	 hUrctF4V8shAu9RYXdDA6i1W0xjE+TwKIExR5cTb4mgzvTt//UejWbAlmLo6G1KaGVjjk
	 +udn6p653Rz73RFP+BDXdilJ39PVlSimLyGo2a5WGPkC78YHSXJVqRxwnlmbzs61MnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR+ojQ8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D368E606A32D
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 13:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR+ojQ8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F081F00A12
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 13:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994239;
	bh=d4WQ18BOIwPVxBWYFt56Zo1p+v6kYSApjOzJgFewhAc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NR+ojQ8R+pQQ2BXNcqQnNzaOFHYvxkmz0JRTzfSZ4UAanarvchR99QGdd/vQX+ury
	 5gbSb8dmru+8wqCwAGaT/N9dtJlg19q36dZX7pFkqlvb23MDZ99HNVunjCkPhXZPij
	 FkHAW5q8qB3HqWz+9fs1JaGRYcSuGofuH8dKFyqm+h2GCZeUDj3ACXB5P8GZKzGXQQ
	 LOMJS4BD5fb9za8hRYniF5easjr1I5gwZid73luDyk1KQh0voHBopBHLMP6g/UfIO7
	 1UGuKRzF9IGMu0ngtW0XBQiIh4Ks1NWSY6+zLjXIgFEVlDYF2AMJLmhz4JpisvAI8w
	 kaY34PBRC4Ccg==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so571181e87.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 05:03:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpadId6ymzz9WrOI2K+zl0wkSKFJ+CbbtKXZ3eLT4tZf1h/meHCchR0OeNRxvoJzTY92lyDVMOsqHvlA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9/ZxTHmg08uBDrGP5/GHXsnD8uFoAKgb8xAGAj925fqLmwLKX
	d3uvhhzL9mn8cIXmoDwPcsxGeHJ2kzrJcr88woigmr3puBFwC+nCO7xt90Uxq6t1yGGgs7t80Q+
	IFnEtXoU9FlSHllwU6sHqDrcmVDDQAno=
X-Received: by 2002:a05:6512:3d03:b0:5bf:d6a4:a133 with SMTP id
 2adb3069b0e04-5c505462defmr617476e87.3.1796994237807; Fri, 11 Dec 2026
 05:03:57 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com>
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:03:45 +0100
X-Gmail-Original-Message-ID: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
X-Gm-Features: Aa3M54pGGhyBYiVdQyh7WpJdtr4tGi6wGTXKEKHLR7L8gIvBWxUmg7I6ZeM__S0
Message-ID: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com> =
wrote:

> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
>
> v5 RESEND:
> - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
>   carry the V861 context
> - add Chen-Yu's ack on 3/3

This v5 version applied for fixes!

Yours,
Linus Walleij

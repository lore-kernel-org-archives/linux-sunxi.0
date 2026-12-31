Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743625;
	b=g77SkB8AsDLLnp1PRSoIlvisqvO12siklR2SHVJm0j7KtKR2a7jEo33ZeJVZuQFSkVtf
	 VYgJyOuPw7jRVCIG79M9IbzjyFwWyLedBR6gqrGrBAiMC3gOTf5BdeJHzMKyKpyNpNHPa
	 Kz1/1RDojdKXySI2UYEfSSduUgZEJOzE8uA1rv6+5GivTyIAyYvyLCIlEAsJIlL2tSPVp
	 n6j3IPlD6RYbnt2oOEXmCm0t2r/f5CVMDyDn40M+TAa0TEn6e94uwca9j7q2y74rk1h6v
	 AI3pTMlxG2mhI9VXVkqKO2P5GXtDQkYdgwXrN84e5HMPgF3GXaQVaeLR4gjbcrFEjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QOjg/xM/y636RyIevPtZz3n8mgotrJf1IsbW2EdP+OM=;
	b=mMVl1b2fUrCux5lPnT0awEsipIw2qASYaDSdDMlTRQo808zIYsvzsl89sgbXQI1rIw9e
	 xu6ej1nNZGmWJGMbK3Ztlt4W9Zg9ZRnrCCctjkYNgKu3Z4x1GCmsr3qbuzZZhDWYpGV9Q
	 Qtk1QAkSfujNLbjLA14Cj0gBKmZFaQPgsusO1EX0FbZEd8YQ9O7y86lrdjfTXVfy8Er7O
	 Ecx6cyL22CDQ3e/MYyJwNTdzXzRUrIOrJFX02veqYqCW2SO1amrqXkU4TRVWGMn/wAZuo
	 dLybs8BA5pm3SFC9ZWpTZYrynNCkcH4Pov11S9tP2YvK4H2mM4oPOmHomB/kC3jYwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgnyfEx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06892606A31F;
	Thu, 31 Dec 2026 19:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgnyfEx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BE61F000CA;
	Thu, 31 Dec 2026 19:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743624;
	bh=QOjg/xM/y636RyIevPtZz3n8mgotrJf1IsbW2EdP+OM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DgnyfEx01NUjLJXdi6kTOzC0sG1kfaDFxpbMJmJOpT4/XRU5mPIz0bSwrQwgbDg8q
	 FiFxQH5S7s9uswNAzXq57Utw3Lsj/soGUGsHzv3XyN+9SDmdsQAGmaGLoHnT83xzqf
	 9T27V7Ijor5lPFEE0mTUg0xbnA82IRrLgV5lh2+8zsebNveshuhHvH4GikQmqXfu/5
	 ahWnzC8gYTXeV/ToqfTg53cHrujXoMmlYpIOXpChRL6uU1urLx1NN7CtcxUI09NhgM
	 usi9OcUokPmPdtnPSiF+sCtBWF2jcGgsvEpcqwAeJND+I3kv0yXzc3rZVvH/jYa+gv
	 y2ERDUQoPvx2g==
Date: Thu, 31 Dec 2026 11:00:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Conley Lee <conleylee@foxmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, Corentin Labbe <clabbe.montjoie@gmail.com>
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
Message-ID: <20261231110023.06772667@kernel.org>
In-Reply-To: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 18:32:07 +0800 Conley Lee wrote:
> Add TX DMA support to the Allwinner sun4i EMAC driver and enable the
> RX/TX dedicated DMA channels in the sun4i-a10 device tree.

net-next is closed. And this submission needs to be chopped up into 
multiple patches. Please do that and try again in ~a week.
-- 
pw-bot: defer

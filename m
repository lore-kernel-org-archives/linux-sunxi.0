Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397445;
	b=5Kys3ZnxD7xrepi+9ARdesonIOSk5cPZbjqeeB9Ga5kRO16A8qDDvrt3WbYzAidGDXun
	 7dQdN+f81QRjzVf40SvHu8FflxIHvhc15wAYKGOKlRYXYH/UflPBAUBG6NLNHeHQYBYCI
	 u9L1USsQLV4mydApNp2TwAOlUfVGeguK6WWJsheEIcvjXxWXLYIJpyL10X3mcN7LgcpeI
	 chB081aAD+Ajfe3VchW/laaGg+sxTxG2M3t8CHlrPLrnBQJZ1JcY8D5LbSUko2vTy+DFu
	 9QHfb0xMutbSLyzuOeDwpzoiU6hhkHgH3XzUu5xKMQjRnVLsAQ8AQBbRwyvj1mcwfmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397445;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0pelI8RzYn7DAZZJRPLo2wv7DYdkYijIjAkI5FlFlrI=;
	b=sc07IgBQ6stQ+7z7ROxoogNEkB5IjFRASkw0GWpexMe0gslTOKizjoqvS4fINcXLyVG3
	 aCrEs7KN1Phmn0p+34jayxGknYU1RiGs5kTxbJQiifXDYXxH4lXsTcrkhEe8I2be/4ZvK
	 w6qJlApdo3NiuSkjHC5rYXfDGkb4ORK4EUrWlN1RUiUuCj1qQgi3PuDs0Z3/XW0W4SJy5
	 3Gn9MFpF7O/wqmFGKRWbXyD3av04JfhOsbI/q9tzXGwRg1XzwUNud6LkC+vdhnBG99pTo
	 08X4i+zADA6xu0NOtNEiRJE7ZibOaRQWR0bNGQKPxKRo0gWtkfws8wHKz2eM0iTCMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zovh5l1a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A2B606A32F;
	Fri,  4 Dec 2026 15:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zovh5l1a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BBB41F000C2;
	Fri,  4 Dec 2026 15:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397444;
	bh=0pelI8RzYn7DAZZJRPLo2wv7DYdkYijIjAkI5FlFlrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zovh5l1aD+ivajbMlg3lkEfNbM7ZsUNwP40uKrLGWWg+h4g4amKQBtI27SGb3Z87q
	 mBu9I72MLeLmoNavQZstaYGU1k7ZcHXX49xfSpOADjukNZuTkcgNJoC0T2DvbQnCof
	 vSmXGGATw3VyJ1iz190Vnw1o1MK68qjsMtyBkdLdqYSGjbQbJbdVBCfAU38dhfa+L8
	 2OAtLjdKAe96IALepJ6uOeyNR9+innJdw61HkRlLkgTYJ8PlWU1TXF1y+y+RQxzLKA
	 eJ9cZicAKqS5xqCIFgQc4q1wAJb1Z7Qf4u2pD75JFeCyQRWiiINYFk6aXoOUJGmLR8
	 U/7rB78lDulSw==
Date: Fri, 4 Dec 2026 09:17:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Cristian Filipescu <filipescu.cristian@gmail.com>,
	Jerome Brunet <jbrunet@baylibre.com>, linux-kernel@vger.kernel.org,
	Lukas Schmid <lukas.schmid@netcube.li>, samuel@sholland.org,
	wens@kernel.org, Daniel Golle <daniel@makrotopia.org>,
	Alexander Sverdlin <alex@sverdlin.org>, linux-sunxi@lists.linux.dev,
	Norman Herms <dockseed@proton.me>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	linux-arm-kernel@lists.infradead.org, andre.przywara@arm.com,
	Maxime Ripard <mripard@kernel.org>,
	Jun Yan <jerrysteve1101@gmail.com>, conor+dt@kernel.org,
	devicetree@vger.kernel.org, Alastair D'Silva <alastair@d-silva.org>,
	jernej.skrabec@gmail.com, Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	krzk+dt@kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: arm: sunxi: document Radxa Cubie
 A7A, A7S and A7Z
Message-ID: <179639744236.3263934.1743619792647968431.robh@kernel.org>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
 <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>


On Thu, 03 Dec 2026 11:24:58 -0500, Enzo Adriano wrote:
> The Radxa Cubie A7A, A7S and A7Z are single board computers based on
> the Allwinner A733 SoC.
> 
> Add their board compatibles to the Allwinner platform binding.
> 
> Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
> Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes in v7:
> - Use one items list with an enum for the three boards, as requested.
> - Rewrite the commit message without the vendor link and add Andre's
>   Reviewed-by, which was conditional on that.
> 
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


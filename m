Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658318;
	b=il9aZk2X+pBEuHQO6LlO2BJ08vRnNNF3b+6M0rYnEWjpi6DgUX4yzzT+NQCeFHdo3USH
	 /4oU0QmiVb3KRiu4720PFk9HyqI5HB8ABUUVLewNWsiflBJlmZ/cNh1HDuaH4aCqwsQwE
	 v11W/geWj8i5bS2913Zx+EtvhwYo5Bd3wzfNd7EkKbdFaAiHbQgsx9WPxEpz5Dquf5MdF
	 grACC5/b7bLp/q7XDnVggr0yRE37/uAQAX67lclBzqba9dzZnqMpXx+0OcQkefztqe9pF
	 qCR/HB/4shdnTSeLim4cvvJGMvWTNaeMsMI/4MvK5luodkiVAKMempVadr0WyPh/uZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w/gkgZRk4kFTfSqF3DURHGPOnj3r/57mlaVkNQMHXqA=;
	b=ejvgovjNhccXdJR2d83FrgZohvD8/EjWJPOBkPdTOjERcPucfquizty/G8aiNStSmp30
	 lF6jp4QnxHs82xYzNkZCQuSmF3gl1kZiDnSwq4PuPlKIPslhxCC1KQ9oJm9xer0Is0Gxx
	 svWnjBAu6RG816K77+YbcfCuJWS6OSK3xNTjwxQ9RPv1QmxUEJfwjo0ga83veA/p7w8rg
	 5ti8vJwm43fOsS8xPxQs0+mE+xHM5UUZY0XjcZlQEiCaG0dekiiIFfe18sfl0T50idDBd
	 v5HnY/6q12ywHQIAjZ/Uy9qhmlzKM+naAqzCHiSxFHATWAOztrPK6BjsWzbXcl7FGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJcMkBJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5CE606A326;
	Mon,  7 Dec 2026 15:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJcMkBJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F96D1F00936;
	Mon,  7 Dec 2026 15:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658318;
	bh=w/gkgZRk4kFTfSqF3DURHGPOnj3r/57mlaVkNQMHXqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SJcMkBJ3Hl++VriUXoEdm25qW6TL7/cNo/GwuSvkM4ZZSWDKWakx6wAagkI3+EDYO
	 EreB91GMQjwmDXNtogdY+O9O0Jxd+pmyHPzoqO/GclSWtJmT+9dJqfoJ2jL8DXoLit
	 ZWt5W7+S8gFZKDvPp6LnLFJm/D/lYBEMJRA7qyXW+xsaNFsd/jv36kcDx2CR87nOV1
	 fJlTRG8SdH7Sd7ajim/f91J/8kioeAg0xpdYiSkbMiFJLHAYZbIOmZSXk0C9C+JLYf
	 fQOA3O9sXRZ8o/nJeelAn54QnCspJvGTN8U6YCFsD+eKHoNU4Z5B3GCj/HLlaTvyhl
	 NZo+o3I4gKsNA==
Date: Mon, 7 Dec 2026 09:45:16 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH 1/5] dt-bindings: net: allwinner,sun8i-a83t-emac: Add
 Allwinner A733 GMAC210
Message-ID: <20261207154516.GA497239-robh@kernel.org>
References: <20261125130613.4191841-1-alastair@d-silva.org>
 <20261125130613.4191841-2-alastair@d-silva.org>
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
In-Reply-To: <20261125130613.4191841-2-alastair@d-silva.org>

On Thu, Nov 26, 2026 at 12:06:09AM +1100, Alastair D'Silva wrote:
> The Allwinner A733 SoC integrates a Synopsys DWMAC 5.20 (GMAC210)
> controller. Unlike earlier Allwinner SoCs that configure GMAC in a
> shared syscon, A733 places the GMAC0 glue registers in a dedicated MMIO
> region, so model them as a second reg entry rather than inventing a
> syscon node. A733 also omits a power-domain wrapper, adds a second
> reset, a PTP reference clock, multi-queue/LPI interrupts, and uses
> 5-bit MAC delay fields in 180 ps steps (0..5580 ps).
> 
> Document allwinner,sun60i-a733-gmac210 with snps,dwmac-5.20 fallback
> and its schema constraints so A733 device trees validate cleanly.
> 
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../net/allwinner,sun8i-a83t-emac.yaml        | 136 ++++++++++++++++--
>  1 file changed, 126 insertions(+), 10 deletions(-)

Based on your "dt-bindings: net: allwinner,sun8i-a83t-emac: Add A733 
MSI-Lite0 clocks" patch, this one is not complete. Though that one looks 
suspect as your bus or interconnect driver should handle bus clocks 
other than the ones which go into the h/w block.

Also, I see a v3 from Jerome for the same thing. Please coordinate your 
work.

Rob

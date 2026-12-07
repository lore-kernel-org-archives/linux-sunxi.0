Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676851;
	b=O03dYyVbjJqY0CyVcB4zxlWw7ZUG8XyIRXJHZExSsq+df/L3yl/nsSi3buZb//cg70ms
	 6bSxRne2Q0Ht6OMBmgyGYcu4MwQYNKSXGCeYB0ZQCAYsXVVIL4OxI2ggAofdQaawGdPfJ
	 6ZI78tN07VmnM66xAny/jEskCmFhEvyzBObascmBfafMkjJ6KrLquDO3+4VgIeXgAI26U
	 RiWxV/eSRIpUfUiZqgjvk6PnkBIATg0OfUHjKmX+wB5SSAVGtXvA5Eue2sdjJcqwxJTNK
	 NKdT4/4+ILhj9HO5ECL0EG/OTaGKtv8rMEtnM7Tt8pj84i/6u/gisR1s6PrfracuJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676851;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nx5ceanFTCNlyfb2SNv9qrFz+PVUN3//jATyHppXJEw=;
	b=s92Irglms4shDBLmVOzMR6MkGrRZ4eRvTFiODrxKKzHMX80Ss3pGyRFRzLsy8tDAfqta
	 kt7+1FNUXFcDiQvX/FT1Xa+cCVj+9Ix1nfB94zvp30wTyoJfQA0IfIs/Q03ZZgUXvGSJE
	 Sj4tMjxZ2FqBPFh0bCJ1RjM2WqQmp5heezlYpCHqWneSPcReQHUHtFhhGhbdkRDVr+3dR
	 zAaDbEXGL091LXQSlgEqh72/ruoDDRI5m516LjvM83Cvfq/u0ynpSksuRcXcSLsyfZyzi
	 f4G25s/lqmHaDmhv10+Dr8EUdOCsn7OP0aHUk47tOV41CvHHsCvAYPscqiULB+Hh/iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RXbV+9u/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD1B606A33F;
	Mon,  7 Dec 2026 20:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXbV+9u/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C831F0093B;
	Mon,  7 Dec 2026 20:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676850;
	bh=nx5ceanFTCNlyfb2SNv9qrFz+PVUN3//jATyHppXJEw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RXbV+9u/vgLCJh4yh03hRQRNTn4Q7MzKe8MEn8v5DbuzuGZJ8Mi2CUDPN8wug2U2e
	 Ud+eZ5BtsjK20F4K2K3paOotlXAJNF+j14RofoSTRBfGC/eWkCalW+QUll+j1NInJr
	 Ueiv3eKUIEP7Lr8jMaGhXhWZ5FSUJZgNJUNK3TpgkzwRy2qgpFh2LkMWN/+AHkQUts
	 0Ur4FEZABx4HcE1tHNptCqpyEttojaBN8naMF6AV3IYZ9P8abEdufraFiKXgCGicJL
	 XYWlBnWYBhqPEufCzqtmxQo+YZTnoymulTTmk0y17L2PnBimx32zyDZzN/fyhCbHRt
	 q8tvAu5MoRuXg==
Date: Mon, 7 Dec 2026 14:54:08 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 1/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add
 allwinner,rgmii-clk-ext
Message-ID: <20261207205408.GA3303510-robh@kernel.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
 <20261130013002.3513695-2-alastair@d-silva.org>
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
In-Reply-To: <20261130013002.3513695-2-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 12:29:56PM +1100, Alastair D'Silva wrote:
> Boards such as the Orange Pi 4 Pro wire the external PHY's 125 MHz
> CLK_OUT to the MAC's RGMII TX clock input rather than using the MAC's
> internal GMII TX clock, and stall on 1 Gbps TX unless the glue register
> selects external GMII clocking.
> 
> Add the boolean allwinner,rgmii-clk-ext property so boards can select
> the external RGMII TX clock while preserving internal GMII clocking as
> the default.
> 
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml  | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
> index fa28df89b48e..7ff467dbeab9 100644
> --- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
> +++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
> @@ -104,6 +104,12 @@ properties:
>      description:
>        Internal RGMII PHY RX clock delay chain value in ps.
>  
> +  allwinner,rgmii-clk-ext:
> +    type: boolean
> +    description:
> +      Use the external 125 MHz RGMII TX clock provided by the PHY instead
> +      of the internal MAC GMII clock.

We already have rmii-clock-ext, starfive,tx-use-rgmii-clk, 
and st,ext-phyclk properties as well defining a 'clocks' entry as the 
clock from the phy (fsl,fec). Can we define something common here.

Rob

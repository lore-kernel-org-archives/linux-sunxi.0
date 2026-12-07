Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676217;
	b=ucieuycytxBOpJyexjEXhoWUElqqkUu6koJz4LoLWDI7ampf+YYD8tFe50ih5rOnAddF
	 jrDqtfkxVKWBJ5mOecSYPjaah9RTzXfmbWXkakwVSfGtf2W17lkKkSK+e6Df0TPnJiUTK
	 ykL/ooLRNDqsMTG7LRtrhLHOuXJpnJhe9Yfmp6qnYfudGTIDy17B7aNMf+v7Qw5zJFMXV
	 C/wL6ybKsZNxdw18nxLFQpQ7gGWS10O4jy5D7uV3XItmPUlOKJvh5r2Dai5AlaR5SZ9jJ
	 kf2NzOyR7iz1+nECgab6BT7/SXQJouRy/Zy1aCrNSrjkqBf8UUqo3zmszr6J3/P7YLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676217;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p6Emh/eP40C2l3uvHC2e9y/KifqFpXhpLyrAUf0OxeU=;
	b=CpRKyeNCCHJNquQ/Dfdiyb34NtvG2qvigSCEHfO+xyIHKONyxQkF5aUjhwWhka+KcEMO
	 K9ONIM1C/8xn1vV69BxL8/9Ozp4Nf4ORw01bk9JG/j8NV4JRsy5gWNhRv1pKolaJkx3cr
	 z6Wi+UiYBUf2mvtf1ZZKXDjek9CPZ5ZK4y27x+AxAGKY9A+f3Cs5FzS9C43REbLOxtnNi
	 g/tS/Xw8B3Dbnc2i62zPuOAfJgnNmwyKrgyf7oo1s7wkarEqF8hDH4rNuVOpxb3pT5kUP
	 81R30fXezAgQMxfSJtTgks4PCdHmyLvNvVqVOZ0YiX4E4Whg98PUrDVqb2XdgimPYVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJCNcWKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AF9606A685;
	Mon,  7 Dec 2026 20:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJCNcWKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643E31F00936;
	Mon,  7 Dec 2026 20:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676217;
	bh=p6Emh/eP40C2l3uvHC2e9y/KifqFpXhpLyrAUf0OxeU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oJCNcWKvylwNGZJJYquhL2fXZaD6DInBfScbQQFYMty0vWT194oWuOE4l6H70OuAI
	 MT/rpW1Ua7jKSbgfDEXnI7isF05DdR1l24yUKFE4VUbZFYbdLcZxZMsq7g3v+Vqbvr
	 dmiODXnBAph8lvQyRc1Rz+9fAxaNvRXbGw1RbliC1QsENtG5blcXe6Wt57UZnyhBfd
	 eDzfiOI4hIAdvDpPrp9RWY172OubnjBB0MTWNcD+K285F+V/GbmR1VqsLxyXERnlDD
	 JKCwjh0IChrxhnnZy2y3J028B8z9VVntuu+nSZsS5M7bvdLPE8POqGzS63b+dzAA4Y
	 98Z/4EmHD6Njg==
Date: Mon, 7 Dec 2026 14:43:33 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/9] dt-bindings: usb: generic-{ehci,ohci}: Add
 Allwinner A733
Message-ID: <20261207204333.GA3292921-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
 <20261130011623.3475209-3-alastair@d-silva.org>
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
In-Reply-To: <20261130011623.3475209-3-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 12:16:16PM +1100, Alastair D'Silva wrote:
> Add the Allwinner A733 EHCI and OHCI compatible strings to the generic
> EHCI and OHCI bindings.
> 
> The A733 EHCI controller requires 5 clocks (bus EHCI, bus OHCI, OHCI
> module, AHB USB SYS, and MBUS MSI-Lite2) and the OHCI controller
> requires 4 clocks. Constrain the clock counts for the A733 compatibles.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../devicetree/bindings/usb/generic-ehci.yaml   | 17 ++++++++++++++++-
>  .../devicetree/bindings/usb/generic-ohci.yaml   |  5 ++++-
>  2 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/generic-ehci.yaml b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
> index 908b02d9175e..ae376b8d7c04 100644
> --- a/Documentation/devicetree/bindings/usb/generic-ehci.yaml
> +++ b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
> @@ -21,6 +21,7 @@ properties:
>                - allwinner,sun50i-h616-ehci
>                - allwinner,sun55i-a523-ehci
>                - allwinner,sun5i-a13-ehci
> +              - allwinner,sun60i-a733-ehci
>                - allwinner,sun6i-a31-ehci
>                - allwinner,sun7i-a20-ehci
>                - allwinner,sun8i-a23-ehci
> @@ -98,7 +99,7 @@ properties:
>  
>    clocks:
>      minItems: 1
> -    maxItems: 4
> +    maxItems: 5

No, add your own schema and drop 'generic-ehci'. This binding has no 
constraints on the clocks and we don't want to add more. And 
'generic-ehci' is useless because it alone won't work for you. Most of 
what's here we inherited from before having schemas.

Rob

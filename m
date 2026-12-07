Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676945;
	b=YraQT+0QGgxnS6Z3UBNCd6Qw40skg3T/mdJ4UxfUYR/nwkqWFEhqGdZ/bm+Q1o/EpKVE
	 RH1QHBR0bOOuCQU9GgikxPAEoACJUqvtMjInxo3vCOEqbKvaOWqXuKDQDWy6HxqSklqY/
	 REg9bLV1oBpT4u3ALOGvgZ8Wt80D3oNRMuVlXzsnAAgXuzeDlDPBbWj+EPC4muNC0179W
	 IXOuE6v2dtIyXLrN094OBgrWDCmLFcEz4FmlTulZ1fdWWZMlOLJr4QvhzimCK/iYGrpKA
	 iRgJhNMmbAsbar5dg21ltdveqzmqdulK4B2buksO9r9RCjiUNG+z3CianMJphIX+rPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676945;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v943qVkj4v2/YnWAfDke15OuQtMtBF0P/ZfTSud7otE=;
	b=unrs7x44qfkhJvnzJyOUdbsRLm8bw/yvOWTo01vwwdLFycKxb68uSk5oaMfjZZO/yjBu
	 irdYeha0enY/QPXN/iifzr+ppfY+DATJBFEgiqkPIwGHQXmMFpYd+9iESbvaD32vH6Sjc
	 FpK+0pdJbEvQoGEYdvp+11UI3dlKsiJXXqSpFEPZKm7owUNn3KlO1CqvBg6wwvCGSQJFr
	 Ta3L6kv7rTg70/col2t1e96EFTzTz1sMHycf8g2bkpeZC8ZPCntsxtKLtoB39ASm59ojC
	 TdB6ImjCo4TuCenYz1roPLFOQbbluTbu+zANtrFqiDh0c68MS1e1VKej6xelMqX5dnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i6YS/i50";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CCE606A31C;
	Mon,  7 Dec 2026 20:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6YS/i50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF121F00936;
	Mon,  7 Dec 2026 20:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676944;
	bh=v943qVkj4v2/YnWAfDke15OuQtMtBF0P/ZfTSud7otE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i6YS/i50YjncyXUV//8vhSFwVp3xOXIoigaTgNyDNbaX2bPDYkuzgtqyic9Eauuhc
	 AAK/JycEPXSH8BAy98hdye+5S3RpoNpiUXNXBkVrR200aVV3jmN1pyo6rkfsHAzNgG
	 uPyVWqsvJb5gJXln830FrIN4lwqwuAf1JbrbgMYKcK4pX5gfHcUZH+qNqWy0XHnkRF
	 ex4ZiRbqNZcwUUCguMKh5I/MZIDmoZmREWwzBDSv+n19k6nr+D5McFnbiM0u1pdbcL
	 7+i5hZyj9tX8xG8Ob5gYRdxypdnTACJgpXxwK8YmrIymRXlq8LrD6qNRp6elWVS4ng
	 LAVb3nD2Z4kTA==
Date: Mon, 7 Dec 2026 14:55:42 -0600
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
Subject: Re: [PATCH v2 2/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add
 A733 MSI-Lite0 clocks
Message-ID: <20261207205542.GA3317366-robh@kernel.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
 <20261130013002.3513695-3-alastair@d-silva.org>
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
In-Reply-To: <20261130013002.3513695-3-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 12:29:57PM +1100, Alastair D'Silva wrote:
> On the Allwinner A733 SoC, GMAC0 sits behind the shared MSI-Lite0 bus
> fabric, which is gated by ahb-msi-lite0 and mbus-msi-lite0. Without
> consumers holding references to these gates, clk_disable_unused() shuts
> down the shared fabric and breaks GMAC0 link-up and DMA.
> 
> Allow ahb-msi-lite0 and mbus-msi-lite0 as additional clocks on
> allwinner,sun60i-a733-gmac210 so masters behind MSI-Lite0 can reference
> them directly instead of marking the clocks critical in the CCU driver.

As mentioned elsewhere, these look like bus/interconnect clocks, not 
clocks that go to the h/w block.

Rob

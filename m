Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244330;
	b=wZLg6mTaG6UHpemjrq86/zMjwwUFsTJOSEbEnoZxYCj4oYfUJahuQZ1LL//QDZ5XTyJV
	 0hf1cRRUIQmnfr5Wh6s+jxZx28FscsWHeDOxyUUvCdfo4iWlt7gC8FsciVpgPCiCS3QXw
	 2TSGKjowYVsdrbeF4XzYo8CrW41CsGBo1/l9heA5qDeo3ejpYihLMYV7YJWXlJV8OQSoh
	 0aUIQexL5aPWqSF+/NhUnRAbX70lWwKcN7lUh0BzKTMxcC+3GfHIwJaTquaceWV7VTAVB
	 FsOJUR6OyTnX1NY/d1LePtpASjN+d+nIwFj80SIWhViSWw8Idljo/0WsT8YMxH6GmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244330;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yfxlMNsiMvdXv4gb4UpR5IDojILl/gETDuRSHavf78o=;
	b=euT4cZJp4HPKeoLJyAviBpOHedzldVeYu40LEtwIrLVg9rqmU/LmTu5gSi+HiMBnCsxi
	 tkpBN+cuYy6y1wP2JWpXxWs6qadWDHOwTDgsWRpk2hhOELXw6QJ775zH3NkE6NyGUyVhy
	 IL29LTiC7P1YcNVhfFx0yAPlvaOOLj6i21TaoEgTwkPOyUZgDu2FaNuQJ0F++VHYY4oAD
	 8EYTqfwbL2xcziofb4kDuhnhK7gdDzro7vNI6UyN66fPlPPP3C2n3WgkgNraNbUsA03Fv
	 JNJjsibfTrAggV+vgbeKXZyOyle5s25WdByBNpeoP+Sg6TnGVNqEDU7yfPkpjmrHcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWqGvAkd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42298606A31D;
	Mon, 14 Dec 2026 10:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWqGvAkd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF521F00936;
	Mon, 14 Dec 2026 10:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244330;
	bh=yfxlMNsiMvdXv4gb4UpR5IDojILl/gETDuRSHavf78o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MWqGvAkd+hKImVqMYIW03nQcVa7+m4uli9zSl7ByGRtC3/NaICtd5Uj9xc2dz5POj
	 BkqFnxb4nEhdmI3jOsGJMtVzJv7OG0mNWkcBslJOLuQl9tj1UjHNp2uH//0JlzwFxz
	 hkAlJs+8zrLmScttxZoYrnmaUG1SayGwWct7dxWTCk3uZp95slI9JrkFvTGJ+4EXE+
	 gRnMAaqNVCvRQHi5K/X/fn8EiXRRUEFdJOP/ySVx6jWN7f+Cph3M65aoJYkU66ekBT
	 8pzQ8xKUgSXCp7r8abrUoZ9KKXB0fHGNPXjmwdeJUYJMoznELg/UT3yX+kL8pM5gVN
	 mixNyaR4Wvzsw==
Date: Mon, 14 Dec 2026 11:32:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Alastair D'Silva <alastair@d-silva.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0
 PHY
Message-ID: <20261214-vivacious-glaring-ladybug-6877c2@quoll>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>

On Thu, Dec 10, 2026 at 08:25:55AM -0300, Vinicius Pedrosa wrote:
> The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
> PHY, but intermittent USB1 enumeration failures were observed on a
> Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
> the OTG bus gate to be enabled for PHY0 register accesses.
> 
> Use an A733-specific compatible without a D1 fallback.
> 
> The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
> block. With the OTG bus gate off they read as zero and writes are
> dropped. Add that gate as a third, "bus" clock, required on the A733.
> The other SoCs keep their two clocks.
> 
> Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> ---
>  .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


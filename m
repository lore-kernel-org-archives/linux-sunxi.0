Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890706;
	b=0g+xZNE5qyyNlKQ7v2dLVv2/bqjUEQagcjiUs976DFMSDnNeG5X3xUi5FApTl+BgxAdk
	 Ig7rUDTf04ssR2Z+i36DrLRGJvRUJnwb4BzR5KHRPZ3OOxjjqVLL7B6ah4kmxYiN2JzwU
	 liMtEhYb/VKm+2CiEFJBk8sM10I3b4DYwsKuD3n0WB8A0uACyAFWs9Fym1j2XmDZ77YFZ
	 6qvu8L99DC/Jgog6HrFfZ7oO2ggUUs1BcY2P8KXEJy54DXqy0bPugAjlcQSxqVM7U8i7r
	 BAyaQVF/qbxXAZAMPZpNZiURg/FwyfeCVCYRI7h1YE9vlVnLEwgQveq179vXl8LC5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890706;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TCgigwUaENSB4EF3IfxvEdXjuDAHuyf3G9frmqj586E=;
	b=xKZS/eGxU0iniZ20Ff1ZwuiMJVyMaBPti/tgMZhrRvsWhxRqkulEXzcAxQa+7X97ra6F
	 pSBBKoA0LT4Yy+Y4uWob3KLLWzz1+Zg5O/wqYfyT1lLQKDWFpdvml6Sr3nNaKZChq0cZH
	 mYTJW/72ePh+ODdVKqCQTY3KiyK9+yTpxFZXATmKXo+FZoMPMwczWNIjRkj1pJca/wtIl
	 4YPoC2bXvvP/t7uf4W5juv93FERzGsTGAvNiuwM1nxtvS5v3PVNxzrAjUvdlKSsXedOeX
	 ccDrGsVmuzOk1z674EvQuNiH2vd+eVps0fYdfj4dfWpGUAcHew7OUT7HQ4HwN9XpxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUccpEO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F6E606A323;
	Thu, 10 Dec 2026 08:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUccpEO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EAFE1F00A04;
	Thu, 10 Dec 2026 08:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890706;
	bh=TCgigwUaENSB4EF3IfxvEdXjuDAHuyf3G9frmqj586E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SUccpEO5wQhWq8hkiK3IvadoQ+nj0nLOwCZbqABSVrYicn29fqUqWZQbYcNPacP/f
	 APIbQqnxm3mpJT3f9jXE3b7QC8u75oPEH/Gwf6OkGBFlu1cgGYQjFF/CYUV8g3nhJB
	 tsRZcwxI0GcZV30mfJEppPSlRdtxBvzxpB26r70Z+oeu9upReKTU51qxuggZ1JD7eu
	 JBoFNtWl1H73pGBZqYvFXbHCfkeObtbB39aTSkZpu1aoAjmZ7RnR3MuqehL8FIJImc
	 HNCu6EE6BFiAZkAqIVOAyx4ED6sk7enw6k+JQhFfE9FLxkhL+4DzXjvsXndTBFDeUn
	 SyX7YX47/4X1w==
Date: Thu, 10 Dec 2026 09:18:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Alastair D'Silva <alastair@d-silva.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0
 PHY
Message-ID: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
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
In-Reply-To: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>

On Wed, Dec 09, 2026 at 07:40:23AM -0300, Vinicius Pedrosa wrote:
> The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
> so add its compatible with the D1 fallback. The A733-specific
> compatible lets the driver clear SIDDQ before releasing the PHY reset,
> without changing the PHY configuration.
> 
> The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
> block. With the OTG bus gate off they read as zero and writes are
> dropped. Add that gate as a third, "bus" clock, required on the A733.
> The other SoCs keep their two clocks.

So are they compatible or not? Does the device work correctly, when
bound by d1 fallback compatible?


Best regards,
Krzysztof


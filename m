Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677808;
	b=Ux62UwmkgsUaF+O61XVa6znQa7aPBOkHTCpHg5Sj8CkNX7iAbh8HPPFUyVlYrJdO5/Wk
	 5yt/5rStMvvODIBA0nf7d7Oh4ajkwUIVhRKey82NwaU2VIKEgdX3O8FzjKoOKgMJ8LlPH
	 IPrTMYgJpWR4nbPOI200VyXnZjxG9es9hbX91+0y0o9UFkperQrNxDvesX4TXTSlO5Byu
	 ZevEH3Vycm4FvNpjjrEpko5eK040u9cppjbGc0OsarlA23MYqvxS5BwDNb/IgMJgGcGUu
	 SF3nDdlRK4X1BX3CplxFTFZwP3FVqvmfyFia3zXgmqHWljyfNsaT4G0Fr4XfrC0y85A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+PgRwlEdKVCLIsHS2cVqO4DuE7x3QJiO2SwvwtP8pEE=;
	b=5Nc3gTErlVJky7Qo1R1XYXB5oWNeTB4pTL6QY7dc2ygrAX4vhTmC2nACr5HkrGOU/tz9
	 KT0b4OSman1p3Y0lE82FUVnYRB7+V5fw8QAQnbJ35pwvPf7mz+ASrZkjBjwAPQRlagiHu
	 ZVvKph+0CPheqyZvb7W4vlT1mOGe41Ke88zPNe+obo8EfYiE28TgQlLJjyvkJL6YacRBC
	 MdrUJGg0Ypr8J9D7fU9y2dc1o4RRBdOd/xZ3+3xnZNhwbNyNg+2D73QNoCMopcliVYlHw
	 xVCf3Lk7gXT81Au3Ms7uV/mITq/7SbKFErHyPQnVwFMI0xOE73AopJnbGeYRKN7NK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jw7ovT28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C63F606A31C;
	Mon,  7 Dec 2026 21:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jw7ovT28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DD41F00936;
	Mon,  7 Dec 2026 21:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677808;
	bh=+PgRwlEdKVCLIsHS2cVqO4DuE7x3QJiO2SwvwtP8pEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jw7ovT282hFNpQ/2Dshp3H7RnjWGCoR9sN1L4hm89YFNPEejFmVH247hkaFNB6Iec
	 uTU1kaVB6sAIBJ5pOJUOm5EXL382oml6O+PRTMwk8BRzALRKECF1XhjNbRVelyEsEe
	 8q9WznCHNnjThngf/TVK8LvDtAegA+Ab/XOjU9Wo8jpI2hO75lBtbyB6a5LvS6MCSH
	 HiL2zTwmQHol01dYkKCjM4tIKGTKnpJmlLdWWqN8ZlvyGQMMGx5vuge4boNsVq6iBZ
	 xVzE3WpfgDGxFe4zM8FHf1BHNztZkPt1n2MbPI9pxLAC5b7sW+LO4tMkOOVZWTPpVh
	 fELIetfG3ECBA==
Date: Mon, 7 Dec 2026 15:10:06 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, linux-sunxi@lists.linux.dev,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add Xunlong OrangePi 4
 Pro
Message-ID: <179667780580.3341785.15492933025642015062.robh@kernel.org>
References: <20261130052956.216825-1-alastair@d-silva.org>
 <20261130052956.216825-2-alastair@d-silva.org>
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
In-Reply-To: <20261130052956.216825-2-alastair@d-silva.org>


On Mon, 30 Nov 2026 16:29:55 +1100, Alastair D'Silva wrote:
> Document the Xunlong OrangePi 4 Pro board compatible.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


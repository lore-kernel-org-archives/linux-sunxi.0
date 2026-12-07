Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674315;
	b=RYhbMg96k6WeCy5egrofdSspKGiyAKUABL03f+TbMDE4EKXNWX47aC34o7t2rzumgw7Z
	 T92L8kfmR+/Mk9j0rKszyYNtJTGn/IsvDjRJc2JJDZKdRLAtrNEYQxMhxjmL/f/Ob0VJc
	 eUfpvQRgYc92SGY5SJHE/OolLWu0UPGERP2ZyklRXu3NbWzf+Sa6vHE3K9t74qIPf6z/B
	 SOpmuE7pR+/b0Bj5nMkhvGqDhBqqTHSyoupRcV7S/sFb+6B3z4YXRIuPIrFuaKw0BVFZd
	 STpxmiuXFl9N5+1HwE1RN6TyhWr7a+Xp7TRCT8szdBWh2SVNk0vi3Hdy7VM9/8H3k6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674315;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OEk2VtONIz4mgxjAIGoj/R1GdVQM2+wM2+uRtJtBmTQ=;
	b=tjBKUx3Dm4tko5eYTqp8hkl3GRBmnt60OCWFxnSUrtpR9pQ/gUd1hPhZLDYJdct9zpik
	 DMDk3XPM/jnAZ2P/5X5Eg6jn10HQ0iD2ORAGEoN2u4qkx54jPOT8+Rv1BYKtVJA5DOjsW
	 5KxC8pvAgb0D1Qd7d8SD+x/e+1+MmhBx5z0g7cwH8yhXNhdqnVmHwg5Adh3fcXkq351kB
	 kSaSOOr7Uqs4qP9BGfseYPrYzXkPHZI7PJMCPtb5oQVn+PsO4HAqgsG90zMD07SVmSBzW
	 5dtsnKX2ApMxT6u+DKc+mhYeJ5Y8hcA2arwGsIB9Hz6wdJ7JsEK2Ea23dOFZ41iXGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk6eTPUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1915C606A31C;
	Mon,  7 Dec 2026 20:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk6eTPUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3311F00936;
	Mon,  7 Dec 2026 20:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674314;
	bh=OEk2VtONIz4mgxjAIGoj/R1GdVQM2+wM2+uRtJtBmTQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lk6eTPUmgQXT/DeSUj3i43ivdUEnjPMLj3KJKcEUevYm94h+vvWQyfvydptoHsN58
	 7tRpUpTlsMYd00urgXl2fct3jtCPOfHWUMJZW3zA/CLhUIKcowLm4n1ozz020jDjEd
	 d+ElOwHXCPf92TusKgL55sd/kWaifHf/UbmStiOBTfxdCn1IkQEC1KpDECC2fSZURx
	 iysvh3Guu4+iF0zKt5xEWm4vp5v/lV2ohOndd57H1xGIKFbJpY6x+9rdpPHs0jvsG5
	 PwAEFA7tbMf1BQYu+jp7W+KiQ5ay1zpr7y6oj4FJhh0i3xRw69T0D5Ma/subfjkSyJ
	 Yhpk87gfeR4lA==
Date: Mon, 7 Dec 2026 14:11:52 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Rajan Yadav <rajanyadav0307@gmail.com>
Cc: linux-sunxi@lists.linux.dev, Andre Przywara <andre.przywara@arm.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add KickPi
Message-ID: <179667431191.3012506.8363679453042478781.robh@kernel.org>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
 <20261128-k5c-dt-v1-v2-1-eac2647049cd@gmail.com>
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
In-Reply-To: <20261128-k5c-dt-v1-v2-1-eac2647049cd@gmail.com>


On Sat, 28 Nov 2026 17:32:55 -0600, Rajan Yadav wrote:
> KickPi K5C with Allwinner A133 SoC is made by
> Shenzhen Kickpi Digital Technology Co., Ltd.
> Add a vendor prefix for them.
> 
> Link: https://www.kickpi.com/
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v2:
> - rebased on next-20261127
> - moved AI note from commit message below "---" line
> - the trademark sentence dropped
> - the subject shortened
> 
> Anthropic's Claude Code (Opus 5.5) added the 2 YAML lines in v1.
> For v2 it rebased the patch onto next-20261127 and ran checkpatch,
> dt_binding_check and dtbs_check.
> I reviewed the code line by line, ensuring correctness and purpose
> of change.
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674341;
	b=djTWV1k5pAkJf0IWFzlUw2mE+SA6i/tuEXePAWeICr27p+UPTKf8+NXRxF2XzH4RKb29
	 cn7fV2mTlBCO8dlxTAuc3sqKjaeBOSIog5GHm835LOemZtgvvOCrubdvbC0ttS6Bm+6HV
	 KIohEzxJ79IAOjfTnm3jckjgBp81CzNZwCNHUOPkCeejLSiKqX+QsPTb/AP/oo0zHrlAg
	 4sJReHya2v9W5HAZ/0ZGPxuZNciTOlaoZ68zh3iYM2ITTSBMiNUE5Ldze8g17BpJOmDLK
	 25uMVLgsb66njdT3smrvtprLyyoGRBNaQJqm/Sn5BKck4Ts5kftzSviASAEVLkt7pHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wIi5Bx+XlVNTeWLI7TXylrCHKACC9AzgROjaX/g8pYk=;
	b=l2p6h/70FnRgwhMW03vCFZbhT/Gh8SJP1RRIf/NzRKQpRXtwtDRcWDS+Pc24tjf0Pu9u
	 kws6lJJTD9QSxfGhW/lkwYDhKFgNJu7XlN5sOoqjrN9FsdzjUgp6lzHqDG2fcaSaj5Umr
	 UBhOl6Mae265l6sZY2EsK4VhzRwDbEaSXqqcxP8ck5MprPx1ExNRJclc6gFBhfxGLHmJj
	 AYRG0CfRF2oZRNMRUD7SU9N/CHDgralRFS7K9M8sS73ZBJ7Sb88bJX59V1RHq7kdueKXB
	 6+N15PzZOfbxZ7o9tcDazt6QW8o0bdaoSLsloF5e0If7Pe87hSc75dx8R0fv50fFD0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TyAQLV/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A95606A31C;
	Mon,  7 Dec 2026 20:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyAQLV/w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16F11F00936;
	Mon,  7 Dec 2026 20:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674341;
	bh=wIi5Bx+XlVNTeWLI7TXylrCHKACC9AzgROjaX/g8pYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TyAQLV/wxRZnTaFnJXxkdyZUHhmy1JWGGH/RaazBp3Sp0UXGF3fOakxSM6LziAHkH
	 GOidW3coZaeXXk98IjvfG9wDgDOELV1bpQI9UV73QePFT55G6YYr6xHtBLTOjaIQnW
	 DarDBuPVEPLXp9kWXXsFP7+HsqcoUAtB+5i6127808xmqnFqlO6DFl+8F4m42tzHtx
	 aZXfU1g3p59LI/JmcSD+Et4mlP7FCffbRsuuR8yX/Q6xh1xY+tEBbZrMoYC2n1Bnij
	 JZDpEHwcU+e9SEBvRKx7ZfR7cWPd8la5pfyzaBAuC8eRTwQDDPYLKAdEuUqftZEWpm
	 2y15+pt5AsWWA==
Date: Mon, 7 Dec 2026 14:12:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Rajan Yadav <rajanyadav0307@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	Paul Kocialkowski <paulk@sys-base.io>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Samuel Holland <samuel@sholland.org>, linux-kernel@vger.kernel.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: Re: [PATCH v2 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
Message-ID: <179667433804.3016786.6977060993961930314.robh@kernel.org>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
 <20261128-k5c-dt-v1-v2-2-eac2647049cd@gmail.com>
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
In-Reply-To: <20261128-k5c-dt-v1-v2-2-eac2647049cd@gmail.com>


On Sat, 28 Nov 2026 17:32:56 -0600, Rajan Yadav wrote:
> KickPi K5C is a Single Board Computer with Allwinner A133 SoC.
> Add its compatible.
> 
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v2:
> - rebased on next-20261127
> - moved AI note from commit message below "---" line
> 
> Anthropic's Claude Code (Opus 5.5) added the 5 YAML lines in v1.
> For v2 it rebased the patch onto next-20261127 and ran checkpatch,
> dt_binding_check and dtbs_check.
> I reviewed the code line by line, ensuring correctness and purpose
> of change.
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


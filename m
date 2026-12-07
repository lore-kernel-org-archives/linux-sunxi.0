Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674258;
	b=r0d7tc7OcSqdYoV3xtLM5usFqsebKV0hZfY4MjL0a3Jlw6UV0ah8czoOsjH8MEXSXNUt
	 FOGKZNP5j28DgyCcULpeNap5xkdnakOlYgSZRdvqBzYlwkiIgKnXO/gR/EjepBvTSHB4J
	 aOA3EDmvAuusNPy+WyvRmS83wCxDQ3341teE75ej5/81dzwiZPbopURI5ElzQAsuz80ik
	 +tg1K7G+1HTkpG8/z+o3BViX9kSsvxCXz9cyIy2a7bDW1adafSL9VykYrDBV9hXqZg0s9
	 LIVDOA8GP38oA2yeXvEC7L8HHVf7hfnUaZpDsNOYfeuAV3YM2+tq5XX+M4T4sc9Ew4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674258;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q3FWkKC18WSIPROaBiQhjvw7dsfef/YYHOVSljBAnZI=;
	b=hh2sfbtffIMgmdmJ21+TLMWfsvLHHZTM2IqRarBJLp+GTtc912QuO7KKOiHSvlfq1xM8
	 Kucrz6MM8Cieg7XHsyT+aa2JDfcqll9yXodVd321hdJtZKusYv9MoBKZv/8M0RN8v+RQt
	 4jvkHOwL6i9XI2VLF5hitr4EKNnpg4+Vhy/qZ9Hi1224M6X7UUXYYySjU4VaV8hpggqud
	 gdCBC5yiCdFbmWK/PYbKpwGhewa8ydxyEzZ5bis5ciBA9A2EwP0XMTz0R015Lbwx7ChN+
	 WdGEsIXnzWQ6VHQofB0xyEuMcNc00WaugW1v+B+q28krzJAeM5LDEmVNF+UGhlr+VUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9Qeq4xZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC25606A684;
	Mon,  7 Dec 2026 20:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9Qeq4xZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523D41F0093B;
	Mon,  7 Dec 2026 20:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674257;
	bh=q3FWkKC18WSIPROaBiQhjvw7dsfef/YYHOVSljBAnZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m9Qeq4xZ6lOgWp/60kOAe5q+1pwmjpVXV+JolOZfeYXrgmmhgxxTXvDupexPPxEET
	 0dQdd5nC5Kpc2LSTw19y68cTtpYAWxAKU38I6w8rW0ezHB4uDV2yHRLVBor1d2xGoo
	 aimAtdTdzbznwntATwwx51q33mawlDWDSU/2WdQZ5kV0mFKFkXkcYtBvPEdYSItt7O
	 ju6mPyhSLW+RdkV+dWmFYPOS/Vs5MpA9Ec23SEqX2HfkYIycDJcqgX/ZtrUlt0XjAz
	 h3q3BfId/AAlQSocA3gswxosFZ4uNzAkdFpcFN51u+j/Hm2GyzLDtjA4RH58j6u7Cs
	 0qgOaLTYPHiMg==
Date: Mon, 7 Dec 2026 14:10:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Samuel Holland <samuel@sholland.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Chen-Yu Tsai <wens@kernel.org>,
	devicetree@vger.kernel.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, netdev@vger.kernel.org,
	linux-sunxi@lists.linux.dev, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH net-next] dt-bindings: net: sun8i-emac: Require the
 mdio-mux node on H3 and V3s
Message-ID: <179667425542.3003996.1530337714048656295.robh@kernel.org>
References: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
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
In-Reply-To: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>


On Sat, 28 Nov 2026 19:00:43 +0000, Arun Iyengar wrote:
> Commit 0569929d9799 ("dt-bindings: net: sun8i-emac: Convert the binding
> to a schemas") dropped the mdio-mux requirement for H3 and V3s, but the
> driver fails the probe without the node. Restore it.
> 
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Found by Sashiko [1]. dt_binding_check is clean, dtbs_check of the in-tree
> H3/H5/V3/V3s/S3 DTBs is unchanged, and an orangepi-pc DTB without the
> node now fails. Developed with Claude (Anthropic); I reviewed it.
> 
> [1] https://lore.kernel.org/r/179551897695.3135.144965187993855310@kernel.org
> ---
>  Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


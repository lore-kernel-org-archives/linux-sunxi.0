Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642416;
	b=xjjySZKt2qxV+n6rIVoatSxF8P6GPOxk73hwiLr4aQgvXkIUVfVq0mXLQVtYiCwhJ2/k
	 mrw53oBcbltMRYmM7TOB/qrlGY//lASbbjyG+GLY5+4SF0L9d2xE9JAmrpn2jy3ncY2aF
	 jCt3X/Oqdo0OijhSNsrrmaUwHVoFeyFl3TVFbvkWBCJMZLaFYkPcF1QQWihsUcOcIGF6/
	 84gAhbOOEObwQ91+iEoH/LaxRi7viiHe0pRJWXZzJAj9UKoeqk7fducLIMgrtdzxkqdDO
	 ObcbPlbLiJC2y12vjsXU+rIXm5mGIbhU0flmVty+1C0SwN+aMiA/Sv1jc69E3QVzszQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642416;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uAmE8mi4itkTns6mcOmbaj3ksLt40uivotv8KobUKyY=;
	b=trC9Jm/Qhef0qm3SuRQb4a8fVJBAFO7bliO8bSuxGLVoEQ+K1M5PCZGvSspmrXydgPQ+
	 0bckPvDFWLSQg/VTYDx7+hCNjBKXetbqZwAtD49xPBTpit1xETfqVA/GnbZgy7Abwdu+e
	 c6a5sEmgYPz6kyZz2BsKDZEdUP/S30CePUuYZWDlXEaEdid0pAVth+4/ahWFjakA0DqXK
	 ArVvs7+Ej0DKFtO7s35djrZ67FNWuuzcmYL382dvLt+w/hEPRyPKq2t/sZwPkAxWpMSmx
	 FUAPwRoAvFgBF/ieiYnO06X35Gty2Vg2J0DKqLYPjvB7M8yyIxse/Jvc2qlWdqodxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRD7E4GJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFE6606A31F;
	Mon,  7 Dec 2026 11:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRD7E4GJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26AB31F00936;
	Mon,  7 Dec 2026 11:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642416;
	bh=uAmE8mi4itkTns6mcOmbaj3ksLt40uivotv8KobUKyY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HRD7E4GJbCy+uSgx0fHWcVuhDP+K2xaIhXv8iSX9VHipdYQa2kBJrK2j7ldBLjig6
	 SDgixXMEgqj6Nkm4Tr1vQu3Y9+qRD/GxYrcGPkySR7hRVJ+o8r8HD5JxvtasZ2IxUD
	 bx9BjI5DFJcwqbhT5PgfA1pDdp9luGOM8zzucldq/3wk9hPXjWTZiiCho5SFdM3DHo
	 bn+/cZ6aT6vZyfmk0wKZCr8r72c7gNuy60WLT5sN/993fgT1FWPq4bcK0SKnkdJU3t
	 vvkeiHphqk4A2sWpAERCGhg6cEVzwMkmUFtuDuzZoNTzfhkhctqQuWGLp3H6znHO6Q
	 eaz33+lmIp/Aw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9D13808236;
	Mon,  7 Dec 2026 11:20:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v5 0/6] net: stmmac: dwmac-sun8i: Fix the EPHY
 and
 MDIO mux ordering
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664241464.3586378.8310956802309636817.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 11:20:14 +0000
References: <20261128-sun8i-emac-mux-uaf-v5-0-0869f2ccdb8b@gmail.com>
In-Reply-To: <20261128-sun8i-emac-mux-uaf-v5-0-0869f2ccdb8b@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, p.zabel@pengutronix.de,
 linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-stm32@st-md-mailman.stormreply.com, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 28 Nov 2026 17:36:59 +0000 you wrote:
> Chen-Yu Tsai pointed out that the probe error path and remove() put the
> EPHY clock and reset before sun8i_dwmac_exit() uses them (patch 1).
> Sashiko and Maxime Chevallier pointed out that the EPHY lookup and the
> mux registration run after register_netdev(), and Maxime suggested
> registering the mux in the MDIO setup (patches 2, 5 and 6). Patch 2
> replaces "Defer probe when the EPHY clock is not ready" [1]. Patches 3
> and 4 make the stmmac probe error path, which a mux failure now takes,
> undo runtime PM and the resets as remove() does. Patch 4 also asserts
> the resets only after the MDIO bus is gone, so mdio_exit() runs with
> the MAC out of reset.
> 
> [...]

Here is the summary with links:
  - [net-next,v5,1/6] net: stmmac: dwmac-sun8i: Put the EPHY clock and reset after the MAC
    https://git.kernel.org/netdev/net-next/c/b842e3e88a5a
  - [net-next,v5,2/6] net: stmmac: dwmac-sun8i: Get the EPHY clock and reset before the MAC probe
    https://git.kernel.org/netdev/net-next/c/5a4c05fc5951
  - [net-next,v5,3/6] net: stmmac: Balance runtime PM when the probe fails
    https://git.kernel.org/netdev/net-next/c/629dffe918d9
  - [net-next,v5,4/6] net: stmmac: Assert the resets after unregistering the MDIO bus
    https://git.kernel.org/netdev/net-next/c/820aa9645ec5
  - [net-next,v5,5/6] net: stmmac: Add MDIO init and exit platform hooks
    https://git.kernel.org/netdev/net-next/c/8e6b1d3194a4
  - [net-next,v5,6/6] net: stmmac: dwmac-sun8i: Register the MDIO mux in the MDIO setup
    https://git.kernel.org/netdev/net-next/c/8c030d8e6901

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



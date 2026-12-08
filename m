Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700009;
	b=a/g67m8rbcnaQPgBGdob168fKGMFLBwqpZI7Z3tYIApfglTFr/RIOSMieQ/RkmszEPaC
	 WoWkWglG1OkZOJNu8DiTecQcXx9UnYHLNRpTxlQkANhkk9LHO7jpQfjFfwmMZstaRbknq
	 1jFvM16/IG99Q+jdTkEBpGQZV1J1wgChQ+UkvSDRTsFPdhWgXLY4LQxnyywBgenXQRzsG
	 DH1q+RaLdO7q9bt4o09hV6uCu45ffXi2g/Nu2s9K45E1P/3tC3gBR+oi27woLyjJMFYFP
	 1W4py9OOqgCpCCa1P5xbJwd513i9Drwl7m4cN0EM8yQWHOW8FTVTCIkaXapmYhKqSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZreI957np7BKYUWnj5II1ZYJosfn+nWFkHgEEJ7LDv8=;
	b=rR2eO1terd3mTHZJR8YKSKsiIOkueuVjMRi9FLQzHo3EeEg83ia6oz63t0kQ89+osmL1
	 g1YRaXtKLSYvWQ59W8Q7zQwnetSHiMb9B22ZYtktp1BJqqrdmTS1oYGRXe/OgmT3az/cI
	 Uh5azRIQDZ1I+abZ3naOm7eZTicF3xkuwyAdf6MreFLG1NZep39djX/zLjrG3QagCL8T2
	 I0kOqf7SuJLR3JqIv5GmwUfAyABTm7W8erWwbu1L2SBuI+ydoV6LdapNmeuLctXHZk3Ai
	 x8XeHxa6WZtjZZ0+QPxGQgwLVmGtcBFbWA3XMxyisYkzoBucL2eN9q4AmBMYT7NJtww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATEJKoKn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123D8606A333;
	Tue,  8 Dec 2026 03:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATEJKoKn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A491F0092B;
	Tue,  8 Dec 2026 03:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796700008;
	bh=ZreI957np7BKYUWnj5II1ZYJosfn+nWFkHgEEJ7LDv8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ATEJKoKnKGp17VNfaM1faKFri+kw1+xXpZgYWLPHrvpsMVOEh0GGtTbiyfJ+aRsE+
	 9CEKiasNVNfoKAqCzD7/CxZHBTJtjeasu4+hPpN+Gst+YEWHsL51bgk479YVEEgfq2
	 DUvepqM3OnRkn8bddniHNQmSg21oz7TIg6ki46XnwbePjeKLrLw40sIgb6sHi6zTkT
	 BjDgJDcO1LgGsrqjvGwPaD2Q0ZeTGBdnTRHEKUuN4QXXUpdGC1zZ1NVjIAjtRKpzcE
	 ONM2usdSSm15XBnmpi0n8NJIhp1mn3Lpupvvu2zkfjuPw8jlOZDRA2J4Ea6TMjRYbj
	 Y0HlPIB692evQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BFC3924A6D;
	Tue,  8 Dec 2026 03:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179670000714.439357.14711772461701534226.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 03:20:07 +0000
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 08:31:36 +0100 you wrote:
> On dwmac sun8i, the TX pause behaviour is controlled via 2 registers:
> 
>  - TX_FLOW_CTL_EN, to enable/disable TX pause and set a few extra pause
>    params,
> 
>  - EMAC_RX_CTL1, that configures the fifo thresholds to start/stop
>    sending pause frames
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow control in the RX mode setup
    https://git.kernel.org/netdev/net-next/c/fa54bbfafb9e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



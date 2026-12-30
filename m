Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651211;
	b=eQ8AoQiayo0DOlfc319mnsa4zZDah2XgsPAEqPquQKiYWysmEkLhRowD9PlNi09yEXw4
	 XnEa3Wd9ZTfGcZVESyyxc2PY4LkKNDyBOqCdA7ZSGRX6olRI7kibTR+cDaADQoVnq80qz
	 F4oueKT9AF7k/Tdubf7TRo7FfKaOnBt8TeSbejZAN8QXrRa/tVp7/pRGeUltN/kNSeoju
	 IsBaUdrwuGnaSQ0ne9ysKPWwIEhk5y70aM4CPQnyD8qs2W2IthvmEFXRBG9bhtMvXUzV9
	 l5cepe1eRos24GGQ9fg31Ja1UOhOeeerLOnlMQ4FpVWwQ7GxRd0BISdiW6QcO9G2YtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yLOlBoMwJgwvIJB0e3+UkvCYuvch985zy9au+UZUDP8=;
	b=gqkk89QoGHfWRGJPuvloldnhqmFMmjMyZQOHra4Ox2dg7TM6RDp1ag8j/a5ZN1W8JMnM
	 p+tR0fZccFISiPaneRvBhdHghkxDd0uy2QtUZLOP4DAX57Dc7DXvCbeKVIFHXgy1KnsxN
	 brLAxJ0BXAwoN8wVv9pOkHl5syUNEJ486e7tPd3OcwP7qtr/I0Ux8GWA1YYoglkJU+DkS
	 VoBVvLmIRA2jeqbKzORE7wJMwMWEWgyfPGUvXfMhRoGhxZJwtsZuNbGA+lwHzKTNj4dak
	 OQht1H5FhJNrTvF+dcbkOvsw4DJb9yl+rAYM9hJwG47ZCig2cBDE8LUd+jmUghKAsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XpMKp/LV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD845606A685;
	Wed, 30 Dec 2026 17:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpMKp/LV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856D01F00939;
	Wed, 30 Dec 2026 17:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651211;
	bh=yLOlBoMwJgwvIJB0e3+UkvCYuvch985zy9au+UZUDP8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XpMKp/LVm5kfxfdVcF8v988u5qtKJUGJXW5HelcTF05Rlr8lbVKYjWx8b911VuUZ3
	 WLJX1U8UORbltAlRMC/LaPj2USDmaaB/KHD/b10NLSoBqjYxxDIkOEfVja/3+28IxV
	 kCRndrd9miWZSvcS9roEiq3i4+5aj/Rbs2AqRgOCYAZ7kPwaF2Wf669vU/MBhMDdUT
	 JU+ENUBPQhYjQHz/aurUExAQyWuE49izDJYIQyKvA/rlf5wWbk4f0CFSsMaWVm/Mb2
	 XonTGzYj+M01em8b59UPgJXMmEgrQNx7n/hE9qzF09FX9BKAxPsSjVL/gPv5BYpxBa
	 faTiK6f7eOJ0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79DAB380820F;
	Wed, 30 Dec 2026 17:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/4] net: stmmac: Fix DMA threshold mode and TX
 underflow handling
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865121002.3595695.7502058988697670704.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:10 +0000
References: <20261223170835.89622-1-wens@kernel.org>
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 01:08:30 +0800 you wrote:
> Hi,
> 
> This v2 series fixes four DMA threshold-mode and TX underflow handling
> bugs in stmmac and dwmac-sun8i found while developing and testing jumbo
> frame and cut-through / threshold DMA support.
> 
> Per Maxime's review on v1, Patches 5-6 (the irq_ctrl_lock -> reg_lock
> rename, dwmac-sun8i DMA control serialization, and dwmac-sun8i TX
> underflow threshold bumping, which depends on the serialization) have
> been moved out to a separate net-next series with the lock rename split
> into its own patch.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/4] net: stmmac: Disable TX checksum offload in forced threshold DMA mode
    https://git.kernel.org/netdev/net/c/e9d14a8117cb
  - [net,v2,2/4] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding
    https://git.kernel.org/netdev/net/c/573e009ca5f5
  - [net,v2,3/4] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
    https://git.kernel.org/netdev/net/c/172507adfb5c
  - [net,v2,4/4] net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



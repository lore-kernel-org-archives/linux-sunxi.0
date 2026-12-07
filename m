Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613613;
	b=aY4QDikdLGguZlEdDKaSJWzr7ZXZZi+CmAGIg4hJxL0veUmeUl6ZwUZfDzAwTcKTUh5O
	 ELgBekyc68o2+top32cujhzusV69lg7Aa/HJvDv65eDZD1tV9sbMULAwjoMKNOG9Sv8w5
	 RflTw2jn4KO1cIUF+9u0QNXh8DwJJHlu3OAB/CLRbTVPfTvoe3jpZHUPj/5xzC8PuTCUw
	 2ji5f6CHOMzaAUdPlqX6m2eBV1GcL8Uc1hcy2kLoAsqUMCotNPUaLrQPqyd86fLWh+vYI
	 xJY9qle9PC2CY+xA64BJ6mQLtW/wq3957lxo2gS7r734qze0VLfn27vzYhXQPv77+hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=J1b0DJJrZ6F3oebcHUctStc+mepM7HIp2kDwHtRBB9k=;
	b=POZiEYJwz6Sw5cKkIzEM/9Z86cSFSZBk3WHZc6K3sY7AVII/f6mX5qCNXPjZacDPteUv
	 fte95J9kDmcRl6jZFqRBekK2n0DMwR8h9lKic7tRyf3bA1dMO+JHvgDJzowg9TTJrkkwM
	 Kn8JfQcfbu+qYVlqp5B2RbmtlR80xUvsPBgb2W9hu4RxHydYQRbpLpKmcER0Cfdavi7Pd
	 DnwD/B1SCioImGuwN0lLNg+NlVoZ5mysROV1vfVqPy9kXMBexDhGW/MJhc2kHZcflyGHG
	 6YaKcg2bK/RhG8k/G59mcpJmJAeyTspWxo0C8yNGgpz/BBa23vWy3iE+/kGx3FEnwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4eoSPGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06669606A332;
	Mon,  7 Dec 2026 03:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4eoSPGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E4E1F00A07;
	Mon,  7 Dec 2026 03:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613612;
	bh=J1b0DJJrZ6F3oebcHUctStc+mepM7HIp2kDwHtRBB9k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C4eoSPGhi7zRB8AY3jTzLyJDlBwvzWk50rDucrP0jMdaIwN/LX+hVtisoPStcNWRV
	 +46mkDpVHdSd0aZnZ5+jKMJugAdjoVA/Qjaju69qepU8vxPuatmiz/HpOHs3jsM7nI
	 SCcEio3T8l3ACcf7XpVKGq9Vbucyz3+u+751ifeqflPWSHT1l64y12GUESNB0jGIFz
	 BQWbj23BoDZZ590+cXKdLXemA+8WoDxjf4qcc9E5jFfEc6P1U9k/Y2P1QkNRQjRWiw
	 G9Ayrg4I1+OYw9q0Yyt5QjfMAHdqXYa2InfJAVyHfHJbhs/nWZ/E3ZOsxPKehhZvv6
	 tnjUF3IC+IlLg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AEC3808236;
	Mon,  7 Dec 2026 03:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-sun8i: Drop received MAC
 control frames
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661361115.3364559.341028820660175283.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:11 +0000
References: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
In-Reply-To: <20261128-sun8i-emac-ctl-frames-v2-1-fdfb23123c38@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, clabbe.montjoie@gmail.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 28 Nov 2026 17:28:09 +0000 you wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> sun8i_dwmac_set_filter() sets CTL_FRM_FILTER to "receive all control
> frames", so every PAUSE frame reaches the stack and is counted in
> rx_dropped. Leave it at 0, "drop", as the Allwinner BSP does; the MAC
> still obeys PAUSE.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: dwmac-sun8i: Drop received MAC control frames
    https://git.kernel.org/netdev/net-next/c/77591cd15c22

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



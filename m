Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720013;
	b=Q3ra5FESC8CJs/3YJcMghK/uPXIQ9bb7gK/YVegWbaz+xSNyu22k00QCLuhFKGEA5lms
	 7c8seOjunIsAWQi9HEWpNmxn+/ln9tw1SfKPuSy+Gam4S6kwpKPGY2aO5awhAkRpCPybm
	 RoKAFPknWwSZuBx68mInKh8vBoZxpXghc6UF7+ABlWrIwIQTcRZzZDJN8F75vI7oYc7/I
	 80BYifNYrlIu7yZfsIbsJmt/BSj+qC5wtO6ENbkj6OcvlljGtfsJNEBbTjc0MovFdihmX
	 aQKacmW3DTar3gCbxmsWDLSQ2CWSyOuTxWLMF9KaMb5OSEvbqp2VMAZyQW3KV3QmA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5TKrpxHSeLI1FU9fQSi6jqkMhdNrQhPG/RZPjektzQ8=;
	b=U0pWbGD9eP20os7LQzqjnLDzwjB9UyS3VBCojmmaA4QMs0S70AIB1llh7myWaHR4REdd
	 koDBmcctBw5QSuF/ThPUe3P6nInHoHl1v66kFnqyAEfervJys0zl3EyIBW1Bz1WorTPsB
	 coomnNvInERIBRTXZN+icGIxX/SOX6Xw0r1DRuvwP8H8dHCTw3ef8tX8EkS/2FRSy7iiA
	 D72kKD4JZb0PDEuhWC3B5niCtRXbgwYfiAw/2YbOeRIJ3b4/T9vKIUBOZiYz6VxAUDEoY
	 AOOvFUjyzyhhdOx3r3jNqeMoa4Ohilnr+AdW8KoM4YaNarvwhHiv9kOW1ZeRLZ1hCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEX2YXOV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB644606A33C;
	Sat, 19 Dec 2026 22:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEX2YXOV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9A11F000D9;
	Sat, 19 Dec 2026 22:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720013;
	bh=5TKrpxHSeLI1FU9fQSi6jqkMhdNrQhPG/RZPjektzQ8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IEX2YXOVhmycRGopx4sRDXivwhLycw5ZVtxfmBM5pViSImujzPkxcok9ht2fc7U00
	 /4j65KeQxhm7dtb6FhGWiMvzB4NKiCfAYimGCkHLEKlJWUg7/PDt5x3tnmfTpTuMJp
	 mpHdK+3G1ztj2Z0OLLp6PmacRRtHIh+jLadFfW2/o4GGemXBFutKAI2kVlboAhcIDE
	 vqCgDGPBEDl04a+Ll/RrBs8mToYCLkoCUAmhaJRTQwneIGdyhRsNQaVKXiVgoaemsJ
	 r6sX85EilN+xYZr2FSxCZWDDRi0xs3wumi4r6J8kX63C2xVFlc+stHbFeVgy3b7wMX
	 CQeRZcHJ/adJQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB3B39D237B;
	Sat, 19 Dec 2026 22:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772001200.2503627.4323425345801176872.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 22:40:12 +0000
References: 
 <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: 
 <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 11:46:00 +0100 you wrote:
> This is a preliminary series to fix MAC/DMA registers configuration
> while RXC clock is gated. Please note EST and PTP configurations
> are not fixed yet.
> 
> ---
> Changes in v3:
> - Fix possible race between stmmac_suspend() and
>   stmmac_set_rx_mode_async()
> - Rely on stmmac_set_rx_mode() in stmmac selftests
> - Move selftest changes in a dedicated patch
> - Link to v2: https://lore.kernel.org/netdev/20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com/
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] net: stmmac: implement ndo_set_rx_mode_async callback
    https://git.kernel.org/netdev/net-next/c/c8d543d9c844
  - [net-next,v3,2/3] net: stmmac: selftests: program the RX filter synchronously
    https://git.kernel.org/netdev/net-next/c/71683ce84c3e
  - [net-next,v3,3/3] net: stmmac: keep RXC running while accessing VLAN registers
    https://git.kernel.org/netdev/net-next/c/d9033222bd50

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136820;
	b=W2xjDK1bzyUgK8IycR2ughKDIXTaK1xHZH+rE1UYhbOBhh4PEV3ZtcVR/L0QdOelyMav
	 JgkuCkGyIi/joV+XSYA2Qnb8z4+nfRhQcssYO24TA+RTj+Lja3m7o0CKo0KPn3IgKagD1
	 TjodI9MxEDxRWhFvZVZTDWqdLgFvAdsHEc92o1ZpwDJZ9dXf1Mdo9Gx7dn6OYQp5CYFXU
	 QrH+9aEJbsJcpmtPvfa1Uph1vPQDTeffbjkttZqIZxMfv7hwIaXSzKN+E9Dqou5lTDUPX
	 XzhM0I21l1cvXUEKF441wotEVyYO9Tmej9J86v2nhhYmZsBKIz+BWIBy2/I+K+p/Ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136820;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FBgpvfoM/VDd7sDDdT5B3eTOHf1/KxPbkizNm9dQK1I=;
	b=dMbm2I7+Plx1lqoBITR5cPd4OIE3iRwF7+gVHtZ0IUxnS+NxXcY5lRqqZyS5Z596NJF+
	 330MlPErBGTn17J6c1OciM5qz1dL02ZGM9JJ8O5W5+2EweAk8xnsuV8XhtEVcLMus77pO
	 +BMruYibMVmb4O0yQgU9epX5C/KRW1ovflu/POEMXyRSiCHwESapWlEaHj8Ec8L91i08R
	 Ax13/lBcSS1fnpvnvPLov2CY0Oo58OJ9N71wLybvPDo0q3tkv4Y56IkVt4l/34TgOLGkt
	 Rtok6uKV0WASAv5Wy2u6TefgzwjutZE4D/IF9+zE6MjScnvsKYV+65BoMYHS/wW96Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuqg0ecz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C987A606A33A;
	Sun, 13 Dec 2026 04:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xuqg0ecz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2DDA1F00936;
	Sun, 13 Dec 2026 04:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136820;
	bh=FBgpvfoM/VDd7sDDdT5B3eTOHf1/KxPbkizNm9dQK1I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Xuqg0eczlm9kLHbKM+RvTg1DAp8m9NH0jVB5F40oTgxO58jmc8gRfbr1jjQYu6Q7+
	 ea7WZL3qj22ta7uuN7m8Gjq/7EThNk5mMkBCUHpPxf5+GSjBXyayDgXMV72Nd64/uW
	 B07Rtx50kQkM4jl8Y6s90GdTPUzo16CMSYOvuAUJ4CENQ+E+qNu8emsDjsZA48gDgL
	 ywYNDjY7tWCJE7yORVyhErdNdbCd9tAxs91uU/svP47niYBQ+DRSlYsyhw95ZT+j3S
	 DBw5c4FnX2ooz/0B6+/7hulzrdu6do7ZqTwGB1qLLt3RJeTctxsbmT3k1Lypt0D9xJ
	 qN3DefT4r0/lg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BA53808236;
	Sun, 13 Dec 2026 04:40:20 +0000 (UTC)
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
Subject: Re: [PATCH net v6] net: stmmac: preserve RX checksum capability when
 offload is disabled
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681914.1630761.14642702391011228606.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:19 +0000
References: 
 <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
In-Reply-To: 
 <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, peppe.cavallaro@st.com, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-sunxi@lists.linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 07 Dec 2026 12:35:37 -0700 you wrote:
> The GMAC, GMAC4 and XGMAC rx_ipc callbacks return whether checksum offload
> is enabled after programming the requested state. A zero return is
> therefore expected when hw->rx_csum is zero.
> 
> stmmac_hw_setup() treats every zero return as a lack of hardware support
> and clears plat->rx_coe. Disabling RX checksum offload with ethtool and
> then reopening the interface loses the saved capability. Subsequent
> attempts to enable offload are rejected by stmmac_fix_features(), which
> uses plat->rx_coe to filter NETIF_F_RXCSUM.
> 
> [...]

Here is the summary with links:
  - [net,v6] net: stmmac: preserve RX checksum capability when offload is disabled
    https://git.kernel.org/netdev/net-next/c/3c559a33bc33

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



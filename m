Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550806;
	b=Iice2HvXOEAMK9l1h05Fir1OK7d3zB4gyK+fDda4ar/f/hh7dAbEpyk+Fd6FgFSwnAIe
	 NggoN+KmxTFESxB9NMu6b8MvRaGK2GoxgvU7sckmYiENDYtih1lZSLmotxK4m2mHHbFRb
	 yOplQ3XO5kQ5Zk3noaW7LGAr1eKaOAmx7IPnxem2t+VxQUmWKl4fOeLRHq6uvRJzgMUf8
	 fEYo1S+qBSwdpr3I3MHTRJBRFueLj6QyQli6Fyzk6PFe6ia9TSFIpp5ss934DMtZrbS9D
	 h5RDsgvjThSkEvQdm5080Wz7VLmMKrDrFJvqvTCaptyoftwnXoRuV49PzowT8b3H9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9GYLtt95VWS7wp8437bmuLfwUZv3sUu7ksW/yGjBwp4=;
	b=S6Rq6zEmhn1eP7QtxbzuxhZzwjKwDcbMA8h6WepOu1/n0IK4SZIQlruPee9e1l+t2RKh
	 iqL2O/ZPZKIzD8cDM2eOxP0muqe0TUX9DeoT0fx2sVAx/si9uieKbroZlpqc3CE1NYy18
	 exXXPlAPYT0F3goNZYss7JBxj63yc+PpiHn0FYz8OziOOVyJajuQ2pBW3TeX1oX5eJSAp
	 JOElrnE9+ciFJGwhBsVcLGnN8TsXmyGnCO6nlFDTs4xNhnjaoAIozwZnpWHYUgTG6CyrU
	 TENL7FxeN5LPEGNCd3FX+K1zlYWHHGxbH9aXJVlz+wjnHdNxb+eTB+JtIFLQgYdemVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agI5LqmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37EE606A31D;
	Thu, 17 Dec 2026 23:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agI5LqmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E741F000DA;
	Thu, 17 Dec 2026 23:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550805;
	bh=9GYLtt95VWS7wp8437bmuLfwUZv3sUu7ksW/yGjBwp4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=agI5LqmKEW+zKiL1z89G8mdjiknMMh1AITdbxLsUIn2NAi02fp1nmsiRJ81umBJn5
	 yb2ACO9Dgfueq7ixifFTeStWSk46VdI3x0KJiPt89eq1H7bDcxgNOiumjtPxxEfoR0
	 QdV4eTcRpOeJK3rSSUs1siE4ISGk/bauviLyXCMhtTPsUtsVEL+Mad73qZGCwia8nw
	 4fXh7hvoEfZ38KjtTIHXFoV1aFq9fuvH+j9CjphaN4eiGUmmB0mAK2/X1PXsoUqXfW
	 4jwwEdH9lt6CB3Kq3xeopVhtcVDQKmDk9LPy4iscQh/axwdimVhOjJQmeKXAJtdCfC
	 WozM91VTI4baw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB9F380823D;
	Thu, 17 Dec 2026 23:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next] dt-bindings: net: sun8i-emac: Require the
 mdio-mux node on H3 and V3s
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179755080449.780663.13389428774553971444.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 23:40:04 +0000
References: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
In-Reply-To: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, mripard@kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 28 Nov 2026 19:00:43 +0000 you wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Commit 0569929d9799 ("dt-bindings: net: sun8i-emac: Convert the binding
> to a schemas") dropped the mdio-mux requirement for H3 and V3s, but the
> driver fails the probe without the node. Restore it.
> 
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> 
> [...]

Here is the summary with links:
  - [net-next] dt-bindings: net: sun8i-emac: Require the mdio-mux node on H3 and V3s
    https://git.kernel.org/netdev/net-next/c/b8e0cb21dabd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



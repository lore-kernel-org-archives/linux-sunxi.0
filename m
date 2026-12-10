Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903716;
	b=PRfNy+VydQvvMHQZXTeU7sOKGo+0zYNJaEo37Kirgtx8TOTlBbTBYtknV9K23uSkCbsY
	 UvSnxP3cN6vL/nvrAE/XJFuZrOmTsqf8w+HJ8YRDNdzRvdrUdNmbAyxhvZHPbrQVTW7h6
	 NlJvqeIJXKNJq34iLMVM/dTz/uPqVes01m7uExKMnFhVMhHvxA/omcU8b1aJ1yHUdk7nE
	 iRrjQUT1K869rt0hQPXjAkc6G7MVGzNn1+dsHMNDVKTBGXKAw2hSLv3RNaiOQ+KO90fDX
	 QL9ltx/Xwm+btNBr9oBXwMWTfwPL7ODQUeURWjtQgSyCmw6GXrFEkPdzy3DUPEcLSHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903716;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=a5PRgijYxzt9ojguE19WrCppzuEgy/zY9zDgk9ZJDIg=;
	b=K+MeYFenD8ioOFLgwafLfnYjPW7leenGiIlkLzzKRt7b3iTqqQre1CD0Y27xoV8tBIJz
	 zzaXgmRB28P8B9CWsHPhcEXefzwnB/8Ai4vnThdRVzXnIPa9I7xDhvHuegffQRstoa6yF
	 jznwrOJ/ZKb4AF/NtkGWzp8NRvfKdBxJP7vOUriY1/tGWMYB1DRdGlQeQyp1+pNP6kJOE
	 FIGY58/+T8RJ8oRxD2RxmgNr7m96CcaqcZ9kKzttsHd+kI7tLq3Crz+eV1pc5KRECQDYU
	 P15EAwvhN4EoctnwgmFhGuGU2t0IlKGLmOtJack+n4sTWp7eGk38e2PBMp/A76egCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUa18Uvv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6848B606A31D;
	Thu, 10 Dec 2026 11:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUa18Uvv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB2E1F0092B;
	Thu, 10 Dec 2026 11:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903715;
	bh=a5PRgijYxzt9ojguE19WrCppzuEgy/zY9zDgk9ZJDIg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GUa18UvvjUkm568bDrpQMleR5U9zUm81MsFxwH79CjqjIdbBYTdkasGOHeVzsZSqw
	 LS0La52GRJyrLdIeriV6czlSSDfzj3c/OnRBwAOAIgJFcHjfSp7ErmIFArp7cmaB7M
	 BGA5slEHAfKw/IOu9zXnhT9C/h2kjLGHM0+RvZNNBseYJKt0aEA2CSmO3tv024woK4
	 dvXQ7dqu3yrRsVp9UPxQ1hqJdZZt4S3lGH0oh1xe1otyyAr7ezKZSSWXf1oEtmhqaK
	 Z8IcmmN+wK63RHL6220JNJ+TOpX5BA/7gt/NzfZnDPfHq/FhjkYKidVtSC6CW+KgcZ
	 p+YIEdjAGG4vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C693811966;
	Thu, 10 Dec 2026 11:55:15 +0000 (UTC)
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
Subject: Re: [PATCH] net: ethernet: replace GPLv2 license headers with
 SPDX-License-Identifier
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179690371431.3049574.9823131710781017639.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:55:14 +0000
References: <20261206222830.341855-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206222830.341855-1-enelsonmoore@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: pabeni@redhat.com, phucduc.bui@gmail.com, liyouhong@kylinos.cn,
 Frank.Li@nxp.com, andrew@lunn.ch, bigeasy@linutronix.de, kuba@kernel.org,
 rosenp@gmail.com, marex@nabladev.com, bhelgaas@google.com,
 o-takashi@sakamocchi.jp, dakr@kernel.org, u.kleine-koenig@baylibre.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 marcin.s.wojtas@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, vz@mleia.com,
 horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun,  6 Dec 2026 14:27:49 -0800 you wrote:
> Many Ethernet-related files in contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file path from the
> header of one file, which is bad form, and fix a small formatting issue.
> 
> These changes were largely scripted.
> 
> [...]

Here is the summary with links:
  - net: ethernet: replace GPLv2 license headers with SPDX-License-Identifier
    https://git.kernel.org/netdev/net-next/c/5985a2e69cba

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



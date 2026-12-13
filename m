Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178811;
	b=Xx1FKRMX6IM/RPcAUTm9EgGOc434GU6aEDX9gsU1xiOpNq6MHnZIBxUCRKx4X1OKKsfq
	 rO892tdESUMH6eBFEaYqr1bnsK2NjNGQBOuCGxfrscaOzmyM/ijmwL4bOqTJk08+sfKml
	 lv1vOBiGT9bUpciDzbUKHWtgM/kfYv6aFEiHzaK7gMNRKAwkehkdqpTFynEoHcrwnDpT4
	 Io0LhiRdYdyuLXrlv2y6iaGzTUM14/cjz6Zrpvss3wOi6uKudujG/P+ObdeObmeuYe+an
	 P/hNeP3bfSjKMRrRrB9HBVMUroZukoFZ8MJQW2rXDH/UJM8p8FkSTBKaK4hvZI+XgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Jb5FgVM/JWz9+ve+N9So0lJkxsi+0h/FGRpENEuA6jM=;
	b=qSFkKfGmgPL+HzA+3bBJ6f0WNSmTD2IcdIgialX38Sf0Ec7GoP2q7Pn4fwvdjV0VkoSv
	 qa//TdDFpvq7cZAEwC1jIs3dl/0lJIsb0K59ASjmHGOqhNHiEfx49Xn6etNRDBF1wZjm8
	 ScwbqSMpyV6NrfdKLbwP+/YgJZNnU0NoT8XVVTV/Ar6oAIJ+F43J0f5VqqZpLuNUfzFxr
	 jw4nHNG54CvNvRSbVNmjyM0JXodOEk9gF1ULHFeetkWOZ8l1cCbMCvj4AKFbsxbsPfgM8
	 UAT3nutcH/56Sq+lZXCpcwz2TprzjMvZJZMeh66T7+uuM+O2vpnTdVTwmHc9jsYmRlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPSlfaUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6757606A31D;
	Sun, 13 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPSlfaUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F61F1F00936;
	Sun, 13 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178811;
	bh=Jb5FgVM/JWz9+ve+N9So0lJkxsi+0h/FGRpENEuA6jM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IPSlfaUxIMl9ycpshYoLkcqvYbPBFbYTV0gxB3XK04Nh3ts+hfuwHR6+VRmPddz5d
	 5gp8TeYzzdFSUldYBPtjICRAa9B2EWdWbB6YKVYEiFIatxqu+RtNRPEJkEWTVcLIxc
	 xYTqt3Exmxiy0BB10n8qBBiWCzLtSzu0A7NvtSNUjVyPpNAaiNLN7JeMRw/Ja4x0+C
	 POVn+kOJN/V1BHMcB3Ds0Km3KHZlnLKcVFVGSAAXGp9ya9Sx5kLgKRV7ucMUh3oUmk
	 AcHsRASue7KzOKRcBCjsfjnuPV4A99NPYQaAY05EP75WUbj6Ez0tt8/Lv9G8XHDhhv
	 wvoiHm3IMZVAw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B8F3808236;
	Sun, 13 Dec 2026 16:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717881010.1882138.13417545298574677555.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 16:20:10 +0000
References: 
 <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
In-Reply-To: 
 <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, vaksick@gmail.com,
 linux-sunxi@lists.linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 06 Dec 2026 23:35:21 -0700 you wrote:
> On an Orange Pi Zero 2W with an AC300 fused at 0x6, the 100BASE-TX
> link to an ASIX AX88179 repeatedly drops when the vendor driver
> programs 0x9. The link stays up with the factory code.
> 
> Mainline copied the vendor driver's +3 offset and four-bit mask for
> both packages. The TX trim field uses four-bit two's complement, so
> adding 3 to factory codes 5, 6 and 7 and keeping the low four bits
> selects -8, -7 and -6. In sweeps of all 16 settings, these gave the
> three weakest outputs: 28-33% below the AC200 test board's own factory
> level and 35-43% below the AC300 board's.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300
    https://git.kernel.org/netdev/net/c/3caa9b7e43fc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



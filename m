Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650626;
	b=xc3RLnaH0Iq/Cxmz3zlRNR5mwvmZWti3W4xOh7L2pRfBVPS4V2hXBe/Vk3Pvx+3UWpFW
	 HN6fSrteqwovesOAnHW03J6kEvewL8zdNKInmC53SklAeL+58WNzZllye9u54eS42eCBM
	 bbRgsyecEBsldGWK201Bj8lo0pQJUmoRG/uhfolu4EkP+iAHB9UC3+6ZHUwmGIWbzXkZC
	 S3CYIwfdxkK6K1m2HHEzx2sVGq+ugpNtNf/3eFxaXsn2Qr8ojieCLjyXX5IOkf91nILt7
	 cgarK1JnWlEZUrnGDclLVceEFtqTdavx9HT9QhyZofW2W4x9eG/ttxtoGs8iTXvSH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Utd3NyGbEDcta584FgNsBNrpzSE5A9suJOu5d4lTgBM=;
	b=IwjAo1Pc46EyVTKJIPnF0bOx67I4rji19MA27SzFFKB1VGq830l6g8zxeTBQ9/Kz/FJA
	 2teNAtVN5sDxmx3Z4QjNIQ8vjd0cfTrqce3I+t+g/TjLHCRfHAyLD0KpH/Ul5zsb5hfXe
	 pC2uDtNN9BXe3beC6thRS/OMTiPkT9c2N4GIpBLVOs7+eYcOY3aqo/fL/SGJQAgop+TwH
	 PILA2UM5YaDUjbaCYjOKBm6Ik0VkOZdZqK70eAWhAom2oIUv+09gjHPgWQ14NHoakCJGl
	 gXodxlv9kpCaYq4lYVUWmNuBu/YNyOKl5RFER8ucvLuTnLBS6DTGUSrsM/mTDBsw0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnH4126K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F7B606A31F;
	Wed, 30 Dec 2026 17:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnH4126K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D077E1F000C2;
	Wed, 30 Dec 2026 17:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650626;
	bh=Utd3NyGbEDcta584FgNsBNrpzSE5A9suJOu5d4lTgBM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LnH4126KvXI/SsBl8Ih0kpGQSglU2fdQknlYhPt0KWu8VBKYNFufBgXzcGf2T8b7b
	 iVbKCTQ3ogJ3GAhdEStUuFZcmF4qjA3Q+DDqFHdtXWfVyuT6zpoI2PZH4C6GZfRpf4
	 S2d5TW7URT1AIIDSkP60YuJz13yndhfEZAgptnqX/Ztkw6geMWvLXBEEyDa1nHIZNC
	 siq7il86Sn+I5zYvPXaTlxgW0Rq02EV4HAhS3bvrgkk/3UpcMmhnTCfBlheyzkEFKL
	 aK/vz/88c515OCjX9VC8ouAZimID8PSR7WX4i5zNJBFmRyA2CGwHrHQ9zhaS1Kz6cc
	 doCY26xlefJJg==
Date: Wed, 30 Dec 2026 09:10:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, Jernej Skrabec <jernej@kernel.org>, Samuel Holland
 <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, LABBE
 Corentin <clabbe.montjoie@gmail.com>, Arun Iyengar
 <aiyengar1990@gmail.com>, James Hilliard <james.hilliard1@gmail.com>,
 Nicolai Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH net v2 0/4] net: stmmac: Fix DMA threshold mode and TX
 underflow handling
Message-ID: <20261230091025.3a2c00bc@kernel.org>
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
References: <20261223170835.89622-1-wens@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 01:08:30 +0800 Chen-Yu Tsai wrote:
> This v2 series fixes four DMA threshold-mode and TX underflow handling
> bugs in stmmac and dwmac-sun8i found while developing and testing jumbo
> frame and cut-through / threshold DMA support.
> 
> Per Maxime's review on v1, Patches 5-6 (the irq_ctrl_lock -> reg_lock
> rename, dwmac-sun8i DMA control serialization, and dwmac-sun8i TX
> underflow threshold bumping, which depends on the serialization) have
> been moved out to a separate net-next series with the lock rename split
> into its own patch.

The last one that has the most AI comments looks moderately
independent of the rest, so let me take the first 3 patches
and please respin the last one (and reply to the AI comments
if they are incorrect).

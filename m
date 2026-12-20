Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782781;
	b=3g6QPGjxuJUJLl7O56pOh7t/RQXLZ2pzcPDQoCf3E8PilJmHT5Yt+xdEl992TI6rDVHB
	 HWFziTcZW0I0Zr+pbVM6ZPYw02tdAVHpTJfF7ksDeSQbJzh3GlTTEKbrbStqF/YGoY113
	 96QSZWJhHv9UFPdYRy3MMwuszuGLaO9iL2UhPQd1aEDpTwk/JzejooHDwaEgBR9L+jdrQ
	 ImlpjT9mKx/dh8roCspgAl3SFexe0pDwekfkCytSpin2dLjjHt4bsw3Ml1JtAGwnpM5Oq
	 3TRCnENGzpn/dslrprFJTy3v0OLWut3dfq/XOYPHRwWokC0K+XGw+Cp7k+EMN+NngLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782781;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H8hkQOj145NT42bOBLp4hN5KRsRZtHSy/9P18siqpG4=;
	b=fig4OqC+BWP5zPd9Asw60LMylom6TPo+49Yd42YixQlpeFzYLQpwfEyK3Gy0vj+H6v2w
	 9aXfDboMt8e9MejM4gTCFJDikVL5Ml3a0wAhzZraIVYnZuA/KMl2meAWwTimbZ6nPe7E+
	 Rlpi4cOParhEAp0xcTi+tJzY6/MT4UFfrlKMdPKmg2aRMH5nAGm7/hw+YlxYLm+9Ieqmu
	 m0JocgF4/+pJRNwUa0sI0sL3zLwmVv0CLXnWlroxWTDKpq+QW21rwBV22C9qI5ALQdZCB
	 VFa7TeTdtXI6ll4GdZMKaA7bCBK/8Dw7EoemVo0YtOTuJtP8aUW+VaBmw8ZFqffqsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnkMi+MW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCB2606A336;
	Sun, 20 Dec 2026 16:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnkMi+MW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88ECF1F00AE7;
	Sun, 20 Dec 2026 16:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782781;
	bh=H8hkQOj145NT42bOBLp4hN5KRsRZtHSy/9P18siqpG4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dnkMi+MWJ+raO2bLhTiROUstmXPPnjmiSpZj5Jgc6677/jC5RtBBFJYgGPuRPnt7s
	 jMU0vfXtDhTkE0Fr9hUm52HjRcwrAKGijtRv5B7oP7f96otcAJsl8JdYHKNSVAVa1p
	 H7u122BqfNQHfqqSTsndAgpfa5TE/T6gLk9Sy+oxkwcsjfLHpCmWos2cFcFVN8uYhC
	 LgW0x30fLuhG1ZIXtOtQeUIy9jL9Y5utZABarm3dYXm/iNQFOfJokGF1TgAJ0osCfU
	 hGUyoqGe4u1iKZTJJxHOt9EYJs8nQ4vKgHY/jAhZDGFQqT7aneCoUFBNH4rx2349cl
	 rkbeXVCncc5yg==
Date: Sun, 20 Dec 2026 08:06:19 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 LABBE Corentin <clabbe.montjoie@gmail.com>, Willem de Bruijn
 <willemb@google.com>, Ong Boon Leong <boon.leong.ong@intel.com>, Sam
 Edwards <cfsworks@gmail.com>, Oleksij Rempel <o.rempel@pengutronix.de>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v7 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Message-ID: <20261220080619.2b8b7cb0@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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

On Sat, 19 Dec 2026 19:58:55 -0700 James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.

net-next is closed, please pay more attention
https://lore.kernel.org/all/20261218131216.75238d79@kernel.org/
-- 
pw-bot: defer

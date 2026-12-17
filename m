Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550794;
	b=vGDJZA+C6ze1PyQgIez7Z/35f8ZNKfKaJDfb9LEfGXgeKgOxb/hdxFECXTcru8B9viR7
	 xZTvu9/3UhkOU/9jeBlEww4eDRzIJuibtvRwxx4ATzEOxwQYFtq3TNHIG4vqH3li6VHQt
	 ocqw0trF3pIxeRYox2knG/hbdybSejVDnKnzUdZhGn8SAbF5NB1cxhGUvWABlFDFnSmao
	 Qe+Z3Y/isr6fxR5pqs3tLpFxg9OVSMVP5wrhLHcJ3hJcecRmgGEUSANq6ac9SOYidrV1p
	 O8k25XurFJj/5On7RU1MVg1wFcjo67r5i98lHdoth7enUsQVxcbXVdVtHvXbs0HLmNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=34WU0NLFuGF06WOT9p7UNX2iuqV9+wcnw/kS9GZrneA=;
	b=cH5FKalKHeNsVF8WA7Ru8WvC2XmMZb/RV3zjdLom5IHa0m/Vd+p/Q8XDx0rpDbwzE4+Q
	 6gCc6c46sGbNGzI6KbLCxVL8NtN//sNtbO888i6YgJf5rbdyXmzaiRaAoJq7nx43f02Mw
	 0rpgs1Ld7vzs5exscy9wbSTMlklh/CP6mCGnU7z68niGho4c7+f8cfpq+sPXntvNHFAvO
	 dNPR4J1FdiP5AFLaJZqdELGTA014BOhNozJSPFVy6RriV5V+Fsl5XaRt/FOTgZbW7k2+9
	 bUwYlztpZv7H5XQlAsvcIH5gCNIVqHqdI/LVkJpRNeOmEN+sc195xOL6ub4cg/n3BnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWr1M6+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C53606A334;
	Thu, 17 Dec 2026 23:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWr1M6+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55411F000DA;
	Thu, 17 Dec 2026 23:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550794;
	bh=34WU0NLFuGF06WOT9p7UNX2iuqV9+wcnw/kS9GZrneA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PWr1M6+hd14yEUBdDjh5L6QXQQ8C/vek2UOCqPRZfGXKcxIdAXp2XUoNkzT7RWGDj
	 Z3E/O7HzSEQifRIZ/agOFRUKDERJ89ujXvPDiPRdKldiBzdr8uLphatsWGGT/U/4tc
	 /ZEgTY8cucvRTG3sdSsWt3KlVO0Fg2+s1QbFye4qRnkcDhr8I3yAcRPRdovvAWKoKO
	 aVmwyUDSczakqq6y2c65kCo+Ugu3pPaXdU7CJJvbcf3l71xnmcQhFnq0QoW1aAq1zQ
	 5E9/DmkB1PFbTVZs+1TsZrmw9VbZlKCcJ64X45cu4WIVbfZjq5pUDjVztKu6BjQGNO
	 X3+2sjzf0ekKA==
Subject: Re: [PATCH net 3/6] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold
 comparisons
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:53 +0000
Message-ID: <179755079324.3147.6213822236688454658@kernel.org>
In-Reply-To: <20261214173815.1457826-4-wens@kernel.org>
References: <20261214173815.1457826-4-wens@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "net: stmmac: dwmac-sun8i: Fix DMA RX/TX
  threshold comparisons" does not say when the wrong threshold encoding…

--

net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons

This commit changes the strict less-than threshold comparisons in
sun8i_dwmac_dma_operation_mode_rx() and sun8i_dwmac_dma_operation_mode_tx()
to less-than-or-equal, with a final else branch for the maximum threshold.
This matches dwmac1000_dma.c. Exact boundary values are no longer shifted
up one step, and values at or above the maximum are no longer programmed
as 0.

> shift exact boundary values (32/64/96 RX, 64/128/192 TX) up by one step
> and leave values at or above the maximum threshold (128 RX / 256 TX)
> programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
> stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

[ ... ]

> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")

[Severity: Low]

This isn't a bug, but could the commit message say when these threshold
values are actually used? The code change itself looks right.

sun8i_dwmac_probe() sets plat_dat->tx_coe = true. Unless
snps,force_thresh_dma_mode is set, stmmac_dma_operation_mode() then picks
SF_DMA_MODE for both directions:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_dma_operation_mode() {
    ...
	if (priv->plat->force_thresh_dma_mode) {
		rxmode = tc;
	} else if (priv->plat->force_sf_dma_mode || priv->plat->tx_coe) {
		...
		txmode = SF_DMA_MODE;
		rxmode = SF_DMA_MODE;
    ...
}

stmmac_bump_dma_threshold() also returns early in SF_DMA_MODE:

	if (unlikely(thresh == SF_DMA_MODE) || thresh > 256)
		return;

So the wrap back to 64 bytes after a bump to 256 can only happen in forced
threshold mode.

No in-tree Allwinner device tree sets snps,force_thresh_dma_mode. The
property only appears in the testing notes below the --- line, and those
notes will not end up in the git log.

The previous patch in this series, "net: stmmac: dwmac-sun8i: Fix the RX_TH
threshold encoding", says this directly:

    No Allwinner device tree sets it, so no in-tree board is affected.

Would a similar sentence help here, given the Fixes: tag?

Should the message also mention that the programmed values change for
forced threshold users? With the default tc of 64, TX is now programmed to
64 bytes instead of 128, and RX to 64 bytes instead of 96.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

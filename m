Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550793;
	b=G9iSwYPzHq7FAj2jOmhEQuobU1FfuOR21Q3irmgq3b0rmu6CHXyvCqhiUG7/O2J1HqJZ
	 V4wx1lJC6V+DHPIWt5p9g7n+8IBq6EwPlo1G3CWSiLE/hdOamJVgXQdGgcvayGgm04BKj
	 +5bCyCNd5RTjSYQJPDF9Df3PvgmwsS/KvmaNCoIlVxEUbzhaxSSe6Bdqc2mc0FVlal1yU
	 /pdDiHrRatFZwpRcP+OBiNKJAgN7wSIaehdCq9IZMeqzM0LrG9XHAwZ8DCt0di4u0gFWG
	 eAqFBS12UqWyJqGSdf+nbJlYcl0w5VDM1+W4oLcSqMikMjRX/hFKcHyKvDUobi/VX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550793;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LB/X3FncCW3k+0BpJr4Dcu2En6HdoJTHniMRoJXeZO0=;
	b=KeQcoVB0QdKbd4q1VEiZcNARf5edJxH1uUXRr/rmvWYc74wdQgwlk61dJuj4814DTjWv
	 OMY2CXPAf3RWOe8pXaXoZXxTHOeEg66Sbfe/Ehi/vWnEJ9RFIWGHpb2tSO+imZ9K/jhfI
	 2uxtRoFUwnssHw35+rUd4qZlpOa9XGk33q2E0hDZINgx1Ox+nqY66tGfPo3OXKBT8GwBv
	 caz0c+KUrVLmQ0OdVlor6+17/wHX4+0HPpgIRtDuTKj+j1Q7cz99jgcglm6Vh7hD0Q1vR
	 WDf8CZexd1+kFJS2yimWf30p4qllq0AZPI75RKsn3zAmtj5dz77I8Rc8/3YOPpMPb9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnpuHrv0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B4A606A31D;
	Thu, 17 Dec 2026 23:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnpuHrv0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304821F000D9;
	Thu, 17 Dec 2026 23:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550793;
	bh=LB/X3FncCW3k+0BpJr4Dcu2En6HdoJTHniMRoJXeZO0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mnpuHrv0l4xlZsq9YVYj7sgXvLW7kjDjNehTfJLLnyhb+2oSHX5UifpCbvMPGYyMp
	 JRIkMOyFZu6NkfIB3rZE86cmoxSehg0zG0omCzYq/d0RfsFL7yUurh0npb9PKj54L4
	 1fT6Il8AqOFwv/PsaShITpnSDWweu0+LjCEnB3xXkA6VOy54MKLOJLFXjtznEq7Pg4
	 1b6HEMwhTv41iudAiwxsu0vBoE8Noq7FbILCq+1EiYzDin+GodnJhCkHvjg1PWzsKT
	 5A1+YcZtCmMnCQ955pS6eyfnttxTSLmi+ONLi6JPsZOIEGfawHq5L9VonGcnSm9UbL
	 YiVDe/iRH9m4w==
Subject: Re: [PATCH net 2/6] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold
 encoding
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:51 +0000
Message-ID: <179755079167.3147.3908895943200658108@kernel.org>
In-Reply-To: <20261214173815.1457826-3-wens@kernel.org>
References: <20261214173815.1457826-3-wens@kernel.org>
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

- [Low] In sun8i_dwmac_dma_operation_mode_rx()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c), this patch swaps…

--

net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

This commit swaps the EMAC_RX_TH_32 and EMAC_RX_TH_64 encodings in
dwmac-sun8i to match the H616 user manual, where RX_TH 00 means 64 bytes
and 01 means 32 bytes. The values only matter in RX threshold DMA mode,
which needs snps,force_thresh_dma_mode.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 2ece7ba9dd73b..acb7be45255d0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -198,8 +198,9 @@ static const struct emac_variant emac_variant_h616_emac1 = {
>  /* Used in RX_CTL1*/
>  #define EMAC_RX_MD              BIT(1)
>  #define EMAC_RX_TH_MASK		GENMASK(5, 4)
> -#define EMAC_RX_TH_32		0
> -#define EMAC_RX_TH_64		(0x1 << 4)
> +/* RX_CTL1 RX_TH encoding (H616 UM 6.5.10): 00 = 64, 01 = 32 bytes */
> +#define EMAC_RX_TH_32		(0x1 << 4)
> +#define EMAC_RX_TH_64		0

[Severity: Low]
The encoding looks correct now. Does this commit on its own make the
programmed threshold worse for some tc values, though?

The only user of these macros is sun8i_dwmac_dma_operation_mode_rx(), and
this patch does not change its comparison ladder:

drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c:sun8i_dwmac_dma_operation_mode_rx() {
    ...
		if (mode < 32)
			v |= EMAC_RX_TH_32;
		else if (mode < 64)
			v |= EMAC_RX_TH_64;
		else if (mode < 96)
			v |= EMAC_RX_TH_96;
		else if (mode < 128)
			v |= EMAC_RX_TH_128;
    ...
}

When force_thresh_dma_mode is set, stmmac_dma_operation_mode() passes
rxmode = tc (TC_DEFAULT is 64). At this commit, the RX_TH values work out
as follows:

  tc < 32          -> 0x10 (32 bytes)
  32 <= tc < 64    -> 0x00 (64 bytes)
  64 <= tc < 96    -> 0x20 (96 bytes)
  96 <= tc < 128   -> 0x30 (128 bytes)
  tc >= 128        -> 0x00 (64 bytes)

That means tc = 32/64/96/128 program 64/96/128/64 bytes.

Before this patch, tc in [32, 63] got 32 bytes, because the swapped encoding
cancelled out the off-by-one in the ladder. This patch fixes the tc < 32
case, but the [32, 63] range goes from accidentally correct to wrong.

The next patch in the series, "net: stmmac: dwmac-sun8i: Fix DMA RX/TX
threshold comparisons", changes the ladder to <= with a final else. After
that change, tc = 32/64/96/128 map to 0x10/0x00/0x20/0x30. That patch also
carries the same Fixes: 9f93ac8d4085 tag, so only the bisect state between
the two patches is affected.

Should the commit message say that the comparison fix is needed for correct
behaviour? Right now that is only mentioned in the notes below the "---"
line. Would folding the two changes together, or ordering the ladder fix
first, avoid the intermediate state?

>  #define EMAC_RX_TH_96		(0x2 << 4)
>  #define EMAC_RX_TH_128		(0x3 << 4)
>  #define EMAC_RX_DMA_EN  BIT(30)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

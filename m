Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083728;
	b=Po4x/8ZurhCZMPZJfPcgixtLMXT89d/+wZlDoJD01Oif1QlHg8CE99dnqS2mRKurjcbe
	 YizHienm09aBHhFN8A9aIxtb84bBt4jZzu86gu/A8wg375sb6gpJu6nPT5A3SB66AObf7
	 xpi/NSgY6YJrBW4MQssBb3dLS5Qrgk868GAXSTahtK44dPHfGQJ8Q+30ieEV8d9ps7Twk
	 KGXtZi71nAXh26ZQ8fIaGflQcslle2SS/yXxHRg9b99q8Gqa1mamGZMgdRt0PgfNgLDpX
	 jxvdqkrIE/wbDfz4mfIGvw/j8ry1sNcV46y9RRcPbvCmDcV8aECEjPO6gi2gtBmYmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083728;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0W1S7JXljr4H8BBjMPwzS2NGD/uL+csVDOseKXcsz7Y=;
	b=JGMPd3tGEZic0on7443QUWfrpqnL7UEzeu06jtfpycbOCzUYf9UfD2jySL6fQKP42Vpf
	 EcosfdN/kjCJ31y9cJDH6WBnZgCcnfdnyBWOTnPk/5CKl5pYZJitkj50R8kWjrWMLAr9I
	 GiPe6y81j6Z2umdPRGt/KjNY3oymvtSfXvyZRK1UvdIeDPNTvOEkFB0bXDiUFuoMEdpkO
	 kLuJD+gDpwnSltRfSG/NNWWKdod7nGQz1QSz/i3bcqEYtURbZua9E4GAmMGGHFT0Z6xEJ
	 ACQwT6dG3kYeaH2x63gkwt5IjV+UKApuoTrcJc1k4Njbxl8azg3xOSLNTx6NiZnVzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZGqelFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722FF606A31A;
	Thu, 24 Dec 2026 03:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZGqelFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C1F1F000DA;
	Thu, 24 Dec 2026 03:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083728;
	bh=0W1S7JXljr4H8BBjMPwzS2NGD/uL+csVDOseKXcsz7Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IZGqelFIotTLXUX0obQ0DqTC5V6xnY1mMnm/jBxinredFiadUCITMzYdTEMfW9BvO
	 8QQC2Wr50InCMlWurkr623I4YmswSGLPS/jqlxos30NhXhffTICIo0cENj4ysCAScq
	 ul5sETFmlQzXqZKy4LJ3aA4fA1YfTPY3PRuV0F4ity/ip+BDARszbgikd5GTbq6yPU
	 brCxz2Kze7+9aojNDQ/7iicORMtXpNbEysi4KKybxcSJdzvp/zJ2YKt1Nkl/70HzJG
	 h38jZdUv48Hxr5I9BRk0cUoej3Z170Qx5zNtjPVOpBrGV6IpIeG4kUx6gt0l1gnYeB
	 sE4/Hu7eYtkuA==
Subject:
 Re: [PATCH net-next v7 7/7] net: stmmac: dwmac-sun8i: support ethtool rx-all
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:06 +0000
Message-ID: <179808372650.179043.8290679959419916330@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sun8i_dwmac_rx_status() in
  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c now returns…

--

net: stmmac: dwmac-sun8i: support ethtool rx-all

This commit adds ethtool rx-all support to the sun8i dwmac glue. Runt
forwarding in RX_CTL1 now follows NETIF_F_RXALL, and a new set_rx_all
callback toggles it at runtime. sun8i_dwmac_rx_status() now returns
rx_error_frame instead of discard_frame for runts and for frames with
wire errors that are at least ETH_HLEN + ETH_FCS_LEN bytes long.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index f01cbf56a537b..ad6ffdc5b2931 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -1152,8 +1170,12 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
>  		x->rx_desc++;
>  		return discard_frame;
>  	}
> -	if (unlikely(runt || (status & wire_errors)))
> -		return discard_frame;
> +	if (unlikely(runt || (status & wire_errors))) {
> +		/* Keep a complete Ethernet header after stripping the FCS. */
> +		if (len < ETH_HLEN + ETH_FCS_LEN)
> +			return discard_frame;
> +		return rx_error_frame;
> +	}

[Severity: Medium]
With rx-all enabled, can this deliver frames that the MAC cut short?

The wire_errors mask in sun8i_dwmac_rx_status() includes
RDES0_RECEIVE_WATCHDOG and RDES0_COLLISION:

	const u32 wire_errors = RDES0_CRC_ERROR | RDES0_MII_ERROR |
				RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION |
				RDES0_LENGTH_ERROR;

In the Synopsys RDES0 layout in descs.h, RDES0_RECEIVE_WATCHDOG (BIT(4))
means the receive watchdog expired and the frame was cut short. I could
not find Allwinner documentation that confirms the bit means the same
thing on the sun8i EMAC. If it does, a cut-off frame that fits in the RX
buffer passes the fits check and reaches this point as rx_error_frame.
That can happen with a 2K/4K bfsize and an MTU above 1500.

With NETIF_F_RXALL set, stmmac_rx_discard() lets the frame through.
stmmac_rx() then always strips the FCS:

		/* ACS is disabled; strip manually. */
		if (likely(!(status & rx_not_ls)))
			len -= ETH_FCS_LEN;

stmmac_rx_zc() does the same. A truncated frame has no FCS at its end.
Would this remove 4 bytes of real payload?

This also seems to conflict with the commit message:

    Allow packet captures to see complete frames that the sun8i MAC
    forwards with wire errors. [ ... ] Incomplete frames and DMA errors
    still require a drop.

It also conflicts with the comment on rx_error_frame in common.h:

	/* Complete frame with a wire error, deliverable only with RXALL. */
	rx_error_frame = 0x20,

Should the watchdog bit, and possibly the collision bit, stay on the
discard_frame path?

Separately, the commit message says:

    Mark these frames, including runts, as errored with an unverified
    checksum so stmmac can deliver them when rx-all is enabled.

Runts shorter than ETH_HLEN + ETH_FCS_LEN are still dropped here even
with rx-all enabled. The code comment explains why, but the commit
message does not. Could the message mention this limit?

>  
>  	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
>  	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com

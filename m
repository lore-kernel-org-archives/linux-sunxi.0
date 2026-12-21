Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821969;
	b=Wte7wV2oikOoLYwPxhr1RWpf46eUVdiL/ZJmZjPVWpfOPKOdp//cElY+0fiNIwIZRXlx
	 nTiZKpruYuc8T2b6yQ5AlzONv7rwtfgSEFAXOwdTibp8q8XFxkJSai2b8bDdl/rvcDN2T
	 mctqo8SHaTPc7lqNpwBxnGje1fbxwquKh+XQAIUV9A/TTJYI06B0/+DEP8dYXz7smWVZO
	 yleGWSKs7YCfLCxKE0pmGe0/vL4heHcrnl5dJgGgueVzcAmlgdoCwjyHYD4hlgMCc4mdE
	 UD+h7D7rKcnNBqKDJ1Vui/f8B8PcI+BqU8dJtSaPnGLc0h1I/PXpDSBqmdGTi0lVzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p59+boWGoiMVdxMatbe+csS+eEhZtFgD8WzcEvU2Hb8=;
	b=WNpFcsIrUYaCweg0IQzFUk7RHyEFvX4Fu8V3Vnsz/14AbCykrT1l1HMkPIpueZ6oJp7s
	 +DGsBys/te0FQe0Q1mWGgneJowmB0m8cjf548ZxxsrtLiYqqj4i5ub3dpP07BDvE3SRZJ
	 OgdSfiLgqszfLNewXRZCmaXsHGJuM4u/dCZ0YmO6HEJxYFP94KgGxW4EUsU9ic6tdSNWJ
	 pGikpgR3XUE4zFD3uwLrigvm7AOpnNvV7l+LBx5Nlk8Zr9bKbDErYShMdN9XLWWn7Z806
	 /LX9boLq4BHBWMaPDvW6QQnbR8rMxMSd8A5AR8edec555bWVMeZGG0PGRpAho95/WDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQG+ap0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DF0606A31A
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 02:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQG+ap0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CDE1F000D9;
	Mon, 21 Dec 2026 02:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821969;
	bh=p59+boWGoiMVdxMatbe+csS+eEhZtFgD8WzcEvU2Hb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LQG+ap0hXatHbzQpO0FvlBrLoIoC/pV8nRohu14SwnGHCEiM5OhCHT8x3IiiKU060
	 /BMjLBBO07qzC18a1l271DqdjhQx19bUyuwxujV41LQyJ9lPIW47nNEggPyzaie3K9
	 PBGPk1et+CJ10nYX3Acaz/Fs+MFL9G7lmz95DCdcos5zsdrtyfFT7fRmPNhwzZlbMW
	 vcKtMjq/IiWSldkxxNBYHzLqD/d0jGre0Y6DWy9PzU/iR6YvUKzg9oihRlYK2wgEx3
	 buWChZtYIRArLDkzxr/Bmsp2SWbPcOe79gb28Z3/DA3sgQK+hbNfw8tiNLTU/4xAbc
	 auccoeIbvqlvw==
Message-ID: <sashiko-outbox-280880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-2-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
 <20261219-submit-sun8i-rxall-v1-v7-2-7caa457267d8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 02:59:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: stmmac: sun8i_dwmac_rx_error_stats() spuriously counts
  sa_filter_fail
- [Low] net: stmmac: duplicate rx_status in stmmac_ops adds RX hot-path
  indirection
--

commit 4c8c1b6efd28d8e47f133ba5ac4901a84a791e88
Author: James Hilliard <james.hilliard1@gmail.com>

net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack

This commit enables hardware error forwarding on dwmac-sun8i and adds a
sun8i-specific RX status decoder so packets with IP or transport checksum
failures are delivered to the stack with CHECKSUM_NONE instead of being
dropped.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index e1cd070914f03..91188b72d71fd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -1077,11 +1074,97 @@ static void sun8i_dwmac_set_mac_loopback(void __i=
omem *ioaddr, bool enable)
>  	writel(value, ioaddr + EMAC_BASIC_CTL0);
>  }
> =20
> +static void sun8i_dwmac_rx_error_stats(struct stmmac_extra_stats *x, u32=
 status)
> +{
> +	if (status & RDES0_DESCRIPTOR_ERROR)
> +		x->rx_desc++;
> +	if (status & RDES0_OVERFLOW_ERROR)
> +		x->overflow_error++;
> +	if (status & RDES0_RECEIVE_WATCHDOG)
> +		x->rx_watchdog++;
> +	if (status & RDES0_SA_FILTER_FAIL)
> +		x->sa_filter_fail++;

[Severity: Low]
Should sun8i_dwmac_rx_error_stats() skip counting x->sa_filter_fail here?

As noted in sun8i_dwmac_rx_status(), the sun8i MAC sets
RDES0_SA_FILTER_FAIL even when source-address filtering is disabled, and
sun8i_dwmac_set_filter() never enables it.  With EMAC_RX_ERR_FRM set,
delivered bad-checksum frames now spuriously increment sa_filter_fail.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/eth=
ernet/stmicro/stmmac/hwif.h
> index ee139725dac28..f9a3494236a7d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> @@ -323,6 +323,8 @@ struct stmmac_ops {
>  	void (*set_mac)(void __iomem *ioaddr, bool enable);
>  	/* Enable and verify that the IPC module is supported */
>  	int (*rx_ipc)(struct mac_device_info *hw);
> +	/* Override the descriptor format's RX status decoder if needed */
> +	int (*rx_status)(struct stmmac_extra_stats *x, struct dma_desc *p);
>  	/* Enable RX Queues */
>  	void (*rx_queue_enable)(struct mac_device_info *hw, u8 mode, u32 queue);
>  	/* RX Queues Priority */

[Severity: Low]
As reported by Jakub Kicinski on v6 [1], is struct stmmac_ops the right
place for rx_status when struct stmmac_desc_ops already has an
identically typed rx_status callback?

Duplicating the callback here forces stmmac_get_rx_status() to perform an
extra pointer dereference and branch on every RX descriptor in both
stmmac_rx() and stmmac_rx_zc() for all stmmac controllers.

Since stmmac_hwif_init() already preserves a mac->desc set by
mac_setup(), guarding mac->desc in stmmac_dwmac1_quirks(), exporting
ndesc_ops, and supplying a copy with sun8i_dwmac_rx_status in
sun8i_dwmac_setup() would leave both RX hot paths unchanged.

[1] https://lore.kernel.org/r/20261219172047.118f9377@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-sun=
8i-rxall-v1-v7-0-7caa457267d8@gmail.com?part=3D2

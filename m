Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392593;
	b=yvSO7XaUpzLvaVokpETkBV1D+wCEemdds03VViurXtMAEN1Ppxusb6qX0V5x8q5418a5
	 jrLqnKwAu3U/ehITq57qSwvmXE9EZgZ8MxRGspgb303JI7pEnQZFAQj2sz0ABTRwIcEhi
	 Ud/IIjZjl8EFgVZAThOX7Y3rHfUizBHiM1G9NwBfW2OB3dW+ccjH90uA0YqY6v/mag6UJ
	 9DkfQvX+fTairAhyPGuRtdDmXL7oD7H/A1m9J3A4HkZG6tmHDQlX1VclemStvQUS55q5G
	 BPbOZIc55ZMkyLACg+kXMggA7PyFlcfkDYGbvy1isLmg7Z7I/LmqdUwJNqqqeonLRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392593;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2SRGMEDLJpoXkOVmovQfm7mFcQS+LrfR2dl/4Nfa+m4=;
	b=VjwGLct2rxTjWxZ6t1SkbLum5ErsQwHYXH5xndXpDm7Q5oXnF4URpnxsEBc34wg7vydh
	 owutVirosLiXT6lXOD+MsVKhk8S0fngmcVCr7sTMEIBKYuB9vH+Uu1HZpkE+5GZOaF3/8
	 WOHV5vsHyapv6DPbEwD/U3FCmdWd1K+jU+o7HjgA27Lz7nLJL9eEpVJr2IGJT1pUWSwQc
	 INlV56DZorBuDWTn2vhElZLLn6m7eQH8f3mJ9qyFjWhl8eHS0YR1jsLHF7mRgLG5zNE+a
	 elptByrDS62uokmgYteHh/2gPdGvi/Ylohi2SPzorF45AiJSfydvYPfML4f+t0g8U7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSLdDKai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770EE606A31A;
	Sun, 27 Dec 2026 17:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSLdDKai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419A51F000D9;
	Sun, 27 Dec 2026 17:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798392593;
	bh=2SRGMEDLJpoXkOVmovQfm7mFcQS+LrfR2dl/4Nfa+m4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XSLdDKai4YU+9aoYuIn7Wt2EK8F0oLj+3BMogMVkqkxixfQSLC1/ymlLFg2n4i6Xz
	 qs6UZP0QNsP5poNhG+q3Va6fyclfdQC/NwONwosFYhy0PtAGC6BRIlmbYJCG1IP7xj
	 c0UbjsfXlgc9Y7xLgKk41xjgTd8FN5LuFL6uRfQ4x579w3VRCVBXpcMdqCxPJ/7WGk
	 U50Q7A7fHPnS78gmCg21QtOYg7N1y9MFEnX9jmcsdJf2bpVj98VNu/LSOaGCXeD2Lw
	 E3aOzY/mJafdAHAjCWId8EIhfBsP32fkCK1VaWlbraOq/3P1BUYaFRUgzCMRwBPA9W
	 iOgnTMyWE6mBA==
Subject: Re: [PATCH net v2 2/4] net: stmmac: dwmac-sun8i: Fix the RX_TH
 threshold encoding
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de
Date: Sun, 27 Dec 2026 17:29:51 +0000
Message-ID: <179839259181.179043.12002415273977015087@kernel.org>
In-Reply-To: <20261223170835.89622-3-wens@kernel.org>
References: <20261223170835.89622-3-wens@kernel.org>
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

- [Medium] At this commit, sun8i_dwmac_dma_operation_mode_rx() in
  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c (lines 556-563)…

--

net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

This commit swaps the EMAC_RX_TH_32 and EMAC_RX_TH_64 values so they match
the RX_TH field encoding in the H616 user manual (00 = 64 bytes, 01 = 32
bytes). The values are only used in RX threshold mode, which stmmac selects
when snps,force_thresh_dma_mode is set. The commit message notes that a
following threshold-comparison fix is also needed for exact threshold values.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index e1cd070914f03..90d0b3822cbd0 100644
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

[Severity: Medium]
Does this regress tc=32 until the comparison fix is applied?

With snps,force_thresh_dma_mode set, stmmac_dma_operation_mode() passes the
tc module parameter unchanged as the RX mode:

	if (priv->plat->force_thresh_dma_mode) {
		rxmode = tc;

At this commit, sun8i_dwmac_dma_operation_mode_rx() in dwmac-sun8i.c still
uses strict comparisons with no final else:

	if (mode < 32)
		v |= EMAC_RX_TH_32;
	else if (mode < 64)
		v |= EMAC_RX_TH_64;
	else if (mode < 96)
		v |= EMAC_RX_TH_96;
	else if (mode < 128)
		v |= EMAC_RX_TH_128;

For exact threshold values, RX_TH in EMAC_RX_CTL1 then becomes:

	tc		before		after
	32		01 (32)		00 (64)
	64 (default)	10 (96)		10 (96)
	96		11 (128)	11 (128)
	>= 128		00 (32)		00 (64)

For tc=32, the swapped macros and the strict comparison previously cancelled
out and gave the 32 byte encoding. With only the macros corrected, tc=32 now
selects 64 bytes.

The wrong encodings for exact values of 64, 96 and 128 aren't introduced by
this patch, as those cases take the same branches before and after it.

The later patch in this series, "net: stmmac: dwmac-sun8i: Fix DMA RX/TX
threshold comparisons", resolves this by using <= with a final else. That
leaves bisection to this commit, or a stable backport of this patch without
the later one.

Would it make sense to fold the two patches together, put the comparison fix
first, or otherwise make sure they are backported as a pair?

>  #define EMAC_RX_TH_96		(0x2 << 4)
>  #define EMAC_RX_TH_128		(0x3 << 4)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223170835.89622-1-wens%40kernel.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132174;
	b=EeINtjloCACunhaactSgB8Yn8YHkRHdWDiw7T7VBT3TqfCODo44nu4PsKrwR8T1IK6HR
	 OmD2jzZqmrvWklLEjjV7rxzpe2ggwPxYhvG5NYppN5QEoguGOAXCaiWtrA7NopiVZd0eL
	 8KG799YEhiSjXkf0J7Fmhz9eOdzmKTFfDSGfLLz3me6zVriL3wo7/XuBO9QKNBOrAXX8h
	 3xgBr/37waKZRi68S4OjvPt6bNWTJjuVp+lJ8GbEANW1Tyxy4iPpksfnfSmpHEpxwdjLf
	 v/5NytFMWXaS8Elitpn1/+vpmxMx5Uw7inJIsENEDMK9wKXGkL6hKDggguiXGaAp6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e4EkTd9/6sQQ7dRgg/QScKURNyRi2JG7Iuw5fXfIKgo=;
	b=O6dX2nBHKhdEAiNLbTOFACGdfWoAZrkjqxcfuwtuhc9B/RQNoFhuUdLRXSscxqOJwcaU
	 s7uQ94xVu7+M54Wl2TTvw54D8h3Xsh4+BVBQ0GZf39ECjbgiuadLY9AIGAPH6deq3XOMf
	 LaLjyspaBK2sjDU+shrTQMubYvFgD+kafrVFjw8ns7w2Ym78Kc170uO/kTfaepYf3pfAA
	 +w83Qm5bdIq001lGCOoB67u9UgQwv0fy6FbjO/ZPgAwgcJwYHmAC0YX/NwvUna+/94aTO
	 52SwyxlvRAebPeUSqB9dllZMfKoT4CmzceTwMt3V1aK8lErZf7IgcU5VtDe88HWvPzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ognOGKid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF5B606A31A
	for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 17:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ognOGKid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168B61F000DC;
	Thu, 24 Dec 2026 17:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132174;
	bh=e4EkTd9/6sQQ7dRgg/QScKURNyRi2JG7Iuw5fXfIKgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ognOGKidjGOosqsF+31JKeWvFpiNqffHXkC5nzpNRtbUKM0vg403doMH3DgyifWxE
	 413WOEi/2J+GqxeRdLgycVlhePwJ2XO2upUffH6OsJcYHIpo345T4FJSlPeoIQ2+WW
	 zrCo2UjOAAM8vjfObP/d+7g/vo9EeD+uKDZOBGCP0QDAHCsM5xl+GDKRVMvfJySaJw
	 hSqtyzr97UCbgYFn1NA+ZGI981w5R/qxLtnPm8CU489IcZ5uNaBvHs43p8UZgCS6gR
	 NSX1zNKt6Xkyptqs72VS4LOiua02Vi2uiNPK6N+tra3i0Yn2nZ8is2gWdxT53N1I7D
	 ciuNkOYLEXuyg==
Message-ID: <sashiko-outbox-287555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 4/4] net: stmmac: Resume TX DMA after underflow
 in stmmac_bump_dma_threshold()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Tsai" <wens@kernel.org>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261223170835.89622-5-wens@kernel.org>
References: <20261223170835.89622-1-wens@kernel.org>
 <20261223170835.89622-5-wens@kernel.org>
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
Date: Thu, 24 Dec 2026 17:09:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: stmmac: tx_resume placed in second cacheline of
  stmmac_tx_queue
- [Low] net: stmmac: sun8i EMAC comment and log claim unreachable
  underflow path
--

commit e2febe0a3bc19ac6a5af5f29c688bc7f0113ebac
Author: Chen-Yu Tsai <wens@kernel.org>

net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()

This commit issues a TX DMA poll demand at the end of
stmmac_bump_dma_threshold() so TX DMA exits the suspended state after a
TX FIFO underflow.  On enhanced-descriptor cores, it defers the poll
demand to stmmac_tx_clean() via a per-queue tx_resume flag and schedules
TX NAPI so the TX FIFO flush runs first.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/e=
thernet/stmicro/stmmac/stmmac.h
> index a3701a8034600..c88c7d7747786 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -81,6 +81,7 @@ struct stmmac_tx_queue {
>  	unsigned int dirty_tx;
>  	dma_addr_t dma_tx_phy;
>  	u32 mss;
> +	atomic_t tx_resume;
>  };

[Severity: Low]
Should tx_resume be placed right after dirty_tx instead of after mss?

In struct stmmac_tx_queue, dma_etx is cacheline-aligned on SMP, so on
64-bit systems the fields through dirty_tx occupy 60 bytes and leave a
4-byte padding hole before dma_tx_phy and mss in the next cacheline.
Appending tx_resume after mss puts it in that second cacheline.

stmmac_tx_clean() reads tx_q->tx_resume on every TX NAPI poll across
all stmmac controllers, and stmmac_tso_xmit() writes tx_q->mss in the
same cacheline.

Moving tx_resume immediately after dirty_tx fills the existing 4-byte
hole in the first cacheline at zero struct-size cost.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 7389fb5812738..9501d58102510 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -2897,6 +2897,34 @@ static void stmmac_bump_dma_threshold(struct stmma=
c_priv *priv, u32 chan)
>  		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
> =20
>  	priv->tx_threshold[chan] =3D thresh;
> +
> +resume:
> +	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
> +	 * sun8i EMAC until a transmit poll demand is issued after clearing
> +	 * the underflow status bit. For enhanced descriptors, defer the
> +	 * poll demand until stmmac_tx_clean() finishes flushing the TX FIFO
> +	 * in enh_desc_get_tx_status().
> +	 */

[Severity: Low]
Is the sun8i EMAC mention in this comment and the commit message
accurate for this tree?

stmmac_bump_dma_threshold() is only called on tx_hard_error_bump_tc
from stmmac_dma_interrupt() and stmmac_msi_intr_tx(), or on
tx_err_bump_tc from stmmac_tx_clean().

In dwmac-sun8i.c, sun8i_dwmac_dma_interrupt() sets tx_hard_error (never
tx_hard_error_bump_tc) on EMAC_TX_UNDERFLOW_INT, sun8i_dwmac_dma_init()
does not enable that interrupt, and dwmac-sun8i uses ndesc_ops, so this
path is unreachable on dwmac-sun8i in the current tree.

Because EMAC_TX_UNDERFLOW_INT is only observed alongside RX or TX
interrupts, the fallback status[chan] =3D=3D tx_hard_error check in
stmmac_dma_interrupt() also misses it when handle_rx or handle_tx is
set.

Dropping the sun8i EMAC reference from the comment and commit message
would keep them consistent with this tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170835.8962=
2-1-wens@kernel.org?part=3D4

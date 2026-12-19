Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667388;
	b=LMz0H5vWozAfFEqIkE72rOL/LdnTaAtxqoSLnyA1+YimLpehojWHKyp908OqbZmp9LKs
	 NUp8ITk2sYumi/0SwFTqZ7Pkalhhf2RDfXvcoyw7fMMdj1r7VFEAygaWXXzeBIDAQeAUo
	 5eDAhoEZL+8hFrClsk049QqI/LHoX5zrWZRodHCkg8xuwjN82Yyek9koqs4hM4kd+KFVx
	 aQjpFdots9YtpEfcOJHO4OUR2nkv+pMH5gaGOImrAJhbHlTfvmIWzFmE+K+dM7e39qKY8
	 nb0cQjnUiogQWx/H4XdQ6XZwkcQXokyoNK9mRfGzxbb+Io3XfzNjVVTmVTMgJlAIE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667388;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=R6TeK6paVsKejFtnWAV6/uUjYjOTcM4C9QAPsfH62MA=;
	b=4/MpTTgXMXKmX2sQGBpDr0kl9f+z9igqOVelpMk7tIJT49CZqcRw0XhQtZfMkAH/HSLB
	 RfEA8C90oszYYAEgFw56nwRlglW5MJWuh5I4hL8DqajV4uiWGfSSgYgSbm03VQ3xWINu3
	 vhC1BmT/1k8GpmHOyIRpz+Nr0Ld2IFHUYhydpr3Jf/i6oRUmgFBOJo+B7KPgd1EqDIqxS
	 uPWTmlXRB/o9jTm+qnHzI7GFt7s10QGWJUjSDXupaNUXs61oKHYl9az6+FTgyOlkhs+B0
	 WR1SeIYxW+TZfClxA7tEcMJmoTa1q16Yzht74wpAqqBeLUh0E6sPvrA6iLakrDyjpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FEiGEug9;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFA0606A32F
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 08:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFA0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FEiGEug9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 926991A1B2E;
	Sat, 19 Dec 2026 08:03:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4D95A6088C;
	Sat, 19 Dec 2026 08:03:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 76E57103C1105;
	Sat, 19 Dec 2026 09:03:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797667384; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=R6TeK6paVsKejFtnWAV6/uUjYjOTcM4C9QAPsfH62MA=;
	b=FEiGEug9W5a8rZIoBOeUdkpPGbSzYH7vQd1QklRvFJEmiFxQF+Amwjq/s2N3Dx0GOMLO7T
	YAz/fKGgL6eqXySaD+0/ZWvllahoF/MJhLBQGnqXPb6zh5e/xGuGBMmIndpdNazePYdt0z
	fCPO99lBPtWm2edIMTRcsieLbRfqeiWwRJKyqazEZWjF0tegvftulZx4wiJJnVTU+Ej7k6
	qor1yJQsG2OtNFj7zHhHzU41wlIP8QNyrWoysbuYtedPqYdPykV8Y9MqioiV5Om7APn/d+
	wqT8bZcGOCzby9vc/QXlCiIsmkRISD1km12pYfiOYrwyU5rCP/QClqf7DJuyWA==
Message-ID: <f59412d4-4cad-49fc-9939-f79930807bc7@bootlin.com>
Date: Sat, 19 Dec 2026 09:02:59 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 5/6] net: stmmac: dwmac-sun8i: Serialize RX/TX DMA
 control updates
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-6-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-6-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/14/26 18:38, Chen-Yu Tsai wrote:
> Unlike Synopsys DWMAC100/1000 cores, where the TX poll demand is a
> separate write-only register, Allwinner EMAC packs EMAC_TX_DMA_START
> (bit 31), EMAC_TX_DMA_EN (bit 30), and the TX threshold / mode bits
> (EMAC_TX_TH, EMAC_TX_MD) into the same register EMAC_TX_CTL1 (0x14),
> and similarly packs EMAC_RX_DMA_START, EMAC_RX_DMA_EN, and the RX
> threshold / mode bits into EMAC_RX_CTL1 (0x28).
> 
> Because sun8i_dwmac_enable_dma_transmission() runs from TX paths with
> hard IRQs enabled while sun8i_dwmac_dma_stop_tx(),
> sun8i_dwmac_dma_start_tx(), and (for TX underflow threshold bumps via
> stmmac_bump_dma_threshold()) both sun8i_dwmac_dma_operation_mode_tx()
> and sun8i_dwmac_dma_operation_mode_rx() can run from hard IRQ context,
> unlocked read-modify-write updates to EMAC_TX_CTL1 and EMAC_RX_CTL1 can
> race and lose threshold or DMA-enable updates (for instance during
> stmmac_suspend() or XSK pool reconfiguration, which stop RX DMA before
> TX DMA while IRQs remain live). In addition,
> sun8i_dwmac_enable_dma_transmission() unconditionally sets
> EMAC_TX_DMA_EN, allowing an in-flight poll demand to re-enable TX DMA
> after sun8i_dwmac_dma_stop_tx() has stopped it (for example during
> stmmac_tx_err() ring teardown or suspend).
> 
> Rename mac_device_info::irq_ctrl_lock to reg_lock to reflect its wider
> use for shared MAC control registers, pass struct stmmac_priv * to the
> enable_dma_transmission DMA op, serialize all live EMAC_TX_CTL1 and
> EMAC_RX_CTL1 read-modify-writes with priv->hw->reg_lock, and only assert
> EMAC_TX_DMA_START in sun8i_dwmac_enable_dma_transmission() when
> EMAC_TX_DMA_EN is already set.
> 
> Discovered by an AI code review agent while auditing TX underflow
> threshold-bump concurrency on dwmac-sun8i (theoretical race, not
> observed at runtime); drafted with Antigravity (AI coding assistant)
> under the author's direction and review,

who's "the author" ? would be great to write the commit logs by hand,
which is more digestable than the AI output, and nicer for reviewers :(

> compile-tested with W=1 C=1 on
> arm and arm64, and hardware-tested on Allwinner H616 and Rockchip
> RK3328/RK3568.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> ---
> Note on overlap: James Hilliard has complementary work in progress for
> net-next that similarly renames hw->irq_ctrl_lock to hw->reg_lock and
> serializes EMAC_RX_CTL0/EMAC_RX_CTL1 updates in dwmac-sun8i:
>   https://lore.kernel.org/r/20261207-submit-sun8i-rxall-v1-v5-4-218cf8d99913@gmail.com
> The same lock name (reg_lock) is used here intentionally to minimize
> conflict between the two series.

It would be easier to review with on one side the lock rename, then
extending what it protects in another patch. And this is a theoretical
race as you say, so this should go to net-next.

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h  |  6 ++---
>  .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 22 +++++++++++--------
>  .../ethernet/stmicro/stmmac/dwmac1000_core.c  |  4 ++--
>  .../net/ethernet/stmicro/stmmac/dwmac4_core.c |  4 ++--
>  .../net/ethernet/stmicro/stmmac/dwmac_dma.h   |  3 ++-
>  .../net/ethernet/stmicro/stmmac/dwmac_lib.c   |  3 ++-
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   |  4 ++--
>  drivers/net/ethernet/stmicro/stmmac/hwif.c    |  2 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h    |  5 +++--
>  .../net/ethernet/stmicro/stmmac/stmmac_fpe.c  |  4 ++--
>  10 files changed, 31 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504..4e5d0a0b5864 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -641,10 +641,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
>  
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Serializes updates to shared MAC control registers. */
> +	spinlock_t reg_lock;
>  };
>  
>  struct stmmac_rx_routing {
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 8e2bd9738775..7c9ef7bb759f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -5,6 +5,7 @@
>   * Copyright (C) 2017 Corentin Labbe <clabbe.montjoie@gmail.com>
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/clk.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
> @@ -20,16 +21,12 @@
>  #include <linux/pm_runtime.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/regmap.h>
> +#include <linux/spinlock.h>
>  #include <linux/stmmac.h>
>  
>  #include "stmmac.h"
>  #include "stmmac_platform.h"
>  
> -/* General notes on dwmac-sun8i:
> - * Locking: no locking is necessary in this file because all necessary locking
> - *		is done in the "stmmac files"
> - */
> -
>  /* struct emac_variant - Describe dwmac-sun8i hardware variant
>   * @syscon_field		reg_field for the syscon's gmac register
>   * @soc_has_internal_phy:	Does the MAC embed an internal PHY
> @@ -415,20 +412,22 @@ static void sun8i_dwmac_dma_start_tx(struct stmmac_priv *priv,
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_TX_CTL1);
>  	v |= EMAC_TX_DMA_START;
>  	v |= EMAC_TX_DMA_EN;
>  	writel(v, ioaddr + EMAC_TX_CTL1);
>  }
>  
> -static void sun8i_dwmac_enable_dma_transmission(void __iomem *ioaddr, u32 chan)
> +static void sun8i_dwmac_enable_dma_transmission(struct stmmac_priv *priv,
> +						void __iomem *ioaddr, u32 chan)
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_TX_CTL1);
> -	v |= EMAC_TX_DMA_START;
> -	v |= EMAC_TX_DMA_EN;
> -	writel(v, ioaddr + EMAC_TX_CTL1);
> +	if (v & EMAC_TX_DMA_EN)
> +		writel(v | EMAC_TX_DMA_START, ioaddr + EMAC_TX_CTL1);
>  }
>  
>  static void sun8i_dwmac_dma_stop_tx(struct stmmac_priv *priv,
> @@ -436,6 +435,7 @@ static void sun8i_dwmac_dma_stop_tx(struct stmmac_priv *priv,
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_TX_CTL1);
>  	v &= ~EMAC_TX_DMA_EN;
>  	writel(v, ioaddr + EMAC_TX_CTL1);
> @@ -446,6 +446,7 @@ static void sun8i_dwmac_dma_start_rx(struct stmmac_priv *priv,
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_RX_CTL1);
>  	v |= EMAC_RX_DMA_START;
>  	v |= EMAC_RX_DMA_EN;
> @@ -457,6 +458,7 @@ static void sun8i_dwmac_dma_stop_rx(struct stmmac_priv *priv,
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_RX_CTL1);
>  	v &= ~EMAC_RX_DMA_EN;
>  	writel(v, ioaddr + EMAC_RX_CTL1);
> @@ -540,6 +542,7 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_RX_CTL1);
>  	if (mode == SF_DMA_MODE) {
>  		v |= EMAC_RX_MD;
> @@ -564,6 +567,7 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
>  {
>  	u32 v;
>  
> +	guard(spinlock_irqsave)(&priv->hw->reg_lock);
>  	v = readl(ioaddr + EMAC_TX_CTL1);
>  	if (mode == SF_DMA_MODE) {
>  		v |= EMAC_TX_MD;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> index 66337cfd9824..78eada27ef97 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> @@ -70,11 +70,11 @@ static void dwmac1000_irq_modify(struct mac_device_info *hw, u32 disable,
>  	unsigned long flags;
>  	u32 value;
>  
> -	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
> +	spin_lock_irqsave(&hw->reg_lock, flags);
>  	value = readl(int_mask) | disable;
>  	value &= ~enable;
>  	writel(value, int_mask);
> -	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
> +	spin_unlock_irqrestore(&hw->reg_lock, flags);
>  }
>  
>  static int dwmac1000_rx_ipc_enable(struct mac_device_info *hw)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> index 259e2ebed8c1..9207af800db0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> @@ -71,11 +71,11 @@ static void dwmac4_irq_modify(struct mac_device_info *hw, u32 disable,
>  	unsigned long flags;
>  	u32 value;
>  
> -	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
> +	spin_lock_irqsave(&hw->reg_lock, flags);
>  	value = readl(int_mask) & ~disable;
>  	value |= enable;
>  	writel(value, int_mask);
> -	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
> +	spin_unlock_irqrestore(&hw->reg_lock, flags);
>  }
>  
>  static void dwmac4_update_caps(struct stmmac_priv *priv)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac_dma.h b/drivers/net/ethernet/stmicro/stmmac/dwmac_dma.h
> index e1c37ac2c99d..c3f82fea7813 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac_dma.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac_dma.h
> @@ -142,7 +142,8 @@ static inline u32 dma_chan_base_addr(u32 base, u32 chan)
>  #define NUM_DWMAC1000_DMA_REGS	23
>  #define NUM_DWMAC4_DMA_REGS	27
>  
> -void dwmac_enable_dma_transmission(void __iomem *ioaddr, u32 chan);
> +void dwmac_enable_dma_transmission(struct stmmac_priv *priv,
> +				   void __iomem *ioaddr, u32 chan);
>  void dwmac_enable_dma_reception(void __iomem *ioaddr, u32 chan);
>  void dwmac_enable_dma_irq(struct stmmac_priv *priv, void __iomem *ioaddr,
>  			  u32 chan, bool rx, bool tx);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c b/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
> index a0383f9486c2..c5168dba5f71 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
> @@ -28,7 +28,8 @@ int dwmac_dma_reset(void __iomem *ioaddr)
>  }
>  
>  /* CSR1 enables the transmit DMA to check for new descriptor */
> -void dwmac_enable_dma_transmission(void __iomem *ioaddr, u32 chan)
> +void dwmac_enable_dma_transmission(struct stmmac_priv *priv,
> +				   void __iomem *ioaddr, u32 chan)
>  {
>  	writel(1, ioaddr + DMA_CHAN_XMT_POLL_DEMAND(chan));
>  }
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09..0125a12c48f5 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -35,11 +35,11 @@ static void dwxgmac2_irq_modify(struct mac_device_info *hw, u32 disable,
>  	unsigned long flags;
>  	u32 value;
>  
> -	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
> +	spin_lock_irqsave(&hw->reg_lock, flags);
>  	value = readl(int_mask) & ~disable;
>  	value |= enable;
>  	writel(value, int_mask);
> -	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
> +	spin_unlock_irqrestore(&hw->reg_lock, flags);
>  }
>  
>  static void dwxgmac2_update_caps(struct stmmac_priv *priv)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> index 8d26b43ab2a6..df7ce8051ff5 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -341,7 +341,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
>  		needs_setup = false;
>  	}
>  
> -	spin_lock_init(&mac->irq_ctrl_lock);
> +	spin_lock_init(&mac->reg_lock);
>  
>  	/* Fallback to generic HW */
>  
> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> index 8ae95e91a36a..4b6c13f2829f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> @@ -191,7 +191,8 @@ struct stmmac_dma_ops {
>  	/* To track extra statistic (if supported) */
>  	void (*dma_diagnostic_fr)(struct stmmac_extra_stats *x,
>  				  void __iomem *ioaddr);
> -	void (*enable_dma_transmission)(void __iomem *ioaddr, u32 chan);
> +	void (*enable_dma_transmission)(struct stmmac_priv *priv,
> +					void __iomem *ioaddr, u32 chan);
>  	void (*enable_dma_reception)(void __iomem *ioaddr, u32 chan);
>  	void (*enable_dma_irq)(struct stmmac_priv *priv, void __iomem *ioaddr,
>  			       u32 chan, bool rx, bool tx);
> @@ -254,7 +255,7 @@ struct stmmac_dma_ops {
>  #define stmmac_dma_diagnostic_fr(__priv, __args...) \
>  	stmmac_do_void_callback(__priv, dma, dma_diagnostic_fr, __args)
>  #define stmmac_enable_dma_transmission(__priv, __args...) \
> -	stmmac_do_void_callback(__priv, dma, enable_dma_transmission, __args)
> +	stmmac_do_void_callback(__priv, dma, enable_dma_transmission, __priv, __args)
>  #define stmmac_enable_dma_reception(__priv, __args...) \
>  	stmmac_do_void_callback(__priv, dma, enable_dma_reception, __args)
>  #define stmmac_enable_dma_irq(__priv, __args...) \
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
> index b6b5ef7c8fc4..8b1ad7e1445d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
> @@ -73,7 +73,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
>  	unsigned long flags;
>  	u32 value;
>  
> -	spin_lock_irqsave(&priv->hw->irq_ctrl_lock, flags);
> +	spin_lock_irqsave(&priv->hw->reg_lock, flags);
>  	value = readl(ioaddr + reg->int_en_reg);
>  
>  	if (pmac_enable) {
> @@ -88,7 +88,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
>  	}
>  
>  	writel(value, ioaddr + reg->int_en_reg);
> -	spin_unlock_irqrestore(&priv->hw->irq_ctrl_lock, flags);
> +	spin_unlock_irqrestore(&priv->hw->reg_lock, flags);
>  }
>  
>  static void stmmac_fpe_send_mpacket(struct ethtool_mmsv *mmsv,


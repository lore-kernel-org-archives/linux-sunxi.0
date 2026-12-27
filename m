Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392596;
	b=he2LjjBrzsrRvDjQ261R9eSG5eQbcvhkBDGjOhkNkEzkiMFu5spZOTuQ2g3ftM2v/RmY
	 FQ9gNPJqa/Y12JJ40yPqjHNCi8vb3xtf22ONMvr2ZMvyKD9QsofvcUQBn6eW96Qe2ov2R
	 aZvvVSlx90WUrTEozoAkDlJlexMGJ1qH5kgJ/O305kUBaLvUtAWLeHs6zI4jvDICvWc1q
	 MHVRaokiwb+0/LtfOY4C/D8fzIhqZUHs3lxEJQIBAXAsH2vfzhDdMEmgQ5VrEIhAjdddV
	 XRpI0V2s27mIQjAWtbM4LHpGhw3uwcWE5wfFYcf8UpbPsiXmiAT/AOaq9QtHF1vjaPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392596;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YUEkcYJmzS8kR/jcpdAKColtbSqMU8RVaWvAj7XBGr8=;
	b=xxLUOC+im/IDpBFxNjme82Y26XKCRQsmkGbprQZY7jbqFf1N4kl1C5Uj2jBJa6zHi8+8
	 xkx4IuVwocC5j81moY1gVyJzY186gaYHMdTGM46TsfXqC7TUaxnP1QgWU95SKeovzHiol
	 RNi3/kPWhIzYqgb9jxwFXoQieg8qywur6LY+DP9ildlADRrjCNheifmEmspH8tSmj+Df7
	 dMQI2Eu1J3mkPeCiDelkCIEq1Dx4TniEilGP1uLyx0jMdkqxbmUS+p/3BTYxThpq4ysQx
	 ij9UKEe5iysxb5+hYcMqxG5PjJiL9pYCNFdCMDDvpU9jefdAaLL8igb7+BAk2JPpi4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKZ6egug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35942606A324;
	Sun, 27 Dec 2026 17:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKZ6egug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32EF41F000D9;
	Sun, 27 Dec 2026 17:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798392596;
	bh=YUEkcYJmzS8kR/jcpdAKColtbSqMU8RVaWvAj7XBGr8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LKZ6egugaEB/XoNbZEp/GQfLVc0moDnyAb2He8PF0xh6fF2pULUFUdpFAHXLyOURV
	 vlef/1ubpEh93MpwTX0+/XbfTPxx8SV0HpZ2RckEJn+R38717nBi2ZsQGBYrd5ZEBJ
	 h4qbRULG4wDqCSg+8tBLtBtPYvQbgv9zLY2EIkBwNg/bZ4ePmA0gaBwwI/vqVu0Le9
	 xFg1rVQZ3jkKaQn+Nfg3iFIIJBMKY4Z3Iq6wu7LvN2PmUPrbYdpM7YeYWZFK/ESeFZ
	 PJO93yKmiAbM0+fTgohBRURSSuFUVSIP4YLRjBLNas7ztzcbaHc1AvbQe1NkCBzwVs
	 y0S7ZMhk/pDDA==
Subject: Re: [PATCH net v2 4/4] net: stmmac: Resume TX DMA after underflow in
 stmmac_bump_dma_threshold()
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de
Date: Sun, 27 Dec 2026 17:29:54 +0000
Message-ID: <179839259478.179043.11409812023115638362@kernel.org>
In-Reply-To: <20261223170835.89622-5-wens@kernel.org>
References: <20261223170835.89622-5-wens@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 (4) · Medium: 3 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message and the new comment in
  stmmac_bump_dma_threshold() present sun8i EMAC (H3/H616/H618) as…
- [Medium] The TX FIFO flush that the new deferred resume depends on
  always targets DMA channel 0.
- [Medium] The flush-before-resume ordering that the patch introduces for
  enhanced descriptors is not enforced against concurrent transmitters.
- [Medium] On enhanced-descriptor cores, stmmac_tx_clean() consumes
  tx_q->tx_resume before it has examined any descriptor, and issues the…
- [Low] net: stmmac: tx_resume placed in second cacheline of
  stmmac_tx_queue

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  dwmac_dma_interrupt() reads the status from DMA_CHAN_STATUS(chan) and…
- [High] This problem wasn't introduced by this patch, but the TX NAPI
  poll handlers can start the TX coalescing hrtimer after teardown has…
- [High] This problem wasn't introduced by this patch, but
  dwmac_dma_flush_tx_fifo() busy-waits with no timeout for the self-…
- [High] This problem wasn't introduced by this patch, but stmmac_xmit()
  transfers ownership of the first descriptor without a DMA write…
- [Medium] This problem wasn't introduced by this patch, but a TX hard
  error that coincides with a normal completion triggers no recovery.
- [Medium] This problem wasn't introduced by this patch, but DMA_CONTROL
  (CSR6) is modified by unlocked read-modify-write sequences from both…

--

net: stmmac: Resume TX DMA after underflow in stmmac_bump_dma_threshold()

This commit issues a TX poll demand after a TX FIFO underflow so that the TX
DMA engine leaves the SUSPEND state. Normal-descriptor cores get the poll
demand directly from stmmac_bump_dma_threshold(). Enhanced-descriptor cores
set tx_q->tx_resume, schedule TX NAPI, and issue the poll demand from
stmmac_tx_clean() after descriptor cleaning.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 7389fb5812738..9501d58102510 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -2897,6 +2897,34 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
>  		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
>  
>  	priv->tx_threshold[chan] = thresh;

[Severity: Medium]
This is a pre-existing issue, but can the threshold written to hardware here
be overwritten by a concurrent TX FIFO flush?

dwmac_dma_flush_tx_fifo() in dwmac_lib.c does an unlocked read-modify-write
of DMA_CONTROL from NAPI, while stmmac_bump_dma_threshold() rewrites the same
register (for channel 0) from hard IRQ context through
dwmac1000_dma_operation_mode_tx().

stmmac_disable_dma_irq() only masks DMA_INTR_ENA_TIE, so the underflow
interrupt can still arrive while TX NAPI is running:

NAPI
dwmac_dma_flush_tx_fifo()
    csr6 = readl(ioaddr + DMA_CONTROL);       <- old threshold

    hard IRQ
    stmmac_bump_dma_threshold()
        stmmac_set_dma_operation_mode()       <- new threshold
        priv->tx_threshold[chan] = thresh;

    writel((csr6 | DMA_CONTROL_FTF), ioaddr + DMA_CONTROL);
                                              <- old threshold restored

The hardware would then run with a lower threshold than
priv->tx_threshold[chan] records, until a later bump rewrites it. The ISR can
also write DMA_CONTROL while DMA_CONTROL_FTF is still pending.

Should these accesses share a lock?

> +
> +resume:

[Severity: Medium]
This isn't a bug introduced by this patch, but is there a case where a TX
hard error reaches neither this resume path nor stmmac_tx_err()?

In dwmac_dma_interrupt() (dwmac_lib.c) and loongson_dwmac_dma_interrupt()
(dwmac-loongson.c), a stopped TX process or a fatal bus error replaces an
earlier tx_hard_error_bump_tc:

	ret = tx_hard_error;

If RI or TI is set in the same status read, handle_rx or handle_tx is then
ORed into ret.

stmmac_dma_interrupt() uses an exact comparison for the error case, and
stmmac_msi_intr_tx() does the same with its own status variable:

	if (unlikely(status[chan] & tx_hard_error_bump_tc)) {
		/* Try to bump up the dma threshold on this failure */
		stmmac_bump_dma_threshold(priv, chan);
	} else if (unlikely(status[chan] == tx_hard_error)) {
		stmmac_tx_err(priv, chan);
	}

With tx_hard_error | handle_tx, neither branch is taken. The error has been
acknowledged, and TX stays down until ndo_tx_timeout() resets the adapter.

Would testing status & tx_hard_error be more appropriate in both handlers?

> +	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
> +	 * sun8i EMAC until a transmit poll demand is issued after clearing

[Severity: High]
Can a sun8i EMAC underflow reach this code at this commit?

In dwmac-sun8i.c, sun8i_dwmac_dma_init() does not enable the underflow
interrupt, so an underflow raises no interrupt by itself:

	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);

When a later RX or TX interrupt exposes the latched bit,
sun8i_dwmac_dma_interrupt() reports tx_hard_error rather than
tx_hard_error_bump_tc:

	if (v & EMAC_TX_UNDERFLOW_INT) {
		ret |= tx_hard_error;
		x->tx_undeflow_irq++;
	}

With handle_rx or handle_tx also set, stmmac_dma_interrupt() calls neither
stmmac_bump_dma_threshold() nor stmmac_tx_err(), because the latter needs
status[chan] == tx_hard_error.

The suspended TX DMA then gets no poll demand, which looks like the same
stall this commit describes.

The commit message also says:

    Hardware-tested on Allwinner A20/H3/H616/H618 and Rockchip RK3328

The dependency of the H3/H616/H618 runs on a follow-up net-next sun8i series
is only mentioned below the --- line, so it is lost once the patch is applied
or backported through the Fixes: tag.

Could the sun8i interrupt enable and status mapping changes be included here,
or the sun8i claims dropped from the comment and the changelog?

> +	 * the underflow status bit. For enhanced descriptors, defer the

[Severity: High]
This is a pre-existing issue, but is the underflow status bit actually
cleared for channels above 0?

dwmac_dma_interrupt() in dwmac_lib.c reads the per-channel register but
acknowledges channel 0:

	u32 intr_status = readl(ioaddr + DMA_CHAN_STATUS(chan));
	...
	writel((intr_status & 0x1ffff), ioaddr + DMA_STATUS);

For chan > 0, UNF and every other status bit stay set in the register they
were read from, and channel 0 events that were never processed may be cleared
instead.

With a level-triggered line, can one underflow on such a channel make the
interrupt fire continuously, re-entering stmmac_bump_dma_threshold() each
time?

loongson_dwmac_dma_interrupt() writes DMA_CHAN_STATUS(chan) for the same
layout. This would need a platform that uses the generic handler with
snps,tx-queues-to-use or snps,rx-queues-to-use greater than one. No in-tree
user of that combination was identified.

> +	 * poll demand until stmmac_tx_clean() finishes flushing the TX FIFO
> +	 * in enh_desc_get_tx_status().
> +	 */

[Severity: Medium]
Does the flush described here target the right channel on multi-channel
devices?

enh_desc_get_tx_status() calls dwmac_dma_flush_tx_fifo(ioaddr) without any
channel information, and the helper in dwmac_lib.c always uses the channel 0
register:

	u32 csr6 = readl(ioaddr + DMA_CONTROL);
	writel((csr6 | DMA_CONTROL_FTF), ioaddr + DMA_CONTROL);

Loongson multichan devices use 4 or 8 TX queues, and
loongson_dwmac_dma_interrupt() returns tx_hard_error_bump_tc per channel. If
the core reports enhanced descriptors, an underflow on channel N would give:

stmmac_bump_dma_threshold(priv, N)
    tx_resume = 1 for queue N

stmmac_tx_clean(N)
    enh_desc_get_tx_status()
        dwmac_dma_flush_tx_fifo()             <- flushes channel 0
    stmmac_enable_dma_transmission(N)         <- resumes channel N

Can this discard frames in flight on channel 0, and restart channel N without
its FIFO having been flushed?

[Severity: High]
This isn't a bug introduced by this patch, but what happens if the flush
never completes?

dwmac_dma_flush_tx_fifo() in dwmac_lib.c waits for the self-clearing bit
without a timeout:

	do {} while ((readl(ioaddr + DMA_CONTROL) & DMA_CONTROL_FTF));

It is reached in softirq context with the netdev TX queue lock held:

stmmac_tx_clean()
    __netif_tx_lock_bh()
    enh_desc_get_tx_status()                  <- ETDES0_UNDERFLOW_ERROR
        dwmac_dma_flush_tx_fifo()

The DWMAC documentation requires the PHY transmit clock to be running for the
flush to complete. If that clock stops around an underflow, for example on
link loss or when the PHY gates its clock, can this CPU spin forever?

The new deferred resume schedules this path directly from the underflow
interrupt. Would readl_poll_timeout_atomic() with an error fallback work here?

> +	if (!priv->plat->enh_desc) {
> +		stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);

[Severity: High]
This is a pre-existing issue, but can TX DMA see a partly written descriptor
from stmmac_xmit() on weakly ordered CPUs?

stmmac_xmit() in stmmac_main.c fills the first and fragment descriptors and
then transfers ownership with no preceding dma_wmb():

	/* Set the OWN bit on the first descriptor now that all descriptors
	 * for this skb are populated.
	 */
	stmmac_set_tx_owner(priv, first_desc);

For normal descriptors, ndesc_set_tx_owner() is only:

	p->des0 |= cpu_to_le32(TDES0_OWN);

stmmac_xdp_xmit_xdpf() has the barrier at the equivalent point:

	dma_wmb();
	stmmac_set_tx_owner(priv, desc);

The doorbell write in stmmac_xmit() orders only its own restart. A DMA engine
that is already running, or one restarted by this new hard IRQ poll demand,
could observe OWN before the buffer address, length or fragment descriptors
are visible.

Should stmmac_xmit() have a dma_wmb() before stmmac_set_tx_owner()?

> +	} else {
> +		struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[chan];
> +		struct stmmac_channel *ch = &priv->channel[chan];
> +		struct napi_struct *tx_napi;
> +
> +		atomic_set(&tx_q->tx_resume, 1);
> +		/* Order flag visibility before scheduling TX NAPI */
> +		smp_mb();

[Severity: Medium]
What prevents a concurrent transmit from restarting TX DMA before the flush?

stmmac_xmit() and stmmac_xdp_xmit_xdpf() both call
stmmac_enable_dma_transmission() unconditionally and never look at
tx_q->tx_resume. On an enhanced-descriptor core:

CPU0 hard IRQ
stmmac_bump_dma_threshold()
    atomic_set(&tx_q->tx_resume, 1);
    __napi_schedule(tx_napi);

CPU1, holding the netdev TX lock
stmmac_xmit()
    stmmac_enable_dma_transmission()          <- DMA leaves SUSPEND

CPU0 NAPI
stmmac_tx_clean()
    __netif_tx_lock_bh()
    enh_desc_get_tx_status()
        dwmac_dma_flush_tx_fifo()             <- DMA already running

The restart and the flush are in separate TX lock sections, so the lock does
not order them. Can the flush then discard frames that DMA has just fetched?

> +		tx_napi = tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
> +		if (napi_schedule_prep(tx_napi)) {
> +			unsigned long flags;
> +
> +			spin_lock_irqsave(&ch->lock, flags);
> +			stmmac_disable_dma_irq(priv, priv->ioaddr, chan, 0, 1);
> +			spin_unlock_irqrestore(&ch->lock, flags);
> +			__napi_schedule(tx_napi);

[Severity: High]
This isn't a bug introduced by this patch, but the new underflow path adds
another way to schedule these poll handlers. Can they start the TX coalescing
hrtimer after teardown has already cancelled it?

stmmac_napi_poll_tx() and stmmac_napi_poll_rxtx() in stmmac_main.c call
stmmac_tx_timer_arm() after napi_complete_done(). napi_disable() waits for
NAPI ownership to be released, not for the poll function to return.

With an MTU change under traffic:

CPU1 softirq
stmmac_napi_poll_tx()
    napi_complete_done()
    stmmac_tx_timer_arm()
        !napi_is_scheduled(napi)              <- true, then delayed

CPU0
stmmac_change_mtu()
    __stmmac_release()
        napi_disable()                        <- returns at once
        hrtimer_cancel(&priv->dma_conf.tx_queue[chan].txtimer);

CPU1
        hrtimer_start(&tx_q->txtimer, ...)

CPU0
    __stmmac_open()
        memcpy(&priv->dma_conf, dma_conf, sizeof(*dma_conf));

Does that memcpy() overwrite an hrtimer that is still queued, corrupting the
per-CPU timer queue?

> +		}
> +	}
>  }

[ ... ]

> @@ -2917,11 +2945,16 @@ static int stmmac_tx_clean(struct stmmac_priv *priv, int budget, u32 queue,

[ ... ]

> +	/* Sample before cleaning; avoid an atomic RMW in the common case. */
> +	tx_resume = unlikely(atomic_read(&tx_q->tx_resume)) &&
> +		    atomic_xchg(&tx_q->tx_resume, 0);
> +
>  	entry = tx_q->dirty_tx;
>  
>  	/* Try to clean all TX complete frame in 1 shot */
> @@ -3039,6 +3072,9 @@ static int stmmac_tx_clean(struct stmmac_priv *priv, int budget, u32 queue,
>  	}
>  	tx_q->dirty_tx = entry;
>  
> +	if (unlikely(tx_resume) && tx_q->dirty_tx != tx_q->cur_tx)
> +		stmmac_enable_dma_transmission(priv, priv->ioaddr, queue);

[Severity: Low]
This is a minor layout point, but could tx_resume go right after dirty_tx
instead of at the end of struct stmmac_tx_queue?

dma_etx is ____cacheline_aligned_in_smp. On 64-bit SMP with 64-byte
cachelines, the offsets from dma_etx are:

    xsk_frames_done    +48
    cur_tx             +52
    dirty_tx           +56
    (4-byte hole)      +60
    dma_tx_phy         +64   <- next cacheline
    mss                +72
    tx_resume          +76

stmmac_tx_clean() now does atomic_read(&tx_q->tx_resume) on every call,
for every core type, including those where enh_desc is 0 and the flag is
never set. Before this patch, normal TX completion did not touch the
cacheline holding dma_tx_phy and mss, so each TX NAPI poll now loads one
extra cacheline.

stmmac_tso_xmit() also writes tx_q->mss in that same cacheline whenever
the MSS changes, so with TSO traffic the line can bounce between the
transmitting CPU and the one running TX NAPI.

Moving the new field up would fill the existing hole, in a cacheline
that stmmac_tx_clean() already reads and writes, without growing the
struct:

	unsigned int cur_tx;
	unsigned int dirty_tx;
	atomic_t tx_resume;
	dma_addr_t dma_tx_phy;
	u32 mss;

[Severity: Medium]
Is it possible for this poll demand to be issued before the FIFO flush has
happened?

In stmmac_tx_clean(), tx_resume is consumed before any descriptor is examined,
and this check depends only on the sampled flag and a non-empty ring.

The flush only runs when enh_desc_get_tx_status() in enh_desc.c sees the
underflowed descriptor with OWN clear. Before that point it returns early:

	if (unlikely(tdes0 & ETDES0_OWN))
		return tx_dma_own;

If the underflow interrupt can be handled before the descriptor write-back is
visible to the CPU, the sequence would be:

first stmmac_tx_clean() pass
    atomic_xchg(&tx_q->tx_resume, 0)
    status & tx_dma_own, break                <- no flush
    stmmac_enable_dma_transmission()          <- DMA running again

later stmmac_tx_clean() pass
    ETDES0_UNDERFLOW_ERROR seen
    dwmac_dma_flush_tx_fifo()                 <- flush with DMA active

Whether the hardware allows that ordering isn't clear from the driver source,
but nothing in the code appears to rule it out.

Could the resume be tied to the underflowed descriptor having been reclaimed,
with tx_q->tx_resume left set otherwise?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223170835.89622-1-wens%40kernel.org

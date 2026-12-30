Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626742;
	b=LWM8DDMTu1W60dYR1mOSQQ9u/tknE9TLxBSaQKgkUZ99bsWd6qJc5LWWwB1q+pemUPs+
	 v66dZ3bJe44i4i58M8tL6MZ4yyUs2b5Ryh+7y9HmL4XVgqjSSjoEQyXKLD6r8GevIjsxt
	 akHvGFvIZgFL198enJJvm6DeuEzJkm3Dwxl+U9bz26LsEBnE3TKAD8zl8iEv1YZg3qYIH
	 dPnh2+l/o98PHZQ7q4Xu46zII3Uxw5+Dmy3qi7TfgaDmhRVlMQSzDOvqwob2wOiGPFyBb
	 76siiUexViXP1PiMv2iEoXRl7Du7G4vjIxyzXAeaZcNDZEikMvVbVq6mII8U2tsZWQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XewK4EYPpQQgarlpIqdt/aGLs8oxsuWoGP7+582lQg8=;
	b=hcNTJKeJ5v8k8Td+M+Su1VyUAoGh+5pD6KWp4SzXHiUtGP9GjrdsBOIVOAAo11WYBjUj
	 kgAKetwpsJT2a8JanIB/MsxarsWdzBLaIrDUJ6jhQ8UQK+SBxIwg2egT6cfvaMtafDXKa
	 UUk+6RkWDHHbGGKbaazkfMN+uVBzyLn/W3oRoxo3LdniyO/vwOhtTQreaHbDjW0yi52KG
	 yi+YehMI2/FnWoK7VLpAo+HaVCw1aZzaGayXNox1+L/KTENzwxV5xSm2F/x2OVFZ9/6ht
	 W+Kk3QSOUH8py75OA28gN3A864w/4DlLPoG78IPjnfVS7QRlSo99ipFEw33/QXMHHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex3V22J9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D437606A31F;
	Wed, 30 Dec 2026 10:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex3V22J9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922B31F000DA;
	Wed, 30 Dec 2026 10:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626741;
	bh=XewK4EYPpQQgarlpIqdt/aGLs8oxsuWoGP7+582lQg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ex3V22J9sqT9QiVXtaZ+3a1drKxH1zXucO9pYRju4XZByaKGGDCF7UALTImt9Su7n
	 7KC8sFTqt0jj1L1/5WCoJcFUQ7CBX4W9kBm0VzpMX0PRMd1WC96XIZ0fyVF8CgnDoI
	 1VKmSrOkCJOhcXEuYtUu8EhK7pl0intTxE5ZXX3BOvKaBkMWVjPHEfDY0jqyPmHAlT
	 2PF6tm9YdxqC8bdtPRinYy1uy7uzwbyMhL/IW2BHwN3jmlH6UsYtfWEV3lFWRKGD0j
	 Oc3UYz4I62wZCFpnYFL8j5zrRQkEG0p5G0x4vepREfOt+aVAAIyTNAqndEZ4x1ZBdB
	 XGy24XhNXBXSA==
Message-ID: <sashiko-outbox-292697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Conley Lee" <conleylee@foxmail.com>
Cc: linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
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
Date: Wed, 30 Dec 2026 10:32:21 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] net: sun4i-emac: DMA enabled in sun4i-a10 without callback sync
  or safe remove
- [High] net: sun4i-emac: emac_stop() and emac_suspend() do not stop
  in-flight DMA
- [High] net: sun4i-emac: emac_open() and emac_resume() do not reset DMA
  and FIFO state
- [High] net: sun4i-emac: UAF releasing DMA channels before
  unregister_netdev()
- [High] net: sun4i-emac: unlocked RX DMA callback races and wedges RX
  IRQ
- [Medium] net: sun4i-emac: unused variable db in emac_resume() breaks
  Werror builds
- [Medium] net: sun4i-emac: IS_ERR() used instead of PTR_ERR() and
  EPROBE_DEFER dropped
- [Medium] net: sun4i-emac: IRQ and DMA termination ordering race in
  emac_timeout()
- [Medium] net: sun4i-emac: DMA enable bits left set after
  emac_timeout() DMA termination
- [Medium] net: sun4i-emac: unaligned skb->data passed to 32-bit TX DDMA
- [Medium] net: sun4i-emac: unaligned RX DMA address and length enabled
  by sun4i-a10.dtsi
- [Medium] net: sun4i-emac: leak of db->tx_chan on emac_probe() error
  unwind
- [Medium] net: sun4i-emac: leak of in-flight DMA reqs and skbs on
  terminate
- [Medium] net: sun4i-emac: unsynchronized DMA terminate race in
  emac_timeout()
- [Medium] net: sun4i-emac: OOB DMA map past skb->end in
  emac_dma_outblk_32bit()
- [Medium] net: sun4i-emac: unratelimited TX DMA error logs under
  irqsave lock
- [Medium] net: sun4i-emac: unconditional TX DMA regresses small-packet
  latency and PPS
- [Low] net: sun4i-emac: unused emac_dma_req fields and wrong DMA dir
  log
- [Low] net: sun4i-emac: emac_init_device() holds IRQ-off lock across
  400us udelay
- [Low] net: sun4i-emac: DMA buffers mapped with db->dev instead of DMA
  controller dev
--

commit 4b26718b2f38d945ccefcc5dc330dc1c0f7c807f
Author: Conley Lee <conleylee@foxmail.com>

net: sun4i-emac: add TX DMA support

This commit adds TX DMA support to the Allwinner sun4i EMAC driver and
enables the dedicated RX and TX DMA channels in the sun4i-a10 device
tree.  It also refactors DMA request submission and adds DMA termination
during watchdog timeout recovery.

Link: https://lore.kernel.org/linux-sunxi/tencent_E4BA4D6105A46CCC1E8AEF480=
57EA5FE5B08@qq.com/

> diff --git a/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi b/arch/arm/boot/d=
ts/allwinner/sun4i-a10.dtsi
> index cabf619c2e217..1d49249137528 100644
> --- a/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun4i-a10.dtsi
> @@ -314,6 +314,9 @@ emac: ethernet@1c0b000 {
>  			reg =3D <0x01c0b000 0x1000>;
>  			interrupts =3D <55>;
>  			clocks =3D <&ccu CLK_AHB_EMAC>;
> +			dmas =3D <&dma SUN4I_DMA_DEDICATED 7>,
> +			       <&dma SUN4I_DMA_DEDICATED 6>;
> +			dma-names =3D "rx", "tx";
>  			allwinner,sram =3D <&emac_sram 1>;
>  			pinctrl-names =3D "default";
>  			pinctrl-0 =3D <&emac_pins>;

[Severity: High]
Is sun4i-emac ready to enable RX and TX DMA by default on all sun4i-a10
boards?

Until now no mainline Allwinner DTS wired dmas to sun4i-a10-emac, so both
DMA paths were inactive.  Enabling them exposes missing callback
synchronization in sun4i-dma (which does not implement device_synchronize
or kill the virt-dma tasklet on channel release), unsafe channel release
before unregister_netdev() in emac_remove(), leaked requests on
dmaengine_terminate_all(), and an unlocked RX DMA completion callback
that can permanently mask RX interrupts.

> diff --git a/drivers/net/ethernet/allwinner/sun4i-emac.c b/drivers/net/et=
hernet/allwinner/sun4i-emac.c
> index 09b2abdfc9e84..6935a257f383f 100644
> --- a/drivers/net/ethernet/allwinner/sun4i-emac.c
> +++ b/drivers/net/ethernet/allwinner/sun4i-emac.c

[ ... ]

> @@ -88,15 +89,20 @@ struct emac_board_info {
> =20
>  	phy_interface_t		phy_interface;
>  	struct dma_chan	*rx_chan;
> +	struct dma_chan	*tx_chan;
>  	phys_addr_t emac_rx_fifo;
> +	phys_addr_t emac_tx_fifo;
>  };
> =20
>  struct emac_dma_req {
>  	struct emac_board_info *db;
> -	struct dma_async_tx_descriptor *desc;
> +	struct dma_chan *chan;
>  	struct sk_buff *skb;
> -	dma_addr_t rxbuf;
> +	void *buf;
> +	dma_addr_t mapped_buf;
>  	int count;
> +	enum dma_data_direction dir;
> +	int channel;
>  };

[Severity: Low]
Are req->chan and req->buf needed in struct emac_dma_req?  Both fields
are written in emac_alloc_dma_req() on every DMA transfer but never read.

Also, the else branch in emac_dma_submit_request() logs DMA_FROM_DEVICE
and DMA_TO_DEVICE instead of the dma_transfer_direction constants
DMA_DEV_TO_MEM and DMA_MEM_TO_DEV.  Finally, despite the commit message,
emac_dma_submit_request() unmaps with the local data_dir on error and
emac_dma_rx_done_callback() still hardcodes DMA_FROM_DEVICE instead of
using req->dir.

[ ... ]

> @@ -249,20 +258,17 @@ static void emac_dma_done_callback(void *arg)
>  	int rxlen =3D req->count;
>  	u32 reg_val;
> =20
> -	dma_unmap_single(db->dev, req->rxbuf, rxlen, DMA_FROM_DEVICE);
> +	dma_unmap_single(db->dev, req->mapped_buf, rxlen, DMA_FROM_DEVICE);
> =20
>  	skb->protocol =3D eth_type_trans(skb, dev);
>  	netif_rx(skb);
>  	dev->stats.rx_bytes +=3D rxlen;
> -	/* Pass to upper layer */
>  	dev->stats.rx_packets++;
> =20
> -	/* re enable cpu receive */
>  	reg_val =3D readl(db->membase + EMAC_RX_CTL_REG);
>  	reg_val &=3D ~EMAC_RX_CTL_DMA_EN;
>  	writel(reg_val, db->membase + EMAC_RX_CTL_REG);
> =20
> -	/* re enable interrupt */
>  	reg_val =3D readl(db->membase + EMAC_INT_CTL_REG);
>  	reg_val |=3D EMAC_INT_CTL_RX_EN;
>  	writel(reg_val, db->membase + EMAC_INT_CTL_REG);
> @@ -271,59 +277,139 @@ static void emac_dma_done_callback(void *arg)
>  	emac_free_dma_req(req);
>  }

[Severity: High]
Can emac_dma_rx_done_callback() wedge RX interrupts when another packet
is already pending in the RX FIFO?

Now that sun4i-a10.dtsi enables RX DMA, this callback runs in softirq
context with hard IRQs enabled and without db->lock, and it writes
EMAC_INT_CTL_RX_EN before setting db->emacrx_completed_flag =3D 1:

emac_dma_rx_done_callback()
  writel(reg_val | EMAC_INT_CTL_RX_EN, EMAC_INT_CTL_REG)
  <hardirq>
    emac_interrupt()
      writel(0, EMAC_INT_CTL_REG)
      writel(int_status, EMAC_INT_STA_REG)
      /* emacrx_completed_flag =3D=3D 0: skips emac_rx() */
      writel(TX_EN | TX_ABRT_EN, EMAC_INT_CTL_REG)  <-- RX_EN cleared
  db->emacrx_completed_flag =3D 1                     <-- RX permanently off

The unlocked read-modify-write of EMAC_INT_CTL_REG can also race with
emac_interrupt() and wipe out TX interrupt enables, and the unlocked
read-modify-write of EMAC_RX_CTL_REG races with emac_set_rx_mode().
Setting db->emacrx_completed_flag =3D 1 before re-enabling
EMAC_INT_CTL_RX_EN under spin_lock_irqsave(&db->lock, flags) would avoid
these races.

> +static void emac_dma_tx_done_callback(void *arg)
> +{
> +	struct emac_dma_req *req =3D arg;
> +	struct emac_board_info *db =3D req->db;
> +	struct sk_buff *skb =3D req->skb;
> +	unsigned long flags;
> +	u32 reg_val;
> +
> +	spin_lock_irqsave(&db->lock, flags);
> +	emac_transfer_to_phy(db, req->channel);
> +
> +	reg_val =3D readl(db->membase + EMAC_TX_MODE_REG);
> +	writel(reg_val & ~EMAC_TX_MODE_DMA_EN, db->membase + EMAC_TX_MODE_REG);
> +	spin_unlock_irqrestore(&db->lock, flags);
> +
> +	dma_unmap_single(db->dev, req->mapped_buf, req->count, req->dir);
> +	dev_dbg(db->dev, "emac xmit with dma done: channel =3D %d, len =3D %d\n=
",
> +		req->channel, req->count);
> +	emac_free_dma_req(req);
> +	dev_consume_skb_any(skb);
> +
> +	spin_lock_irqsave(&db->lock, flags);
> +	db->emactx_completed_flag =3D 1;
> +	emac_maybe_wake_tx(db);
> +	spin_unlock_irqrestore(&db->lock, flags);
> +}

[Severity: High]
What stops an in-flight TX or RX DMA callback from running after
emac_stop() or emac_suspend() shuts down the hardware?

Neither emac_stop() nor emac_suspend() terminates or synchronizes
db->tx_chan or db->rx_chan.  When an interface is brought down or
suspended under traffic, emac_dma_tx_done_callback() can write to
EMAC_TX_CTL0/1_REG and EMAC_TX_MODE_REG on shut-down hardware and call
netif_wake_queue() via emac_maybe_wake_tx(), while
emac_dma_rx_done_callback() can re-enable EMAC_INT_CTL_RX_EN after
free_irq() and pass an skb to netif_rx() on a stopped device.

[ ... ]

> +	mapped_buf =3D dma_map_single(db->dev, buf, count, data_dir);

[Severity: Low]
Should dma_map_single() and dma_unmap_single() use
dmaengine_get_dma_device(chan) instead of db->dev?  Slave DMA clients are
expected to map and unmap buffers with the DMA controller device rather
than the peripheral device so the controller's DMA configuration applies.

[ ... ]

>  	desc->callback_param =3D req;
> -	desc->callback =3D emac_dma_done_callback;
> +	desc->callback =3D callback;

[Severity: Medium]
Does terminating DMA in emac_timeout() or emac_remove() leak the
in-flight emac_dma_req, its skb, and its DMA mapping?

Because req is only referenced from desc->callback_param and
sun4i_dma_terminate_all() frees aborted descriptors via
vchan_dma_desc_free_list() without invoking desc->callback, the driver
has no way to unmap the buffer or free req and skb when a transfer is
cancelled.

[ ... ]

> +static int emac_dma_inblk_32bit(struct emac_board_info *db, struct sk_bu=
ff *skb,
> +				void *rdptr, int count)
> +{
> +	return emac_dma_submit_request(db, skb, rdptr, count, DMA_DEV_TO_MEM,
> +				       -1);
> +}

[Severity: Medium]
Can RX DMA handle the 2-byte-aligned rdptr and unaligned rxlen passed by
emac_rx()?

emac_configure_dma_channel() configures 4-byte bus widths and sun4i-dma
declares copy_align =3D 2 (4-byte alignment), yet emac_rx() always shifts
rdptr by 2 bytes with skb_reserve(skb, 2) and passes raw rxlen (1518
bytes for a standard full-size Ethernet frame) directly to
emac_dma_inblk_32bit().  With sun4i-a10.dtsi now enabling RX DMA, this
risks corrupted RX frames or undrained trailing FIFO bytes that break the
next packet's header check.

> +static int emac_dma_outblk_32bit(struct emac_board_info *db,
> +				 struct sk_buff *skb, int channel)
> +{
> +	return emac_dma_submit_request(db, skb, skb->data, ALIGN(skb->len, 4),
> +				       DMA_MEM_TO_DEV, channel);
> +}

[Severity: Medium]
Is skb->data guaranteed to be 4-byte aligned for 32-bit TX DDMA?

Standard Ethernet TX skbs routinely place skb->data at 2 mod 4, while
sun4i-dma advertises copy_align =3D 2 and writes the source address
directly to SUN4I_DDMA_SRC_ADDR_REG without bounce buffering.  Falling
back to PIO when skb->data is not 4-byte aligned would avoid frame
corruption or transmitting 2 bytes of headroom if DDMA ignores the low
address bits.

[Severity: Medium]
Can ALIGN(skb->len, 4) map past skb->end into struct skb_shared_info?

When skb->data is 2 mod 4 and skb_tailroom(skb) is 0, ALIGN(skb->len, 4)
extends 2 bytes past skb->end directly into live skb_shared_info
metadata.  Ensuring linear tailroom and zero-padding with
skb_padto(skb, ALIGN(skb->len, 4)) before dma_map_single() would keep the
mapping within the packet buffer.

[ ... ]

> @@ -493,9 +579,9 @@ static void emac_init_device(struct net_device *dev)
> =20
>  	spin_lock_irqsave(&db->lock, flags);
> =20
> +	emac_reset(db);
>  	emac_update_speed(dev);
>  	emac_update_duplex(dev);
> -

[Severity: Low]
Does moving emac_reset(db) inside emac_init_device() hold db->lock with
local interrupts disabled across two udelay(200) calls?  That adds a
400 us hardirq-off latency spike on single-core A10 systems during open,
resume, and timeout recovery.

[ ... ]

> @@ -518,18 +604,32 @@ static void emac_timeout(struct net_device *dev, un=
signed int txqueue)
>  	if (netif_msg_timer(db))
>  		dev_err(db->dev, "tx time out.\n");
> =20
> -	/* Save previous register address */
> -	spin_lock_irqsave(&db->lock, flags);
> +	if (db->tx_chan)
> +		dmaengine_terminate_all(db->tx_chan);
> +
> +	if (db->rx_chan)
> +		dmaengine_terminate_all(db->rx_chan);
> =20
>  	netif_stop_queue(dev);
> -	emac_reset(db);
>  	emac_init_device(dev);
> +
> +	spin_lock_irqsave(&db->lock, flags);
> +	db->emacrx_completed_flag =3D 1;
> +	db->emactx_completed_flag =3D 1;
> +	db->tx_fifo_stat =3D 0;
> +	spin_unlock_irqrestore(&db->lock, flags);
> +
>  	/* We can accept TX packets again */
>  	netif_trans_update(dev);
>  	netif_wake_queue(dev);
> +}

[Severity: Medium]
Can an RX interrupt or TX submission race with the unlocked recovery
sequence in emac_timeout()?

Because dmaengine_terminate_all() runs before netif_stop_queue() and
before interrupts are disabled, a concurrent TX or RX IRQ can submit a
new DMA transfer right after termination.  Then emac_init_device()
re-enables EMAC interrupts and drops db->lock before emac_timeout()
resets emacrx_completed_flag:

emac_timeout()
  emac_init_device()
    writel(... | EMAC_INT_CTL_RX_EN, EMAC_INT_CTL_REG)
    spin_unlock_irqrestore(&db->lock, flags)
  <hardirq>
    emac_interrupt()
      /* stale emacrx_completed_flag =3D=3D 0 from aborted RX DMA */
      writel(TX_EN | TX_ABRT_EN, EMAC_INT_CTL_REG)  <-- RX_EN cleared
  db->emacrx_completed_flag =3D 1                     <-- RX permanently off

If emacrx_completed_flag was 1 instead, emac_interrupt() can start a new
RX DMA whose flag is then clobbered back to 1, allowing concurrent
emac_rx() re-entry.

[Severity: Medium]
Are EMAC_TX_MODE_DMA_EN and EMAC_RX_CTL_DMA_EN left set after
emac_timeout() aborts an in-flight DMA transfer?

Cancelling an active transfer prevents the DMA completion callback from
clearing those bits, and emac_init_device() only calls emac_reset()
(which toggles EMAC_CTL_REG).  Leaving them set leaves the TX state
machine unstable and breaks subsequent CPU PIO RX reads in emac_rx().

[Severity: Medium]
Can an already-running DMA completion tasklet outlive
dmaengine_terminate_all() in emac_timeout() and corrupt the post-reset
TX state on SMP systems such as A20?

sun4i-dma does not implement device_synchronize, and once
vchan_complete() splices vc->desc_completed to its local list,
sun4i_dma_terminate_all() cannot cancel or wait for it:

CPU0                              CPU1
emac_timeout()
  dmaengine_terminate_all(...)
  emac_init_device(dev)
  db->emactx_completed_flag =3D 1
  netif_wake_queue(dev)
emac_start_xmit()
  /* starts new TX DMA */
                                  vchan_complete()
                                    emac_dma_tx_done_callback(old_req)
                                      clear EMAC_TX_MODE_DMA_EN  <-- mid-DMA
                                      db->emactx_completed_flag =3D 1
                                      netif_wake_queue(dev)      <-- 2nd TX

Deferring timeout reset to a workqueue with proper DMA synchronization
(or gating callbacks with a generation counter checked under db->lock)
would prevent stale callbacks from interfering with new transfers.

[ ... ]

> +	if (db->tx_chan) {
> +		reg_val =3D readl(db->membase + EMAC_TX_MODE_REG);
> +		writel(reg_val | EMAC_TX_MODE_DMA_EN,
> +		       db->membase + EMAC_TX_MODE_REG);
> +		ret =3D emac_dma_outblk_32bit(db, skb, channel);
> +		if (ret) {
> +			netdev_err(dev, "TX DMA submit failed (%d), fallback to PIO\n",
> +				   ret);
> +			goto pio_fallback;
> +		}
> +		/* Stop the queue until the DMA callback frees this request. */
> +		netif_stop_queue(dev);
> +		dev_dbg(db->dev, "xmit with dma: channel =3D %lu, len =3D %d\n",
> +			channel, len);
> +		goto dma_done;
> +	}

[Severity: Medium]
Does routing every TX packet through DMA regardless of size regress
small-packet latency and PPS on sun4i-a10?

Unlike RX DMA (which is gated on rxlen >=3D dev->mtu), every TX frame now
pays for a cache clean, three dynamic allocations, an unconditional
netif_stop_queue() even when the second FIFO slot is free, a full
78-vchan scan in sun4i_dma_interrupt(), deferred emac_transfer_to_phy()
in a tasklet, and two spin_lock_irqsave(&db->lock) acquisitions in
emac_dma_tx_done_callback().

[Severity: Medium]
Can TX DMA submission failures flood the kernel log while holding
db->lock with interrupts disabled?

Both emac_dma_submit_request() and this netdev_err() log without
ratelimiting inside spin_lock_irqsave(&db->lock, flags).  Because PIO
fallback keeps accepting packets at line rate, repeated failures under
memory pressure can stall IRQs on slow serial consoles; using
dev_err_ratelimited() / netdev_err_ratelimited() would avoid that.

[ ... ]

> @@ -833,7 +935,6 @@ static int emac_open(struct net_device *dev)
>  		return -EAGAIN;
> =20
>  	/* Initialize EMAC board */
> -	emac_reset(db);
>  	emac_init_device(dev);

[Severity: High]
Can reopening or resuming the interface after stopping or suspending
under traffic leave TX wedged and RX masked?

emac_open(), emac_resume(), and emac_init_device() never reset
db->emactx_completed_flag, db->emacrx_completed_flag, db->tx_fifo_stat,
or the EMAC DMA enable bits.  If a prior stop or suspend left
emactx_completed_flag =3D=3D 0 or tx_fifo_stat =3D=3D 3, emac_start_xmit()
immediately stops the queue and returns NETDEV_TX_BUSY until timeout,
while a stale emacrx_completed_flag =3D=3D 0 causes emac_interrupt() to
permanently clear EMAC_INT_CTL_RX_EN.

[ ... ]

> +	*chan =3D dma_request_chan(dev, name);
> +	ret =3D IS_ERR(*chan);
> +	if (ret) {
> +		dev_err(dev, "request dma channel %s failed, ret =3D %d.\n", name,
> +			ret);
> +		*chan =3D NULL;
> +		return ret;
> +	}

[ ... ]

> +	emac_configure_dma_channel(dev, "rx", db->emac_rx_fifo, &db->rx_chan);
> +	emac_configure_dma_channel(dev, "tx", db->emac_tx_fifo, &db->tx_chan);
>  }

[Severity: Medium]
Should ret be PTR_ERR(*chan) rather than IS_ERR(*chan), and should
emac_configure_dma() propagate -EPROBE_DEFER to emac_probe()?

IS_ERR(*chan) evaluates to 1, so emac_configure_dma_channel() logs a
bogus "ret =3D 1" and returns positive 1.  Because emac_configure_dma() now
returns void and discards the result, probing sun4i-emac before sun4i-dma
silently disables both RX and TX DMA for the entire boot instead of
deferring probe.

[ ... ]

> @@ -999,8 +1115,7 @@ static int emac_probe(struct platform_device *pdev)
>  		goto out_iounmap;
>  	}
> =20
> -	if (emac_configure_dma(db))
> -		netdev_info(ndev, "configure dma failed. disable dma.\n");
> +	emac_configure_dma(db);

[Severity: Medium]
Does emac_probe() leak db->tx_chan on error unwind?

The out_dispose_mapping label only releases db->rx_chan and never calls
dma_release_channel(db->tx_chan), so a later probe failure or
-EPROBE_DEFER leaves the TX DMA channel permanently claimed.

[ ... ]

> @@ -1091,6 +1207,11 @@ static void emac_remove(struct platform_device *pd=
ev)
>  		dma_release_channel(db->rx_chan);
>  	}
> =20
> +	if (db->tx_chan) {
> +		dmaengine_terminate_all(db->tx_chan);
> +		dma_release_channel(db->tx_chan);
> +	}
> +
>  	unregister_netdev(ndev);

[Severity: High]
Can releasing db->rx_chan and db->tx_chan before unregister_netdev()
cause a use-after-free during device unbind or module removal?

Until unregister_netdev() stops the interface, concurrent
emac_start_xmit() and emac_rx() still see non-NULL db->tx_chan and
db->rx_chan and can submit transfers on already-released channels.  In
addition, sun4i-dma does not implement device_synchronize and
vchan_free_chan_resources() does not kill vc->task, so an in-flight
completion tasklet can run after iounmap() and free_netdev():

CPU0                              CPU1
emac_remove()
  dma_release_channel(tx_chan)
                                  emac_start_xmit()
                                    emac_dma_outblk_32bit() <-- UAF chan
  unregister_netdev(ndev)
  iounmap(db->membase)
  free_netdev(ndev)
                                  vchan_complete()
                                    emac_dma_tx_done_callback() <-- UAF db

unregister_netdev() should run before terminating and releasing DMA
channels, and completion tasklets need to be synchronized before
unmapping MMIO and freeing ndev.

> @@ -1118,7 +1239,6 @@ static int emac_resume(struct platform_device *dev)
>  	struct net_device *ndev =3D platform_get_drvdata(dev);
>  	struct emac_board_info *db =3D netdev_priv(ndev);
> =20
> -	emac_reset(db);
>  	emac_init_device(ndev);
>  	netif_device_attach(ndev);

[Severity: Medium]
Does removing emac_reset(db) leave db unused in emac_resume()?  That
triggers a -Wunused-variable warning and fails CONFIG_WERROR builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_32965FD37C8=
12A1B82C7C4BB70816129C706@qq.com?part=3D1

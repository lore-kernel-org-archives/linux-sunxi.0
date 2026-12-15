Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353085;
	b=Yan7vfBndICiI3slihQ0Y49gMzTmXkPxTRHW/9Y/M0p6InQTC1OUO7/JI2775VU9szaG
	 2s77zcQdePvJk/VOmvuM14MIPApmZQCtaNZI8X+WF7n0FE6d8TA2mvWwfdhGiSqH/vABo
	 RwReMntD84YD55BWb/rIR8ul/gg+Ya/p74J850JGh6rq3FYWPR59q1I+p+wGICA8Ik09A
	 iAweTccDJqYcc3Fz9XofH/l/mdwDrkSIUXen/wmR7gRRhVSszv8q0aZj+dJ79Q2L64I/D
	 v/Xi85gnzfPNJDw5h+H+j8U2oRFw9EBQiF4vCuzWWhqpzeToDK8/XJgF2OV/sOseR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353085;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=bc3Tr5fKHQOzqsUXA7GZettaK+8r3Jdt6WJ+WyjQw24=;
	b=1Ukv1Fx1v2B80fYCjLY67HLCK+1BgkqVoDElJkrxqVPIqBq1jyPJ1BriZIYORpJC48BR
	 neRhBuacujlcaDBv6vywEgxogU0HmUG0RoDBvrS5PmO72G4qU22nYBnqDfpFafZHhiax6
	 /aOqs3So7tkZbH9pAQ2W/4zLJN2EffN8W2Qm0rHvvKmzNm4ow3eLgyGtbsN5yC+q8cH9g
	 6KmZ5e53Hozt1Xsg+XZ8u95w6ZSnzipbWzQFsbChbCJrKbsVm0QDtZIvf/HpCc+D2SkGH
	 kRIM1UuCsbU3uSa54iqvTLTPG8QX7V8q5bCIDnp167AF75A5ktvs4UsjZ0lnY/MFdUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ocZELH+7;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B9A606A31D
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ocZELH+7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6A1671A1ABE;
	Tue, 15 Dec 2026 16:44:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3B31D60080;
	Tue, 15 Dec 2026 16:44:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59553103C1D38;
	Tue, 15 Dec 2026 17:44:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797353082; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bc3Tr5fKHQOzqsUXA7GZettaK+8r3Jdt6WJ+WyjQw24=;
	b=ocZELH+7Q4EaOJd4rWu0lbI7UlH7OfDM4SNUu2OJO1u/Yy2Kb1lQ4DUmMxVtiUGUB0g0tR
	iGkPAsOLNbjLkqXfWJetqWPTrim2suzvf1xoZqWRPosyFpAyH9poajTUW+wPKJSnZuht0q
	dCGYOfWuLywjDRjm4tJly796rmtBbTrupEm0ppP2k6oU2sGCchy05pog1h2f4wI/atae7G
	10WXcO5oItVaD7qWnvEVuQEC3pSWsf3ZOhId5s463wlwTWkMoE4hgs4bi7cFPKsCa7/yKw
	rMIALnJX+Zkzr/jervi9LH5Vr/2+6SE9nj609sSEQEYXSBtsD0bNcJmeDrp4GA==
Message-ID: <961d8b63-2a32-4805-a1c4-d0514c8bc904@bootlin.com>
Date: Tue, 15 Dec 2026 17:44:32 +0100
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
Subject: Re: [PATCH net-next v3 1/3] net: stmmac: implement
 ndo_set_rx_mode_async callback
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <20261215-stmmac-rxc-clock-fix-p0-v3-1-1abd8c0394ad@oss.qualcomm.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-1-1abd8c0394ad@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 11:46, Lorenzo Bianconi wrote:
> The DesignWare MAC requires the receive clock to be running when the MAC
> address and multicast hash filter registers are written. When EEE LPI is
> active the PHY may stop RXC, and a filter update issued while RXC is
> stopped can be lost, leaving the hardware filter out of sync with the
> software address lists. Commit c171e679ee66 ("net: stmmac: Disable EEE RX
> clock stop when VLAN is enabled") keeps RXC running only when VLAN
> features are enabled, so on other configurations the PHY may still stop
> RXC while the filter is being programmed.
> 
> ndo_set_rx_mode() is called in atomic context under netif_addr_lock_bh(),
> while phylink_rx_clk_stop_block() requires RTNL and may sleep (MDIO
> access), so the RXC clock-stop cannot be blocked around those register
> writes.
> 
> Switch the driver to ndo_set_rx_mode_async(), which runs in process
> context under RTNL. The callback blocks PHY RXC clock-stop while it
> programs the filter. The async callback runs without netif_addr_lock
> held, so pass the unicast/multicast snapshots supplied by the core
> through the mac set_filter op instead of walking the live dev->uc/dev->mc
> lists. This addresses the FIXME in stmmac_set_rx_mode(), which this patch
> removes.
> 
> Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> callers; it now takes netif_addr_lock_bh() while programming the filter
> and blocks RXC clock-stop around it too. Callers must hold RTNL.
> 
> The async callback runs from the unfreezable netdev work under RTNL and
> does not take priv->lock, so it could otherwise run concurrently with
> stmmac_suspend() and access the MAC and the MDIO bus after the hardware
> has been torn down. Take RTNL in stmmac_suspend() before priv->lock and
> hold it across the teardown and phylink_suspend(), matching the lock
> order in stmmac_resume(). A pending rx-mode update then sees the detached
> device and is skipped, and resume reprograms the filter.
> 
> The ethtool -t MAC filter selftests change the address lists while
> holding RTNL, so with this change the deferred rx-mode update cannot run
> before their loopback checks. This is addressed in the next patch.
> 
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++++----
>  .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++++----
>  .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++++----
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++++----
>  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 40 +++++++++++++---------
>  7 files changed, 68 insertions(+), 47 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index fdd0f53b4123..e1cd070914f0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -725,13 +725,16 @@ static int sun8i_dwmac_rx_ipc_enable(struct mac_device_info *hw)
>  }
>  
>  static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
> -				   struct net_device *dev)
> +				   struct net_device *dev,
> +				   struct netdev_hw_addr_list *uc,
> +				   struct netdev_hw_addr_list *mc)
>  {
>  	void __iomem *ioaddr = hw->pcsr;
>  	u32 v;
>  	int i = 1;
>  	struct netdev_hw_addr *ha;
> -	int macaddrs = netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
> +	int macaddrs = netdev_hw_addr_list_count(uc) +
> +		       netdev_hw_addr_list_count(mc) + 1;
>  
>  	v = 0;
>  
> @@ -740,14 +743,14 @@ static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
>  	} else if (dev->flags & IFF_ALLMULTI) {
>  		v |= EMAC_FRM_FLT_MULTICAST;
>  	} else if (macaddrs <= hw->unicast_filter_entries) {
> -		if (!netdev_mc_empty(dev)) {
> -			netdev_for_each_mc_addr(ha, dev) {
> +		if (!netdev_hw_addr_list_empty(mc)) {
> +			netdev_hw_addr_list_for_each(ha, mc) {
>  				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
>  				i++;
>  			}
>  		}
> -		if (!netdev_uc_empty(dev)) {
> -			netdev_for_each_uc_addr(ha, dev) {
> +		if (!netdev_hw_addr_list_empty(uc)) {
> +			netdev_hw_addr_list_for_each(ha, uc) {
>  				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
>  				i++;
>  			}
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> index 66337cfd9824..1630f1072e55 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> @@ -147,7 +147,9 @@ static void dwmac1000_set_mchash(void __iomem *ioaddr, u32 *mcfilterbits,
>  }
>  
>  static void dwmac1000_set_filter(struct mac_device_info *hw,
> -				 struct net_device *dev)
> +				 struct net_device *dev,
> +				 struct netdev_hw_addr_list *uc,
> +				 struct netdev_hw_addr_list *mc)
>  {
>  	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
>  	unsigned int value = 0;
> @@ -156,7 +158,7 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
>  	int mcbitslog2 = hw->mcast_bits_log2;
>  
>  	pr_debug("%s: # mcasts %d, # unicast %d\n", __func__,
> -		 netdev_mc_count(dev), netdev_uc_count(dev));
> +		 netdev_hw_addr_list_count(mc), netdev_hw_addr_list_count(uc));
>  
>  	memset(mc_filter, 0, sizeof(mc_filter));
>  
> @@ -164,16 +166,16 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
>  		value = GMAC_FRAME_FILTER_PR | GMAC_FRAME_FILTER_PCF;
>  	} else if (dev->flags & IFF_ALLMULTI) {
>  		value = GMAC_FRAME_FILTER_PM;	/* pass all multi */
> -	} else if (!netdev_mc_empty(dev) && (mcbitslog2 == 0)) {
> +	} else if (!netdev_hw_addr_list_empty(mc) && (mcbitslog2 == 0)) {
>  		/* Fall back to all multicast if we've no filter */
>  		value = GMAC_FRAME_FILTER_PM;
> -	} else if (!netdev_mc_empty(dev)) {
> +	} else if (!netdev_hw_addr_list_empty(mc)) {
>  		struct netdev_hw_addr *ha;
>  
>  		/* Hash filter for multicast */
>  		value = GMAC_FRAME_FILTER_HMC;
>  
> -		netdev_for_each_mc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, mc) {
>  			/* The upper n bits of the calculated CRC are used to
>  			 * index the contents of the hash table. The number of
>  			 * bits used depends on the hardware configuration
> @@ -194,7 +196,7 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
>  	dwmac1000_set_mchash(ioaddr, mc_filter, mcbitslog2);
>  
>  	/* Handle multiple unicast addresses (perfect filtering) */
> -	if (netdev_uc_count(dev) + 1 > perfect_addr_number)
> +	if (netdev_hw_addr_list_count(uc) + 1 > perfect_addr_number)
>  		/* Switch to promiscuous mode if more than unicast
>  		 * addresses are requested than supported by hardware.
>  		 */
> @@ -203,7 +205,7 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
>  		int reg = 1;
>  		struct netdev_hw_addr *ha;
>  
> -		netdev_for_each_uc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, uc) {
>  			stmmac_set_mac_addr(ioaddr, ha->addr,
>  					    GMAC_ADDR_HIGH(reg),
>  					    GMAC_ADDR_LOW(reg));
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> index 94d24d355d95..450f83083796 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> @@ -76,7 +76,9 @@ static void dwmac100_get_umac_addr(struct mac_device_info *hw,
>  }
>  
>  static void dwmac100_set_filter(struct mac_device_info *hw,
> -				struct net_device *dev)
> +				struct net_device *dev,
> +				struct netdev_hw_addr_list *uc,
> +				struct netdev_hw_addr_list *mc)
>  {
>  	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
>  	u32 value = readl(ioaddr + MAC_CONTROL);
> @@ -85,13 +87,13 @@ static void dwmac100_set_filter(struct mac_device_info *hw,
>  		value |= MAC_CONTROL_PR;
>  		value &= ~(MAC_CONTROL_PM | MAC_CONTROL_IF | MAC_CONTROL_HO |
>  			   MAC_CONTROL_HP);
> -	} else if ((netdev_mc_count(dev) > HASH_TABLE_SIZE)
> +	} else if ((netdev_hw_addr_list_count(mc) > HASH_TABLE_SIZE)
>  		   || (dev->flags & IFF_ALLMULTI)) {
>  		value |= MAC_CONTROL_PM;
>  		value &= ~(MAC_CONTROL_PR | MAC_CONTROL_IF | MAC_CONTROL_HO);
>  		writel(0xffffffff, ioaddr + MAC_HASH_HIGH);
>  		writel(0xffffffff, ioaddr + MAC_HASH_LOW);
> -	} else if (netdev_mc_empty(dev)) {	/* no multicast */
> +	} else if (netdev_hw_addr_list_empty(mc)) {	/* no multicast */
>  		value &= ~(MAC_CONTROL_PM | MAC_CONTROL_PR | MAC_CONTROL_IF |
>  			   MAC_CONTROL_HO | MAC_CONTROL_HP);
>  	} else {
> @@ -106,7 +108,7 @@ static void dwmac100_set_filter(struct mac_device_info *hw,
>  			   MAC_CONTROL_IF | MAC_CONTROL_HO);
>  
>  		memset(mc_filter, 0, sizeof(mc_filter));
> -		netdev_for_each_mc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, mc) {
>  			/* The upper 6 bits of the calculated CRC are used to
>  			 * index the contents of the hash table
>  			 */
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> index efbe2ec4c213..263d6da15c00 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> @@ -504,7 +504,9 @@ static void dwmac4_set_eee_timer(struct mac_device_info *hw, int ls, int tw)
>  }
>  
>  static void dwmac4_set_filter(struct mac_device_info *hw,
> -			      struct net_device *dev)
> +			      struct net_device *dev,
> +			      struct netdev_hw_addr_list *uc,
> +			      struct netdev_hw_addr_list *mc)
>  {
>  	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
>  	int numhashregs = (hw->multicast_filter_bins >> 5);
> @@ -536,18 +538,19 @@ static void dwmac4_set_filter(struct mac_device_info *hw,
>  		}
>  
>  	} else if ((dev->flags & IFF_ALLMULTI) ||
> -		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
> +		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
>  		/* Pass all multi */
>  		value |= GMAC_PACKET_FILTER_PM;
>  		/* Set all the bits of the HASH tab */
>  		memset(mc_filter, 0xff, sizeof(mc_filter));
> -	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
> +	} else if (!netdev_hw_addr_list_empty(mc) &&
> +		   (dev->flags & IFF_MULTICAST)) {
>  		struct netdev_hw_addr *ha;
>  
>  		/* Hash filter for multicast */
>  		value |= GMAC_PACKET_FILTER_HMC;
>  
> -		netdev_for_each_mc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, mc) {
>  			/* The upper n bits of the calculated CRC are used to
>  			 * index the contents of the hash table. The number of
>  			 * bits used depends on the hardware configuration
> @@ -569,13 +572,13 @@ static void dwmac4_set_filter(struct mac_device_info *hw,
>  	value |= GMAC_PACKET_FILTER_HPF;
>  
>  	/* Handle multiple unicast addresses */
> -	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
> +	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
>  		value |= GMAC_PACKET_FILTER_PR;
>  	} else {
>  		struct netdev_hw_addr *ha;
>  		int reg = 1;
>  
> -		netdev_for_each_uc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, uc) {
>  			dwmac4_set_umac_addr(hw, ha->addr, reg);
>  			reg++;
>  		}
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d458bb177bba..43d9df4fcf78 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -498,7 +498,9 @@ static void dwxgmac2_set_mchash(void __iomem *ioaddr, u32 *mcfilterbits,
>  }
>  
>  static void dwxgmac2_set_filter(struct mac_device_info *hw,
> -				struct net_device *dev)
> +				struct net_device *dev,
> +				struct netdev_hw_addr_list *uc,
> +				struct netdev_hw_addr_list *mc)
>  {
>  	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
>  	u32 value = readl(ioaddr + XGMAC_PACKET_FILTER);
> @@ -515,17 +517,18 @@ static void dwxgmac2_set_filter(struct mac_device_info *hw,
>  		value |= XGMAC_FILTER_PR;
>  		value |= XGMAC_FILTER_PCF;
>  	} else if ((dev->flags & IFF_ALLMULTI) ||
> -		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
> +		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
>  		value |= XGMAC_FILTER_PM;
>  
>  		for (i = 0; i < XGMAC_MAX_HASH_TABLE; i++)
>  			writel(~0x0, ioaddr + XGMAC_HASH_TABLE(i));
> -	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
> +	} else if (!netdev_hw_addr_list_empty(mc) &&
> +		   (dev->flags & IFF_MULTICAST)) {
>  		struct netdev_hw_addr *ha;
>  
>  		value |= XGMAC_FILTER_HMC;
>  
> -		netdev_for_each_mc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, mc) {
>  			u32 nr = (bitrev32(~crc32_le(~0, ha->addr, 6)) >>
>  					(32 - mcbitslog2));
>  			mc_filter[nr >> 5] |= (1 << (nr & 0x1F));
> @@ -535,13 +538,13 @@ static void dwxgmac2_set_filter(struct mac_device_info *hw,
>  	dwxgmac2_set_mchash(ioaddr, mc_filter, mcbitslog2);
>  
>  	/* Handle multiple unicast addresses */
> -	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
> +	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
>  		value |= XGMAC_FILTER_PR;
>  	} else {
>  		struct netdev_hw_addr *ha;
>  		int reg = 1;
>  
> -		netdev_for_each_uc_addr(ha, dev) {
> +		netdev_hw_addr_list_for_each(ha, uc) {
>  			dwxgmac2_set_umac_addr(hw, ha->addr, reg);
>  			reg++;
>  		}
> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> index 6895ae21f918..ee139725dac2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> @@ -355,7 +355,9 @@ struct stmmac_ops {
>  	int (*host_mtl_irq_status)(struct stmmac_priv *priv,
>  				   struct mac_device_info *hw, u32 chan);
>  	/* Multicast filter setting */
> -	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
> +	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
> +			   struct netdev_hw_addr_list *uc,
> +			   struct netdev_hw_addr_list *mc);
>  	/* Flow control setting */
>  	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
>  			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c..10ad63211c1e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -6328,23 +6328,30 @@ static void stmmac_tx_timeout(struct net_device *dev, unsigned int txqueue)
>  	stmmac_global_err(priv);
>  }
>  
> -/**
> - *  stmmac_set_rx_mode - entry point for multicast addressing
> - *  @dev : pointer to the device structure
> - *  Description:
> - *  This function is a driver entry point which gets called by the kernel
> - *  whenever multicast addresses must be enabled/disabled.
> - *  Return value:
> - *  void.
> - *
> - *  FIXME: This may need RXC to be running, but it may be called with BH
> - *  disabled, which means we can't call phylink_rx_clk_stop*().
> - */
> +static int stmmac_set_rx_mode_async(struct net_device *dev,
> +				    struct netdev_hw_addr_list *uc,
> +				    struct netdev_hw_addr_list *mc)
> +{
> +	struct stmmac_priv *priv = netdev_priv(dev);
> +
> +	phylink_rx_clk_stop_block(priv->phylink);
> +	stmmac_set_filter(priv, priv->hw, dev, uc, mc);
> +	phylink_rx_clk_stop_unblock(priv->phylink);
> +
> +	return 0;
> +}
> +
>  static void stmmac_set_rx_mode(struct net_device *dev)
>  {
>  	struct stmmac_priv *priv = netdev_priv(dev);
>  
> -	stmmac_set_filter(priv, priv->hw, dev);
> +	phylink_rx_clk_stop_block(priv->phylink);
> +
> +	netif_addr_lock_bh(dev);
> +	stmmac_set_filter(priv, priv->hw, dev, &dev->uc, &dev->mc);
> +	netif_addr_unlock_bh(dev);
> +
> +	phylink_rx_clk_stop_unblock(priv->phylink);
>  }
>  
>  /**
> @@ -7573,7 +7580,7 @@ static const struct net_device_ops stmmac_netdev_ops = {
>  	.ndo_change_mtu = stmmac_change_mtu,
>  	.ndo_fix_features = stmmac_fix_features,
>  	.ndo_set_features = stmmac_set_features,
> -	.ndo_set_rx_mode = stmmac_set_rx_mode,
> +	.ndo_set_rx_mode_async = stmmac_set_rx_mode_async,
>  	.ndo_tx_timeout = stmmac_tx_timeout,
>  	.ndo_eth_ioctl = stmmac_ioctl,
>  	.ndo_get_stats64 = stmmac_get_stats64,
> @@ -8497,6 +8504,8 @@ int stmmac_suspend(struct device *dev)
>  	if (!ndev || !netif_running(ndev))
>  		goto suspend_bsp;
>  
> +	rtnl_lock();
> +
>  	mutex_lock(&priv->lock);
>  
>  	netif_device_detach(ndev);
> @@ -8527,7 +8536,6 @@ int stmmac_suspend(struct device *dev)
>  
>  	mutex_unlock(&priv->lock);
>  
> -	rtnl_lock();
>  	phylink_suspend(priv->phylink, !!priv->wolopts);
>  	rtnl_unlock();
>  
> @@ -8661,9 +8669,7 @@ int stmmac_resume(struct device *dev)
>  
>  init_coalesce:
>  	stmmac_init_coalesce(priv);
> -	phylink_rx_clk_stop_block(priv->phylink);
>  	stmmac_set_rx_mode(ndev);
> -	phylink_rx_clk_stop_unblock(priv->phylink);
>  
>  	stmmac_vlan_restore(priv);
>  
> 


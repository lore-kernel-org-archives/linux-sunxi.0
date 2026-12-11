Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999008;
	b=pgviZFlBWhN5iS6Z6+pqf07tai2GBLm4VW6eUrFvwhqkjsHliMhKY74MlRlxkLLkG9aS
	 +q4/TvYJZg5eIdby4IMDmsQrnmCcfu1oFTPdHlbb7J/D6Ak/pBmn/91HF0bS4CEG2F6At
	 49m477YQGS8vopaiuEJTvVJezKZOUJd0co8u2CoBxdC98PTi7pDN1aYPGQOygXddjBcrz
	 fCvo/rQ90NLFmmtDUnbEqF6+IUT+7C7oRG6klXO+kxfw3G70JQ/tjzbp+/81173cVorME
	 ExOedEexKm1cwadrfhb6lAIRc2usf265JCdLSd5xkSkCpzw1fw96bxsDN+QOj/cHnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999008;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=EbGWYqR/0xWn2XXk7z8L1B6lOPXemSUrl7SKhJKwkR8=;
	b=ZfiGkl/aUhu0qWXV973bqSDdaSk6XXKO35N9jig4jRg5ZcpMxRRgReJPc0alwE0CXcvR
	 ie3Cjc8r+nWJKmmJbBc74pq+ddjwyccS+fnt3aUdZc0UM5R00CsROtC256vNv5N/bqDHS
	 56cLw/OP2BGBrT3Nbaaw+T55wL050cFNM8QRWJ2oFHsckVbgxrm8Y8+RI09M8ESvk8dfo
	 NGlCKf2nz7nw9o6v+jSLDHMiE00I4AjwsDPJfhKqVwCHeeAgntgn0oAYffF0V5ukh2/DQ
	 bhs/fQJz3v8mXodB/v45TCE8WAhiIYZyVIbgiXsgfI16Uq3qYZ2YzDaTjq8ijPyAgWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=008bPFRS;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C653606A325
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C653606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=008bPFRS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6BE4B4E4196D;
	Fri, 11 Dec 2026 14:23:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E07B60223;
	Fri, 11 Dec 2026 14:23:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E8B4611ED0552;
	Fri, 11 Dec 2026 15:23:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999002; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=EbGWYqR/0xWn2XXk7z8L1B6lOPXemSUrl7SKhJKwkR8=;
	b=008bPFRSV8XlP3QX64sxY3GmswAs7lE/FlFPcimtthYYD+ycKzV+QoLFor0JK6jGtiuB7B
	mbxNXugbf99DV6pMwGEauGeqgbFns30zSEEZeCfNRZIjrmwAfEfx12PD0TnThxEPKHSiNc
	qS2Gcpb5Zo1Ip2lIf2e/0trogi6tlwrOaLGhXCoPA2DQU8Zrmjk+ORa2377RChvC7OGyF3
	WVyaFXM2Y4bB8Fpd+duVBe1PepK6w7qLbTbHSUeeo8GxNkAI7MINJMcwgyBMmt0O6E3dYs
	5vhPWUqs7iiSR/DwdA93DB6uwqE8pBTz2JaZnZscbsGFAdptlUwITsEYX5geyQ==
Message-ID: <96f786da-2ee2-4058-b401-c6620990eef8@bootlin.com>
Date: Fri, 11 Dec 2026 15:23:13 +0100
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
Subject: Re: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Lorenzo,

On 12/10/26 12:10, Lorenzo Bianconi wrote:
> The DesignWare MAC requires the receive clock to be running when the MAC
> address and multicast hash filter registers are written. When EEE LPI is
> active the PHY may stop RXC, and a filter update issued while RXC is
> stopped can be lost, leaving the hardware filter out of sync with the
> software address lists.
> 
> ndo_set_rx_mode() is called in atomic context under netif_addr_lock_bh(),
> while phylink_rx_clk_stop_block() requires RTNL and may sleep (MDIO
> access), so the RXC clock-stop cannot be blocked around those register
> writes. This also addresses the FIXME in stmmac_set_rx_mode(), which this
> patch removes.
> 
> Switch the driver to ndo_set_rx_mode_async(), which runs in process
> context under RTNL. The callback blocks PHY RXC clock-stop while it
> programs the filter. The async callback runs without netif_addr_lock
> held, so pass the unicast/multicast snapshots supplied by the core
> through the mac set_filter op instead of walking the live dev->uc/dev->mc
> lists.
> 
> Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> callers; it now takes netif_addr_lock_bh() while programming the filter
> and blocks RXC clock-stop around it too.
> 
> The selftests change the MAC filter lists while holding RTNL (ethtool -t),
> so the deferred rx-mode work cannot run before the loopback check and the
> filter tests time out. Flush the pending update with netif_rx_mode_sync()
> after each address list or promiscuity change, so the hardware filter is
> up to date before the loopback checks and before the next test runs.
> Export netif_rx_mode_sync() so the stmmac module can call it.
> 
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

For clarity, can you split this down further ? The uc/mc parameters now
being parameters to a bunch of helpers can be split into a dedicated
patch.

Looking at the end result, we have a sync and an async version of the
set_rx_mode stmmac helper.

So, we could use the sync version in the selftest, and avoid exporting
the netif_rx_mode_sync() helper, am I correct ? Sorry I didn't spot that
when I made the comment on the previous patch.

Also, I'd put the selftest fix in a dedicated patch, I'm OK with
the ethtool -t selftest not bisecting cleanly.

Thanks for that work anyway, nice to see that FIXME go away :)

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 +++++----
>  .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 ++++++----
>  .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 +++++----
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 +++++----
>  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 37 ++++++++++++----------
>  .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++++++
>  include/linux/netdevice.h                          |  1 +
>  net/core/dev.h                                     |  1 -
>  net/core/dev_addr_lists.c                          |  1 +
>  11 files changed, 79 insertions(+), 47 deletions(-)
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
> index d5bcbd6dfadf..5527d825a299 100644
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
> index 15a3fa41879c..e9eda9235b24 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -6329,23 +6329,30 @@ static void stmmac_tx_timeout(struct net_device *dev, unsigned int txqueue)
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
> @@ -7585,7 +7592,7 @@ static const struct net_device_ops stmmac_netdev_ops = {
>  	.ndo_change_mtu = stmmac_change_mtu,
>  	.ndo_fix_features = stmmac_fix_features,
>  	.ndo_set_features = stmmac_set_features,
> -	.ndo_set_rx_mode = stmmac_set_rx_mode,
> +	.ndo_set_rx_mode_async = stmmac_set_rx_mode_async,
>  	.ndo_tx_timeout = stmmac_tx_timeout,
>  	.ndo_eth_ioctl = stmmac_ioctl,
>  	.ndo_get_stats64 = stmmac_get_stats64,
> @@ -8678,9 +8685,7 @@ int stmmac_resume(struct device *dev)
>  
>  init_coalesce:
>  	stmmac_init_coalesce(priv);
> -	phylink_rx_clk_stop_block(priv->phylink);
>  	stmmac_set_rx_mode(ndev);
> -	phylink_rx_clk_stop_unblock(priv->phylink);
>  
>  	stmmac_vlan_restore(priv);
>  
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> index df696e2c1528..975dd90746c3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> @@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	netif_rx_mode_sync(priv->dev);
>  	attr.dst = gd_addr;
>  
>  	/* Shall receive packet */
> @@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_mc_del(priv->dev, gd_addr);
> +	netif_rx_mode_sync(priv->dev);
>  	return ret;
>  }
>  
> @@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	netif_rx_mode_sync(priv->dev);
>  	attr.dst = gd_addr;
>  
>  	/* Shall receive packet */
> @@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_uc_del(priv->dev, gd_addr);
> +	netif_rx_mode_sync(priv->dev);
>  	return ret;
>  }
>  
> @@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	netif_rx_mode_sync(priv->dev);
>  	attr.dst = uc_addr;
>  
>  	/* Shall receive packet */
> @@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_uc_del(priv->dev, uc_addr);
> +	netif_rx_mode_sync(priv->dev);
>  	return ret;
>  }
>  
> @@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
>  	if (ret)
>  		return ret;
>  
> +	netif_rx_mode_sync(priv->dev);
>  	attr.dst = mc_addr;
>  
>  	/* Shall receive packet */
> @@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
>  
>  cleanup:
>  	dev_mc_del(priv->dev, mc_addr);
> +	netif_rx_mode_sync(priv->dev);
>  	return ret;
>  }
>  
> @@ -848,6 +856,8 @@ static int stmmac_test_flowctrl(struct stmmac_priv *priv)
>  	if (ret)
>  		goto cleanup;
>  
> +	netif_rx_mode_sync(priv->dev);
> +
>  	for (i = 0; i < pkt_count; i++) {
>  		struct stmmac_packet_attrs attr = { };
>  
> @@ -886,6 +896,7 @@ static int stmmac_test_flowctrl(struct stmmac_priv *priv)
>  cleanup:
>  	dev_mc_del(priv->dev, paddr);
>  	dev_set_promiscuity(priv->dev, -1);
> +	netif_rx_mode_sync(priv->dev);
>  	stmmac_sft_remove_pack(&tpriv->pt);
>  	kfree(tpriv);
>  	return ret;
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 694b6d29f680..506a048931a9 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5233,6 +5233,7 @@ static inline void __dev_mc_unsync(struct net_device *dev,
>  
>  /* Functions used for secondary unicast and multicast support */
>  void dev_set_rx_mode(struct net_device *dev);
> +void netif_rx_mode_sync(struct net_device *dev);
>  void netif_rx_mode_schedule_retry(struct net_device *dev);
>  int netif_set_promiscuity(struct net_device *dev, int inc);
>  int dev_set_promiscuity(struct net_device *dev, int inc);
> diff --git a/net/core/dev.h b/net/core/dev.h
> index 4e9e8cd15697..eda16e148396 100644
> --- a/net/core/dev.h
> +++ b/net/core/dev.h
> @@ -177,7 +177,6 @@ void __dev_set_rx_mode(struct net_device *dev);
>  int __dev_set_promiscuity(struct net_device *dev, int inc, bool notify);
>  void netif_rx_mode_init(struct net_device *dev);
>  void netif_rx_mode_run(struct net_device *dev);
> -void netif_rx_mode_sync(struct net_device *dev);
>  void netif_rx_mode_cancel_retry(struct net_device *dev);
>  
>  /* Events for the async netdev work, tracked in netdev->work_core_pending. */
> diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
> index 1a8e47244223..e8fe494b830e 100644
> --- a/net/core/dev_addr_lists.c
> +++ b/net/core/dev_addr_lists.c
> @@ -1642,3 +1642,4 @@ void netif_rx_mode_sync(struct net_device *dev)
>  	if (__netdev_work_core_cancel(dev, NETDEV_WORK_RX_MODE))
>  		netif_rx_mode_run(dev);
>  }
> +EXPORT_SYMBOL_GPL(netif_rx_mode_sync);
> 


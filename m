Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901025;
	b=IL7AjyWZxCU+04I8vIfu5vLUT9D6MNEZ1zUX4CsFcq2flQw3HzoDE8GSy/li5tQFAoYk
	 5xmpuCKItrh03Ev4zjGNV9IAisVObx4VIMq6uH67NsArhdJmZqKbzote/f0AJFZQnn4NW
	 gjNn/gBil5TbeMm1ipkz7JYjjYfEJ7gim28d4gg0/LNjtFAcvvvcaL6UWmccmaY0VPyru
	 xvSmPNOrBAC6V0wMGhltjCSq5xzE4Z2HnCFbLmy2NccpgIJOkaBnixWbXVukK8V5N+IsF
	 Yxm3XLHvkvQB7LMWqoIiiXw3etEIZfWQsWl/55qctUaoZm2QPLIYsKNaieq+QdEbEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9mnoI5M3LTPAfvccRikG2Ki2UG+5dfojDXBan35jn0M=;
	b=hDiKESkVPcXywoxeZKAx0LXwQCHdhP4a/WCINJTAjInlru9gbj7Sv4WX0TNhoi24fjjL
	 JONTboaJzZNnw+aK6M2/Qw/w8MVBz6Nr2lj4prxQmlorhqKZRdkSD9VDGKdrlxhQKJJ1x
	 iYIrUWO/hjx7Qksxcigo+QLEcn4xgAYouZNiOd+uMFoDQsudm9QwbGvV/LRm9zj4PfN4J
	 UH1E0SWkrMRnmc0uUHHGUrMC6ufwOeEC7Cjko1Pnt8rYfQ2QQJSXPk2jcwPvnaXs214zB
	 wNfXBjsB7FYF+xyLfxG3ieUhaV2+tUq3KeacEyy+DUv3MU2egapRLKC2T4mAP0JBPWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BabX7J0h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V8X58RGg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C41606A330
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C41606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BabX7J0h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V8X58RGg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7wdKY513334
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9mnoI5M3LTPAfvccRikG2Ki2UG+5dfojDXBan35jn0M=; b=BabX7J0hq3vh3wxi
	aO8pJ2Hb1xZdd6yD6AoojqZtntgEMHqP4Hu0a2lKDj3Gm81wJ30A9rXoGCBbpKeu
	fUr8SI9VrKElvpATgwGsT2b6hX8T0O+JzVTiz4iU+niMCwUraldfO3W0OfQqPuPH
	wWfcMCOiDVCJ4BGK/sMFI0sGAGPxXt2CquCgEJ0Kc/BjxMZyNdmsuJdbDsYjyGjv
	rplkMFP/rM4L580dAtNWmgVIBDnmRNjFMCzhEp+7e+wSpi06WIkyR39STPORO0MX
	sfmCD9T1II24sbpidzwOEJ7/iVVUje9gJ+/Axd875Ub/lDFnj4au0qAlps/mDASv
	qH8CRw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3f52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:22 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so254822241.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901022; x=1797505822; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mnoI5M3LTPAfvccRikG2Ki2UG+5dfojDXBan35jn0M=;
        b=V8X58RGgLthJNCaQQUwTpWUv2PfKGvgomxtyc6m7GJ1eSSy+G0oyvXPjhj0jWlMWlB
         loNwSEYtc+R3d8/woF5paR53m4+CQB652xfPcB7/GtpG1fq/NhGhSRf0KIA+sAwMTfOi
         USwr7q0o/5Rom043fLjZbxZvAtw8XBI7VFOPJSKPcEnstZxUjNSQ1NQeYn2vywSynJKA
         VvTPlf1a61uhZaUx27nWubQRXGq3v/7Lzgd8O+5rzv7ep6Nj1dscYgKZqQEHQSipYK8r
         PBAKOAX0Qe8DRNmG7I6vUsvl4qBYjtr0XNQaJBFwxtn6N7dcVLvHhDodO8Q3F5NeojWM
         eGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901022; x=1797505822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mnoI5M3LTPAfvccRikG2Ki2UG+5dfojDXBan35jn0M=;
        b=jN3H26IJfZ31im5rmMuCrWnyKmwSW15kPHzsD7AGprAmAkLHvxnme/BJINIyQFa+EU
         OqtxpcFdrgQrC4tSHNytq4/1uSZwgq4uTwoiHFFwBkZGWNMiQGUlkPPJ4uPbgE70SHQx
         7Nhv798/CwgWEA5na0zph64wXCHnrfm2OtuG/p2LktBGL57UsEewf7lMhkVVGLmrq6pU
         j7YCeWKFypP3NzgRxfSK2NiKQDHJo/kql8yiqFIQLGyOiX+q88pNdebgPPpatOyp+0dN
         bW7zwrsR/AXyWQ7nOw4j5YtAX3f7SY3nZrkEGFQA08jKrgKB2KFDOyS5u5OIHz+nhhaZ
         zJpg==
X-Forwarded-Encrypted: i=1; AL+hErELP/DN23Iw4GVAZ2EKaqSb/jibqeNg3HinSFEuJl2KL0O4qDPg1QP3CnzgKA/rv+oBAuv5CB+abtE2fw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCF5CTUInv2g+2YmxIMLhXz9NEicRNMkCoFag6YHVEjxVcL/De
	YpayPh3SQd0DMb2vZdvMxy5s9BOp4mFSBvMOGXlyjFldgyWn0NLoQ7o1QjPyFJvRUIIswhzEs/G
	4C01U1ZHm8sqrc2gxIeu4bB9H0h7Lj7DLuzHMhAoF4jLUP+b+oRXwtQu78/MdAE4I+Q==
X-Gm-Gg: AZFdTZcJubpyvVrtOCU3Zbrn7lK8id6waIx9XwVx+s7gaQi3WU/4Su2IUan42ZLrpOI
	MlVF1Yn8PdNHbuuGVN3ekEPKqxPujlYqarm3CBIpLK61HyiGY/fQvDJ+/yNefmQDnrztYhuJgIx
	xy61RzFO8rnnC5bqklQoy/S+/K21aVHnl8+dC0+dmDok1C0BfR2mVq30zWE2SIWA5NLwPKDcZ3o
	t6JAie7AC7Aq/28yQVJAOPpg1EwzPD4wcefsJ7v0PiSOcZCLsoiz8L6fONAuBf5jDgDBS0LMouv
	Q1RpuYlM8IAd94AwLlLQMMC/3PmPoZ4vSfoC0BFBxdead4lrQbFJKC2LFSnmvFfoBjeUN8nto2Z
	MEL8R2UJPUB8WiCjKUF5WRAsRqUu0tpib4zAagNVBzDPQy4Wiz/I2r6EnrEldOr8=
X-Received: by 2002:a05:6102:e08:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7db48e6a231mr3264446137.12.1796901021816;
        Thu, 10 Dec 2026 03:10:21 -0800 (PST)
X-Received: by 2002:a05:6102:e08:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7db48e6a231mr3264420137.12.1796901021152;
        Thu, 10 Dec 2026 03:10:21 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19cd08d38sm5638235f8f.51.2026.12.10.03.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:20 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:10:02 +0100
Subject: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
In-Reply-To: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: dR9-shyKaIOG0iWKUFmZsd8s8ZR-wO0D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX0+sd7pXQK6EV
 gOd47T4jHnwTer7ZNqHhNzs9J1bAZEVNkGUiJAiaKJryd9xIZWwCBno7ddrUDXwKsEQcGeS4yrp
 xoP4VHpjsEm1U9hNlHwxManKGh1q5cE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXxEWeCpZIgl7G
 GDktpvzHJ9lkgQfjsyyA/EbQ6uwZOYjrWfLYBvWTXYO130oLKGMNCYjLuMnrM4DB8CByevdP9WA
 IZ5pnVOGio6MSpXFcAiPC5QTbk0IbAzBwOId2XkLng1AfPps7K79h8aMhlTX8Lp+4x3eAHtgdFe
 tnsZaIVNqrOsFb6u/pIYkmmDq/AR+R9It7BHIhSx4h/pcQIpNixhPtY0OEh4jQJWu/iVU162yrw
 A+4k9ZKzJG7POatMUGncv6axyF+HSI/f60tIG6hkcu4fNtwLVLroDyGdbZ7kVwSmbzo4MSDPFm1
 K9roGyI/t5mnyeOiWK7TALCgU7TIM6azvADLBLhFo6eJVVg7yw03YK87BSgN8AYdK+Vm2L2wWPr
 8uksoPRapBQOXzI4D5OnhwsPNxysfcx30bDGJn73f72pv9yLXNvHqMfKu4Bv49oogLZ7H0tm7ml
 Gamt2eKzYyj3kbTixUQ==
X-Proofpoint-ORIG-GUID: dR9-shyKaIOG0iWKUFmZsd8s8ZR-wO0D
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a889e cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fL76LdA0acUbUrz1VLcA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

The DesignWare MAC requires the receive clock to be running when the MAC
address and multicast hash filter registers are written. When EEE LPI is
active the PHY may stop RXC, and a filter update issued while RXC is
stopped can be lost, leaving the hardware filter out of sync with the
software address lists.

ndo_set_rx_mode() is called in atomic context under netif_addr_lock_bh(),
while phylink_rx_clk_stop_block() requires RTNL and may sleep (MDIO
access), so the RXC clock-stop cannot be blocked around those register
writes. This also addresses the FIXME in stmmac_set_rx_mode(), which this
patch removes.

Switch the driver to ndo_set_rx_mode_async(), which runs in process
context under RTNL. The callback blocks PHY RXC clock-stop while it
programs the filter. The async callback runs without netif_addr_lock
held, so pass the unicast/multicast snapshots supplied by the core
through the mac set_filter op instead of walking the live dev->uc/dev->mc
lists.

Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
callers; it now takes netif_addr_lock_bh() while programming the filter
and blocks RXC clock-stop around it too.

The selftests change the MAC filter lists while holding RTNL (ethtool -t),
so the deferred rx-mode work cannot run before the loopback check and the
filter tests time out. Flush the pending update with netif_rx_mode_sync()
after each address list or promiscuity change, so the hardware filter is
up to date before the loopback checks and before the next test runs.
Export netif_rx_mode_sync() so the stmmac module can call it.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 +++++----
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 ++++++----
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 +++++----
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 +++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 37 ++++++++++++----------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++++++
 include/linux/netdevice.h                          |  1 +
 net/core/dev.h                                     |  1 -
 net/core/dev_addr_lists.c                          |  1 +
 11 files changed, 79 insertions(+), 47 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index fdd0f53b4123..e1cd070914f0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -725,13 +725,16 @@ static int sun8i_dwmac_rx_ipc_enable(struct mac_device_info *hw)
 }
 
 static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
-				   struct net_device *dev)
+				   struct net_device *dev,
+				   struct netdev_hw_addr_list *uc,
+				   struct netdev_hw_addr_list *mc)
 {
 	void __iomem *ioaddr = hw->pcsr;
 	u32 v;
 	int i = 1;
 	struct netdev_hw_addr *ha;
-	int macaddrs = netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
+	int macaddrs = netdev_hw_addr_list_count(uc) +
+		       netdev_hw_addr_list_count(mc) + 1;
 
 	v = 0;
 
@@ -740,14 +743,14 @@ static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
 	} else if (dev->flags & IFF_ALLMULTI) {
 		v |= EMAC_FRM_FLT_MULTICAST;
 	} else if (macaddrs <= hw->unicast_filter_entries) {
-		if (!netdev_mc_empty(dev)) {
-			netdev_for_each_mc_addr(ha, dev) {
+		if (!netdev_hw_addr_list_empty(mc)) {
+			netdev_hw_addr_list_for_each(ha, mc) {
 				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
 				i++;
 			}
 		}
-		if (!netdev_uc_empty(dev)) {
-			netdev_for_each_uc_addr(ha, dev) {
+		if (!netdev_hw_addr_list_empty(uc)) {
+			netdev_hw_addr_list_for_each(ha, uc) {
 				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
 				i++;
 			}
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
index 66337cfd9824..1630f1072e55 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
@@ -147,7 +147,9 @@ static void dwmac1000_set_mchash(void __iomem *ioaddr, u32 *mcfilterbits,
 }
 
 static void dwmac1000_set_filter(struct mac_device_info *hw,
-				 struct net_device *dev)
+				 struct net_device *dev,
+				 struct netdev_hw_addr_list *uc,
+				 struct netdev_hw_addr_list *mc)
 {
 	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
 	unsigned int value = 0;
@@ -156,7 +158,7 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
 	int mcbitslog2 = hw->mcast_bits_log2;
 
 	pr_debug("%s: # mcasts %d, # unicast %d\n", __func__,
-		 netdev_mc_count(dev), netdev_uc_count(dev));
+		 netdev_hw_addr_list_count(mc), netdev_hw_addr_list_count(uc));
 
 	memset(mc_filter, 0, sizeof(mc_filter));
 
@@ -164,16 +166,16 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
 		value = GMAC_FRAME_FILTER_PR | GMAC_FRAME_FILTER_PCF;
 	} else if (dev->flags & IFF_ALLMULTI) {
 		value = GMAC_FRAME_FILTER_PM;	/* pass all multi */
-	} else if (!netdev_mc_empty(dev) && (mcbitslog2 == 0)) {
+	} else if (!netdev_hw_addr_list_empty(mc) && (mcbitslog2 == 0)) {
 		/* Fall back to all multicast if we've no filter */
 		value = GMAC_FRAME_FILTER_PM;
-	} else if (!netdev_mc_empty(dev)) {
+	} else if (!netdev_hw_addr_list_empty(mc)) {
 		struct netdev_hw_addr *ha;
 
 		/* Hash filter for multicast */
 		value = GMAC_FRAME_FILTER_HMC;
 
-		netdev_for_each_mc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, mc) {
 			/* The upper n bits of the calculated CRC are used to
 			 * index the contents of the hash table. The number of
 			 * bits used depends on the hardware configuration
@@ -194,7 +196,7 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
 	dwmac1000_set_mchash(ioaddr, mc_filter, mcbitslog2);
 
 	/* Handle multiple unicast addresses (perfect filtering) */
-	if (netdev_uc_count(dev) + 1 > perfect_addr_number)
+	if (netdev_hw_addr_list_count(uc) + 1 > perfect_addr_number)
 		/* Switch to promiscuous mode if more than unicast
 		 * addresses are requested than supported by hardware.
 		 */
@@ -203,7 +205,7 @@ static void dwmac1000_set_filter(struct mac_device_info *hw,
 		int reg = 1;
 		struct netdev_hw_addr *ha;
 
-		netdev_for_each_uc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, uc) {
 			stmmac_set_mac_addr(ioaddr, ha->addr,
 					    GMAC_ADDR_HIGH(reg),
 					    GMAC_ADDR_LOW(reg));
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
index 94d24d355d95..450f83083796 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
@@ -76,7 +76,9 @@ static void dwmac100_get_umac_addr(struct mac_device_info *hw,
 }
 
 static void dwmac100_set_filter(struct mac_device_info *hw,
-				struct net_device *dev)
+				struct net_device *dev,
+				struct netdev_hw_addr_list *uc,
+				struct netdev_hw_addr_list *mc)
 {
 	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
 	u32 value = readl(ioaddr + MAC_CONTROL);
@@ -85,13 +87,13 @@ static void dwmac100_set_filter(struct mac_device_info *hw,
 		value |= MAC_CONTROL_PR;
 		value &= ~(MAC_CONTROL_PM | MAC_CONTROL_IF | MAC_CONTROL_HO |
 			   MAC_CONTROL_HP);
-	} else if ((netdev_mc_count(dev) > HASH_TABLE_SIZE)
+	} else if ((netdev_hw_addr_list_count(mc) > HASH_TABLE_SIZE)
 		   || (dev->flags & IFF_ALLMULTI)) {
 		value |= MAC_CONTROL_PM;
 		value &= ~(MAC_CONTROL_PR | MAC_CONTROL_IF | MAC_CONTROL_HO);
 		writel(0xffffffff, ioaddr + MAC_HASH_HIGH);
 		writel(0xffffffff, ioaddr + MAC_HASH_LOW);
-	} else if (netdev_mc_empty(dev)) {	/* no multicast */
+	} else if (netdev_hw_addr_list_empty(mc)) {	/* no multicast */
 		value &= ~(MAC_CONTROL_PM | MAC_CONTROL_PR | MAC_CONTROL_IF |
 			   MAC_CONTROL_HO | MAC_CONTROL_HP);
 	} else {
@@ -106,7 +108,7 @@ static void dwmac100_set_filter(struct mac_device_info *hw,
 			   MAC_CONTROL_IF | MAC_CONTROL_HO);
 
 		memset(mc_filter, 0, sizeof(mc_filter));
-		netdev_for_each_mc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, mc) {
 			/* The upper 6 bits of the calculated CRC are used to
 			 * index the contents of the hash table
 			 */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
index efbe2ec4c213..263d6da15c00 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
@@ -504,7 +504,9 @@ static void dwmac4_set_eee_timer(struct mac_device_info *hw, int ls, int tw)
 }
 
 static void dwmac4_set_filter(struct mac_device_info *hw,
-			      struct net_device *dev)
+			      struct net_device *dev,
+			      struct netdev_hw_addr_list *uc,
+			      struct netdev_hw_addr_list *mc)
 {
 	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
 	int numhashregs = (hw->multicast_filter_bins >> 5);
@@ -536,18 +538,19 @@ static void dwmac4_set_filter(struct mac_device_info *hw,
 		}
 
 	} else if ((dev->flags & IFF_ALLMULTI) ||
-		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
+		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
 		/* Pass all multi */
 		value |= GMAC_PACKET_FILTER_PM;
 		/* Set all the bits of the HASH tab */
 		memset(mc_filter, 0xff, sizeof(mc_filter));
-	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
+	} else if (!netdev_hw_addr_list_empty(mc) &&
+		   (dev->flags & IFF_MULTICAST)) {
 		struct netdev_hw_addr *ha;
 
 		/* Hash filter for multicast */
 		value |= GMAC_PACKET_FILTER_HMC;
 
-		netdev_for_each_mc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, mc) {
 			/* The upper n bits of the calculated CRC are used to
 			 * index the contents of the hash table. The number of
 			 * bits used depends on the hardware configuration
@@ -569,13 +572,13 @@ static void dwmac4_set_filter(struct mac_device_info *hw,
 	value |= GMAC_PACKET_FILTER_HPF;
 
 	/* Handle multiple unicast addresses */
-	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
+	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
 		value |= GMAC_PACKET_FILTER_PR;
 	} else {
 		struct netdev_hw_addr *ha;
 		int reg = 1;
 
-		netdev_for_each_uc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, uc) {
 			dwmac4_set_umac_addr(hw, ha->addr, reg);
 			reg++;
 		}
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..5527d825a299 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -498,7 +498,9 @@ static void dwxgmac2_set_mchash(void __iomem *ioaddr, u32 *mcfilterbits,
 }
 
 static void dwxgmac2_set_filter(struct mac_device_info *hw,
-				struct net_device *dev)
+				struct net_device *dev,
+				struct netdev_hw_addr_list *uc,
+				struct netdev_hw_addr_list *mc)
 {
 	void __iomem *ioaddr = (void __iomem *)dev->base_addr;
 	u32 value = readl(ioaddr + XGMAC_PACKET_FILTER);
@@ -515,17 +517,18 @@ static void dwxgmac2_set_filter(struct mac_device_info *hw,
 		value |= XGMAC_FILTER_PR;
 		value |= XGMAC_FILTER_PCF;
 	} else if ((dev->flags & IFF_ALLMULTI) ||
-		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
+		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
 		value |= XGMAC_FILTER_PM;
 
 		for (i = 0; i < XGMAC_MAX_HASH_TABLE; i++)
 			writel(~0x0, ioaddr + XGMAC_HASH_TABLE(i));
-	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
+	} else if (!netdev_hw_addr_list_empty(mc) &&
+		   (dev->flags & IFF_MULTICAST)) {
 		struct netdev_hw_addr *ha;
 
 		value |= XGMAC_FILTER_HMC;
 
-		netdev_for_each_mc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, mc) {
 			u32 nr = (bitrev32(~crc32_le(~0, ha->addr, 6)) >>
 					(32 - mcbitslog2));
 			mc_filter[nr >> 5] |= (1 << (nr & 0x1F));
@@ -535,13 +538,13 @@ static void dwxgmac2_set_filter(struct mac_device_info *hw,
 	dwxgmac2_set_mchash(ioaddr, mc_filter, mcbitslog2);
 
 	/* Handle multiple unicast addresses */
-	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
+	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
 		value |= XGMAC_FILTER_PR;
 	} else {
 		struct netdev_hw_addr *ha;
 		int reg = 1;
 
-		netdev_for_each_uc_addr(ha, dev) {
+		netdev_hw_addr_list_for_each(ha, uc) {
 			dwxgmac2_set_umac_addr(hw, ha->addr, reg);
 			reg++;
 		}
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f918..ee139725dac2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -355,7 +355,9 @@ struct stmmac_ops {
 	int (*host_mtl_irq_status)(struct stmmac_priv *priv,
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
-	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
+			   struct netdev_hw_addr_list *uc,
+			   struct netdev_hw_addr_list *mc);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c..e9eda9235b24 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6329,23 +6329,30 @@ static void stmmac_tx_timeout(struct net_device *dev, unsigned int txqueue)
 	stmmac_global_err(priv);
 }
 
-/**
- *  stmmac_set_rx_mode - entry point for multicast addressing
- *  @dev : pointer to the device structure
- *  Description:
- *  This function is a driver entry point which gets called by the kernel
- *  whenever multicast addresses must be enabled/disabled.
- *  Return value:
- *  void.
- *
- *  FIXME: This may need RXC to be running, but it may be called with BH
- *  disabled, which means we can't call phylink_rx_clk_stop*().
- */
+static int stmmac_set_rx_mode_async(struct net_device *dev,
+				    struct netdev_hw_addr_list *uc,
+				    struct netdev_hw_addr_list *mc)
+{
+	struct stmmac_priv *priv = netdev_priv(dev);
+
+	phylink_rx_clk_stop_block(priv->phylink);
+	stmmac_set_filter(priv, priv->hw, dev, uc, mc);
+	phylink_rx_clk_stop_unblock(priv->phylink);
+
+	return 0;
+}
+
 static void stmmac_set_rx_mode(struct net_device *dev)
 {
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	stmmac_set_filter(priv, priv->hw, dev);
+	phylink_rx_clk_stop_block(priv->phylink);
+
+	netif_addr_lock_bh(dev);
+	stmmac_set_filter(priv, priv->hw, dev, &dev->uc, &dev->mc);
+	netif_addr_unlock_bh(dev);
+
+	phylink_rx_clk_stop_unblock(priv->phylink);
 }
 
 /**
@@ -7585,7 +7592,7 @@ static const struct net_device_ops stmmac_netdev_ops = {
 	.ndo_change_mtu = stmmac_change_mtu,
 	.ndo_fix_features = stmmac_fix_features,
 	.ndo_set_features = stmmac_set_features,
-	.ndo_set_rx_mode = stmmac_set_rx_mode,
+	.ndo_set_rx_mode_async = stmmac_set_rx_mode_async,
 	.ndo_tx_timeout = stmmac_tx_timeout,
 	.ndo_eth_ioctl = stmmac_ioctl,
 	.ndo_get_stats64 = stmmac_get_stats64,
@@ -8678,9 +8685,7 @@ int stmmac_resume(struct device *dev)
 
 init_coalesce:
 	stmmac_init_coalesce(priv);
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_rx_mode(ndev);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_vlan_restore(priv);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..975dd90746c3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	netif_rx_mode_sync(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, gd_addr);
+	netif_rx_mode_sync(priv->dev);
 	return ret;
 }
 
@@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	netif_rx_mode_sync(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, gd_addr);
+	netif_rx_mode_sync(priv->dev);
 	return ret;
 }
 
@@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	netif_rx_mode_sync(priv->dev);
 	attr.dst = uc_addr;
 
 	/* Shall receive packet */
@@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, uc_addr);
+	netif_rx_mode_sync(priv->dev);
 	return ret;
 }
 
@@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	netif_rx_mode_sync(priv->dev);
 	attr.dst = mc_addr;
 
 	/* Shall receive packet */
@@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, mc_addr);
+	netif_rx_mode_sync(priv->dev);
 	return ret;
 }
 
@@ -848,6 +856,8 @@ static int stmmac_test_flowctrl(struct stmmac_priv *priv)
 	if (ret)
 		goto cleanup;
 
+	netif_rx_mode_sync(priv->dev);
+
 	for (i = 0; i < pkt_count; i++) {
 		struct stmmac_packet_attrs attr = { };
 
@@ -886,6 +896,7 @@ static int stmmac_test_flowctrl(struct stmmac_priv *priv)
 cleanup:
 	dev_mc_del(priv->dev, paddr);
 	dev_set_promiscuity(priv->dev, -1);
+	netif_rx_mode_sync(priv->dev);
 	stmmac_sft_remove_pack(&tpriv->pt);
 	kfree(tpriv);
 	return ret;
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 694b6d29f680..506a048931a9 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5233,6 +5233,7 @@ static inline void __dev_mc_unsync(struct net_device *dev,
 
 /* Functions used for secondary unicast and multicast support */
 void dev_set_rx_mode(struct net_device *dev);
+void netif_rx_mode_sync(struct net_device *dev);
 void netif_rx_mode_schedule_retry(struct net_device *dev);
 int netif_set_promiscuity(struct net_device *dev, int inc);
 int dev_set_promiscuity(struct net_device *dev, int inc);
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..eda16e148396 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -177,7 +177,6 @@ void __dev_set_rx_mode(struct net_device *dev);
 int __dev_set_promiscuity(struct net_device *dev, int inc, bool notify);
 void netif_rx_mode_init(struct net_device *dev);
 void netif_rx_mode_run(struct net_device *dev);
-void netif_rx_mode_sync(struct net_device *dev);
 void netif_rx_mode_cancel_retry(struct net_device *dev);
 
 /* Events for the async netdev work, tracked in netdev->work_core_pending. */
diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 1a8e47244223..e8fe494b830e 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -1642,3 +1642,4 @@ void netif_rx_mode_sync(struct net_device *dev)
 	if (__netdev_work_core_cancel(dev, NETDEV_WORK_RX_MODE))
 		netif_rx_mode_run(dev);
 }
+EXPORT_SYMBOL_GPL(netif_rx_mode_sync);

-- 
2.56.1


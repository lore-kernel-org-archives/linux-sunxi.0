Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901025;
	b=4H3zQ0yPHhJjLnawiRqBz7w3MzPwXnxtYxeoNvPs4ctU3gSZKQI16dJqO16tpKC3nKrs
	 D991SQsUlI/xfy2BrTsxRYZ5GmTXG93CqW/l87ip+L8Mql4BEq1UHSF456QkqJxpR9diq
	 Y/GZSAH1nkP3SzTPkRNmQjP/Lta1n/UTex6jH3l43GYfPDr5I5RCCaloZt99Ewl0hrmg9
	 FAB5vjomGhZee2/mtI4jxGABxcI2QiI0GMw/YOiCyNYQnuCb5iSq2a7hsM3heuH52McC9
	 otaYpk4MczlQ29I/XXd9xXpFOWUYDupo0pMgASHR7mMJ6pYYJ5d3EAo+k8l+BYq+vlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
	b=kwqdSV4UGOs68rFaf06eujCfzpiGnXAvi8kRBR9WycHbzuNWIUrQCvTDeclhUsYKh+Mz
	 jPaYc3HWkx4+sNYpzpMPiDr/PjNIJLgEBCbFIciPrLcnAjaRE/uB97Bd7b3GM4nkQPixn
	 yYPT+YvXR7WNo6aOegCWhB4qKW65ly1LlICS7rLBF9a5rmSp5e3BwsJX+2PwOUJq1ewJ8
	 ViHmcXp4jrHdMks2qkhJrUk2aokkg4j832p4/FjoyvoMFxDYhDp5nOOV7XUO1jTJpRpEA
	 zBiT1iMWGstGzx3jnNNDPLKMDgl1P7oJivlEnAPepWIxZcPbo9y6Luahv/wZbzhT/fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV5ZdBxL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aqk2TLpp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7237A606A33E
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7237A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV5ZdBxL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aqk2TLpp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJINU2667649
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=; b=kV5ZdBxLadCGiHut
	9VRuQmPYslF242x2TFjT1YXNETyUhR2q6gMX+7mNQMtd9qoMAnJ18fj+d9k1j9+K
	kwp0k5SAujjok21gaKK2xl4OH6TLSGgHlqqTyMUrm0udji7vLCYVB4x9uiohHfwL
	JuBeaLSy0ph2AmimRB0SGSgtG7YphBbDZJ2O4/5Mhv906Fb46Dd2kLen0g1/2hNG
	YjBJIt2WhqxtQeUVAilUF3C4SOHab6eb1UZENLVQKIMgr4nOJ1ub3utfAtaFlYlA
	tSzVVq2oScxW/KkY22ZXMbGYbMG+Joty09MqzOEpJUrtBZrcTc4itD/CqaZOQGt2
	mEcVrA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s05f3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:24 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f11506ad1so1222163241.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901023; x=1797505823; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
        b=Aqk2TLppTDElx6xsNQavk7W+e/SzMydr2f6Bab0hq3o2vTmuk4qNCbUKQ6of7hZk8r
         rYjPR59QXjlQAfNSNfuz18JfwYDWGhKna6XM0aCIiQPkHaaNp1w9A5LHtSRDOiMVo+Hs
         Xs2AswdIxyv/EjG85AKrryB+TGToGVBK6+A0+ny98LaqWR+k4904lz8isSRYiKd3+QvV
         7p+rH+f+5noeBQNCV3n3YIdI54YE9GLpZcNBRFpFVbmYo5FdOVQfdnOf0VMcGNsdpn0F
         1p2d7Up/IZRSkJcDI9Yh1quaaR08Ri3LOCP0C/IbwLQuWXQTW+622Ygj210gCAiKjRy0
         D6tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901023; x=1797505823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
        b=ED3JHDso8jNXnNOlfN+j0DqkJbThX6/kAJknxyl8p8s7JrylkNy02Hu9ZFHe/9w8Oj
         X1e7RhU/d+QsnyDArm15UAj+qY6bQ+HNEaRUdEgenjg0tDetmd1347apQ98tQldFWFyh
         rHXZELepXk4/hEB0snZbB0eb9bc6610LTb2XGxOsnH+4tVrEUWUqGHcgVGuVWqbDcIXM
         hwO9GDiOs0cZ2X3Sq1O4Daw7+QuS/Hf3gwwcJncglrBHy7O3Xb3G/9Lgaiyns20UKc/u
         9+Gij2qsFmQZfBm7uoXlH8l101qR5tb6gPOevYmo/iLGAn6r7chRsrFgNxnp1hbgeCW6
         Vrug==
X-Forwarded-Encrypted: i=1; AL+hErGtnkJG3vvO66UrncGzhmtA9nUSh2gcDRL7GlB4eL1M48X8jwHk22b9SrgN8nv+3Hxz23WdV9BjKwXDjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFV2vkhMhyRPSa7HcsqE7Zm4D6g0Wb0FYVFQ2U3TGW6vmZMQYMw
	0PP9gaV/3RJAFaMnS9SIezRYosQvwe6zdGha5ingI2dUL5IwI7ja0ePFb4jXDCmu0KO8GDa7gOw
	Why7GLUe6ndjxey92V6eHRJAMVNM2Ur4evpTG9dQnaH18zpdhmuen4fF8vqwEJny8jw==
X-Gm-Gg: AZFdTZfovcBnmYMaM9oXzTOHOUw+sqG8VtjgGZtEem/vm/P9xoJYgnJy/DtDmjn7ZNs
	GxUAWe6xfZKbTA6Y8xLAkFEWlHtpkEHjFWkPEy0nMG0UlDA8XtwZ+aeBmyncuvL3IH5IiuUwRxM
	03e5WGig8GBKrqLyPWgMZE5yZjXqsJy2grYWyI01pj35ue6TeOtvSkc/l30jOZxqpv8RFsHcTY0
	5uhrtCYMqdQNvTGpAjiO9U1yKSltHTEgg5fu2RZ/9h1RR0eSpvhq/UyRZmIQT29po62sPAK6JN8
	ZDWSeTZ+n0p3s2BhDpB+8+fXTDSFQxiub+uMGewmsqUfm1CPyuyxtDLt8YN5IjUPvqgcds4NSHF
	CqpD5e663IfiCrZAraZWqc4EnmRfoEg3hswGTIzMIceC6icpRI5wkAxm1kIFojkE=
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr3126680137.26.1796901023483;
        Thu, 10 Dec 2026 03:10:23 -0800 (PST)
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr3126654137.26.1796901022918;
        Thu, 10 Dec 2026 03:10:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm12568730f8f.4.2026.12.10.03.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:22 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:10:03 +0100
Subject: [PATCH net-next v2 2/2] net: stmmac: keep RXC running while
 accessing VLAN registers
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
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-2-eded2a70d723@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX+Ft3tnHLrj1y
 CWsLr5p9uHesndtbXfBKSC7jxANfKyXvLxOFuOD2C2pdV/3kSAGZaF4pmUFyZAii08AtxqRztiQ
 5obDfDzC9Z+5yFesLZorQr9Gq4nPi9fc8aReyMpyO8XVHLlM7Ivicwk1SIhgNqdr8H3zZKyoDdX
 0L2uy3TmeiPrNiJHqYsfH5F4IAsUPEdqIgXjNVlJorUglBdA8bp8VzAGgwoKIjaGRYGdr7wkGPo
 lJZsUiD6PEw/pGIALsUxcNjknHoz4thwlerx09noYUV++tNsFwWNj8agg+EKCRWl8gxP96g0Qp6
 6hEiGCtDTcKllqNsSULpAF14CJNS1eDUpEkbpr947GgwslJfVE/L46qQnrLc+Ps3nwZ9gkP3Rpg
 VMFcdui7O3wUuMIZVI3KrCykULWh6xsSCZ0aLS+Vp9mVKSJPiGEEVzMa0Hq+aTbBtl/ZjGzlWA0
 WIvY262m0aljb72uSLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX36IIhR/RQHI7
 MFpjbWpg9oaWQUZ+7HMznkprcOqpTxEMnX0ntmro4/frBLGR9qNxMra7siOuhdNLB5UBsoj1psk
 8eub7givecVWhz88CeXpAotESDU7ahM=
X-Proofpoint-ORIG-GUID: u2xe1AH2LvalYMeLr9KXk3BF3g3N660l
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a88a0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=NC2Npl3w7f36wP3xWMcA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: u2xe1AH2LvalYMeLr9KXk3BF3g3N660l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

The DesignWare MAC needs the receive clock to be running when the VLAN
filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
MAC_VLAN_Tag) are accessed. If the PHY stops RXC during EEE LPI, a VLAN
add or delete issued at that point can time out and leave the hardware
filter out of sync with the software VLAN state.

This is currently worked around by commit c171e679ee66 ("net: stmmac:
Disable EEE RX clock stop when VLAN is enabled"), which disables EEE RX
clock stop whenever VLAN features are present. That keeps the receive
clock running, but it also prevents EEE from saving power on links with
VLAN enabled. We want to remove that workaround and instead keep RXC
running only for the register accesses that need it.

That commit states that VLAN add/delete may be invoked with bottom halves
disabled. On the current tree this is not the case: ndo_vlan_rx_add_vid()
and ndo_vlan_rx_kill_vid() are only reached via vlan_vid_add()/
vlan_vid_del() and the NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO
notifiers, all of which run in process context under RTNL (vlan_vid_add()
and vlan_vid_del() assert it), and the stmmac callbacks already call
pm_runtime_resume_and_get(), which may sleep. The PHY RXC clock-stop can
therefore be blocked there with phylink_rx_clk_stop_block()/unblock().

Block clock-stop around the VLAN hash update, the per-VID filter
programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
from open/resume. Also hold a single block across the whole
stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
covered, instead of the two narrow windows around the DMA reset and the
VLAN mode setup, and route its error paths through a single unblock
label.

This is preparatory: the VLAN workaround in stmmac_phylink_setup() is
still in place, so the new guards have no effect on the PHY yet. It can
be removed once the remaining RXC-sensitive paths (e.g.
stmmac_set_rxfh() and tc_config_knode()) are guarded as well.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 42 ++++++++++-------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index e9eda9235b24..79f9d5f9c567 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3772,15 +3772,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 	/* DMA initialization and SW reset */
 	ret = stmmac_init_dma_engine(priv);
 	if (ret < 0) {
-		phylink_rx_clk_stop_unblock(priv->phylink);
 		netdev_err(priv->dev, "%s: DMA engine initialization failed\n",
 			   __func__);
-		return ret;
+		goto clk_unblock;
 	}
 
 	/* Copy the MAC addr into the HW  */
 	stmmac_set_umac_addr(priv, priv->hw, dev->dev_addr, 0);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	/* Initialize the MAC Core */
 	stmmac_core_init(priv, priv->hw, dev);
@@ -3793,14 +3791,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
 	stmmac_safety_feat_configuration(priv);
 
-	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (!stmmac_rx_ipc(priv, priv->hw)) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;
@@ -3863,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
 	/* Start the ball rolling... */
 	stmmac_start_all_dma(priv);
-
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
+clk_unblock:
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
-	return 0;
+	return ret;
 }
 
 static void stmmac_free_irq(struct net_device *dev,
@@ -7115,9 +7111,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7132,12 +7125,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	set_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans + is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		clear_bit(vid, priv->active_vlans);
-		goto err_pm_put;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7145,21 +7140,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 		if (ret) {
 			clear_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto err_pm_put;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-err_pm_put:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7174,12 +7166,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	clear_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans - is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		set_bit(vid, priv->active_vlans);
-		goto del_vlan_error;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7187,13 +7181,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 		if (ret) {
 			set_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto del_vlan_error;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-del_vlan_error:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
@@ -7204,10 +7198,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
 	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
 		return;
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	if (priv->hw->num_vlan)
 		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
 
 	stmmac_vlan_update(priv, priv->num_svlans);
+	phylink_rx_clk_stop_unblock(priv->phylink);
 }
 
 static int stmmac_bpf(struct net_device *dev, struct netdev_bpf *bpf)

-- 
2.56.1


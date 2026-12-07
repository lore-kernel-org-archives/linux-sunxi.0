Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637736;
	b=zLDavaT4eVNeaWgqsod+D4zSrKPby5W/z1WQh8T9FyjgTR5m0Fc7KQ9hQt2pRX9H/KRQ
	 5dxmPPr0WHqu3neC3b0lOdG5XXncGgp8XBOOzHvaia/1uoDImIpvBaAow3IVNjfIAJPik
	 pL1GSUqm1wuE38c8YWbtOixRtfy9Ezyf6ONmyL/iDm0EIdb0TcWIh2xcC6TqmJKPRbJHz
	 45Zci7NNpdHTh5b7p7bWJWZnxAWIc1NYPN+N0mL1VMDB1zQd2hrWdZn3gWqeYhIErxMNg
	 tWy5LyNHtrzVTBkHs8KW7Odfrv+3yP2GKme31MKabIQy+UQWL9RBGieEcQzn6YaLKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=boA1oL8vyC7LHA5Mfxf8Fhkbr5kKDMNjO3NdrqqD398=;
	b=AB++D2PJuJi15FDrm+D3klVsBPJ7apGEAgfkWnfxr5ouMZqalPzyPSVnekjltdV/oYUg
	 cMEm5Vhp2f1iL7e40LstPifBIlYgmKM+yeJ0xDAkzGk+L96qKS6bx0ElW9ArhcbFNq2gc
	 vPG8TqZzBByU7O3Bkvi2XdWpYbbydP3oiBs3fshEEFNTUHKxRBAUqGDK8xGDM6FX4VokF
	 04D6mPOa+RakN2awBjOStqRDmUIY+NxOmBquqQg4HMVl4ZlawrAAfpaB9lp4FWhO1a6f5
	 r5oyLkzyDrzMvpokCZ35ktR1H80QLpnDtr9St3UG6ytAXEYchVzte099zhZ4YsztPTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p3zATk11;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7oYFqD9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24A1606A330
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 10:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24A1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p3zATk11;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7oYFqD9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0ID904289
	for <linux-sunxi@lists.linux.dev>; Mon, 7 Dec 2026 10:02:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	boA1oL8vyC7LHA5Mfxf8Fhkbr5kKDMNjO3NdrqqD398=; b=p3zATk11rM5yYunJ
	gWUtzBCyOYZ1hxGm+SJvWftLOeYLWef4UXKGMsK3scmbGdMQ9mv2dkEQh6RMKnvl
	aFqvc6QLDFN3IR0Ldr3TDOmVbYVFiJN39lwJ51SymBWc0GK+Yps6WzztWmQvI4W9
	IBqyJNlrExQCKvmFFWaiiWpUoLiUh3SXFNgBA1mrWkHOEM5CdQSDr/RcjDrBSaio
	P1J64En2Co1/j73Apdxf+kA4TOX7Xuzqm3+I/lPA5gDecrZFeVkxnTUztSGFXO7h
	+IfK3Zgv/4bwIjfow+qqY4GtYsKChv6C281LwEkQH707IvXO+Z8QeWfWsRVxrDX+
	HRRQwQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxx5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 10:02:14 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db29d66e9eso13733137.3
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 02:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637734; x=1797242534; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boA1oL8vyC7LHA5Mfxf8Fhkbr5kKDMNjO3NdrqqD398=;
        b=I7oYFqD9D3YiuQC1CFYFCwH8KzVxAMfiP5YEWAmUE5o3hcmlL7XWsCqh+S8of2mvJa
         ym5qIUdVKpCcK5HyVelwPWaKvEMJgbOTff+xR6q9AgcvwmWZV3wSLYiEr2uqWsooykre
         phISJKwOXl7FXLM03lbN2A7rRxLnhqM3J9BT1v8SiG9Az5JLC4jJhuoWm0DzgNnok0yj
         Au8rj1KqrSEQNlcPUNFDtGtWH3+Lt0RWEZlvaZ02helzG9wdMz0ioF1eS/PiQvqKWE6g
         txwKv056ypm4Jd2Z8sFZooTqAEL8jklUzlmpxbOG/IE7PAVDrj9VA8JKw5otjQjmrT10
         g9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637734; x=1797242534;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=boA1oL8vyC7LHA5Mfxf8Fhkbr5kKDMNjO3NdrqqD398=;
        b=XnhHUJMOtFMfcL7L312aq/SDfu+985SimFk3g5HCJI429DbNPOPXh8OeXwylsch/0r
         CZJiXNdxtwIsohQpnhYTORSoI9Kw2Mg0f1MxI+GL7InhRywN1j1qaw/UjcJjc1C/wDME
         Ks5Zb3ZUgOd7woK3p4WOqo8tEq1InLnn0Lhu5wbQgBSZEh30T0Jcoyalb2WegDne76ry
         JLFist424VQMV5P8SunZatOWLjzrhcxZT0BkWlvh82Nfj6XgJEgHfj+fHFVU9SJug6Bu
         QGhC/JB3AR8fNccanFbkJmSZUBzMxnR+amLB8C9k5Bt6om4x2t1JI2h8noOmRFviWUBG
         2PKQ==
X-Forwarded-Encrypted: i=1; AL+hErHkf5jVGiB6zKCEhukyX51jGcgh8xFQ+0VU/1FYcbPcVcuEcgeVdNCvCAnZExwJBQ7Gu2gGtyYTWa8A+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9+wVhNP4UmWMxKiLHdQcEC/MU9/e/IiKW2hnxYumFKD1WM7Xy
	S2FMSDnB8FknoPg2ofmO5Yeti8MH15Wz16S0xgDOkf/7LGMUL7/bSakI1tQPsrY6VZwQEifbcle
	VisM0k9ecVzdiQSR514H1f9c3wNy4bcdwlyxKW3Xnh4dFRE+3HGqnjc+n8FOun4yCFA==
X-Gm-Gg: AZFdTZcuN6U7TfQl2jPlKyx85AGC1SuEuWLQFIZIIRwL0tRpHz7Yn0eL3G6by+TX6UJ
	xrq2nRf0LzzfXsXhlhMwsK39W0/lwA02LkUfluSBBxKk28CsbFFK5kLGO2OgzpNKJWwtr3uUp0g
	z905zybEUIyWVT6SqVfREtitdrZGsa1WD48gW6cncvS2ArCgClypGMsrl9a8YowVvecfGCjxXoI
	eSbhj5+HunssWvK8kDi/SUpxBDXjsuoFZUV+EnVzzI0CSqzYra7AS+0XrWKTJWzGgLH8O8JWOGA
	g9NsA2QvkxFjwH488D26SlIgjvBgFsxoz+LYneyplE3qEcBRIHHLSCeTg0/nbUUKCNW1RdXjtZ5
	NmeoMACBgWd6jF9XFMsioxw5vrO6ufYQeSJmt6IYm4dvluIXjIV2DVNpmCJPIsUU=
X-Received: by 2002:a67:e115:0:b0:7da:dbbb:2e37 with SMTP id ada2fe7eead31-7daec7badd1mr6882430137.16.1796637733459;
        Mon, 07 Dec 2026 02:02:13 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7da:dbbb:2e37 with SMTP id ada2fe7eead31-7daec7badd1mr6882408137.16.1796637732800;
        Mon, 07 Dec 2026 02:02:12 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm23027504f8f.43.2026.12.07.02.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:02:12 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 11:01:55 +0100
Subject: [PATCH net-next 1/2] net: stmmac: implement ndo_set_rx_mode_async
 callback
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
Message-Id: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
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
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: HpjfPNwgcDIpjSTX0Ap9l_lOY9lYIOpI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX0Qi4+KcwddsT
 TSsEK9GAMOeRKLkrjy4tNK1G+4N1T5WdW92jus9bA5mGWFjrdF8+7LqA8FusVfLj3WiDqQ2czKv
 /LeGvGCGd71pcQB3LeU16Jm4XY9CvvG2Jt7jArvj2/AdfyZrzo8LXEED+VehvSy1hKTjBBGPPPT
 f1khV40K5BrPtKbn3EgP4vOB3SnoxtwM5QoisHgZkEeeQ0gf8BkZyFLOuiL4u1GREmfUbUomUVJ
 MMT4lV3K+wJ/2K5Je99NA/AAnz+7Wi8kI9W14F4PeXTL15PUt22RB0JjKDvXiVjMyR80ACHkAVU
 QOXXfwIE8M1mv4+f2V/QjseVUd5ZmfR3Gg9XrRqTqRFIvafW6ToYhybh6qH8H1vevbmKOwMxulC
 K7ljl//BZbGTgOwnZfwiQicB4xpgsRyMQWrHchFZkVeHUcmJq3d3mFOZdlPIHoQAueuVpaSoZ8d
 hKdJ6cJquWAudOYUSqQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168426 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ihdaqcQdJ__8odlECmgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: HpjfPNwgcDIpjSTX0Ap9l_lOY9lYIOpI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXyhIpyp9UcpL9
 H1mPhClyvZZoFsMdGloe9MpE9jiFnpQvqgmoZJm0PQtzKQTXB6hItLEU0Vm7I4A7Pfg5sLq5hLL
 XAxjYvDuBS8RS+NZErvZxStgiLuD4yk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029

The DesignWare MAC requires the receive clock to be running when the MAC
address and multicast hash filter registers are written. When EEE LPI is
active the PHY may stop RXC, and a filter update issued while RXC is
stopped can be lost, leaving the hardware filter out of sync with the
software address lists.

ndo_set_rx_mode() runs with bottom halves disabled, so it cannot use
phylink_rx_clk_stop_block() to keep RXC running across those register
writes (see the FIXME in stmmac_set_rx_mode()).

Switch the driver to ndo_set_rx_mode_async(), which runs in process
context under RTNL. The callback blocks PHY RXC clock-stop while it
programs the filter. Pass the unicast/multicast snapshots supplied by the
core through the mac set_filter op, so the implementations no longer walk
the live address lists without netif_addr_lock held.

Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
callers; it now takes netif_addr_lock_bh() while programming the filter
and blocks RXC clock-stop around it too.

Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 +++++----
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 ++++++----
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 +++++----
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 +++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 37 ++++++++++++----------
 7 files changed, 66 insertions(+), 46 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index aa1b62f84d07..3ad97acb5edf 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -720,13 +720,16 @@ static int sun8i_dwmac_rx_ipc_enable(struct mac_device_info *hw)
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
 
@@ -735,14 +738,14 @@ static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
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
index b3524d46863d..3a00e4a01394 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6326,23 +6326,30 @@ static void stmmac_tx_timeout(struct net_device *dev, unsigned int txqueue)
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
@@ -7582,7 +7589,7 @@ static const struct net_device_ops stmmac_netdev_ops = {
 	.ndo_change_mtu = stmmac_change_mtu,
 	.ndo_fix_features = stmmac_fix_features,
 	.ndo_set_features = stmmac_set_features,
-	.ndo_set_rx_mode = stmmac_set_rx_mode,
+	.ndo_set_rx_mode_async = stmmac_set_rx_mode_async,
 	.ndo_tx_timeout = stmmac_tx_timeout,
 	.ndo_eth_ioctl = stmmac_ioctl,
 	.ndo_get_stats64 = stmmac_get_stats64,
@@ -8666,9 +8673,7 @@ int stmmac_resume(struct device *dev)
 
 init_coalesce:
 	stmmac_init_coalesce(priv);
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_rx_mode(ndev);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_vlan_restore(priv);
 

-- 
2.56.1


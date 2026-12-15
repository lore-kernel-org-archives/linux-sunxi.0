Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331580;
	b=rZulVyUg1Z0F55PJRZwjPgku5aPqphvlqdmRk60130kirY5nf1yzndsl/So1q+un+d1/
	 pFw4IxOIjtHO9ZenE7V9WQiirQ+QgBGRydo+4UnFO82pfL4wG5TSMAJvuXhUM8AMe5YUs
	 Yg0FQyQD07zaEh8HT+6ICmVvCPpfuZopES4g9zti1GYPRKTWUh3QJFbIjflBpfjQbEWMk
	 cFKxWZuEKNo4LVgBjyEQdsdyesZvUWfPIaEKLTK0F8ZEFxONeGx9PMPhvJAvSdYd7zEiC
	 IBfcM/vmnLdzTYuN2Y4uhI/us+WYAgOODsO4Ptx+G4aPsfcDdaLsddTj0zE+vFwUIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CldAEVUoFuiLiP7cclGKicrRQrvtT+d7hZPxiOYQxoA=;
	b=RPMWcLv41mIj8PvYcTsjPsSiiHUoSpzvRB+lpkpDftSJuXOze+oGnl3f9fqLAATNpxYj
	 gnfFmrqcNM7AMQ0L9QJ16zU1fzWKT/FTJmOiyoduqqbWqj/nK+RzzCQlZEp+Cu5lFUAam
	 r8lSmfzfv+qhqOzq1g7BI6/shA/87QJbTKM/3qsba9OWH73EtsUKt0ZwdvJfJ6mIAIidQ
	 E9ISXxydASoZdwiVodmwIRBzXWT/5sf/b8jBaHuz2YM2oQhTio4EGq75ysDbMrzT2jkUD
	 AO4i6k72pkWBExW3iMITlpps+xbcWL4QYpSnwibZRdAeuDW5w521OZ6jokmBeFTLsHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RrQLVWZF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPQDX7k1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F13606A32D
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RrQLVWZF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPQDX7k1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nDkr1748462
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CldAEVUoFuiLiP7cclGKicrRQrvtT+d7hZPxiOYQxoA=; b=RrQLVWZFiTjGLmdO
	tr8e38hroR65u5QETUqd7qeNZCt0calHYQ6nNCtE4XK9PSX7vj/nOrq4VJF7aMqK
	I4IPTs79zmmjT6YQUAVWxt1/JtS7q6cChy6PhZc4QeqPqDGa9F07eL8VxziNDkYA
	6Jz4VysDMNBrJLHTiVttGK2MkdPFUU84htv0384yY0YkvU7wLbSr6pDARbrsgYh2
	yKG2NUu5j9/4fzwj8uDQcdM9/NVspyc1p05mma1Lj/0Ij4JrORZGJtR54+nieCCs
	llGqyCfs50DfwmHsbIrgxh+8Da+wEZCtW+0AS5Gvw9LKIf5Ul0HNP077s2iL03vi
	XBTnng==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma132s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:18 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f033ea9894so195978e0c.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 02:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331578; x=1797936378; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CldAEVUoFuiLiP7cclGKicrRQrvtT+d7hZPxiOYQxoA=;
        b=TPQDX7k1vmr+gnESd2DtrSp0qGdF9TC421fdYzo1xuKAPTZMTvXCZy07y43YUlMNSX
         Xt/FLRlyIbK/qNnYpHKp/ZcaM5Cr/OrAsqsS6RYuJXm9dWI1lo67EsL7xQXcvQ7D/UiL
         i40Gm0gcwAdp+ihDTB3oLu1BE094UnnVxut4oRdFIyWBGNWdyQ7587zc/9HvSrrMEHFL
         7VFolmZFMeXHX64B2yaJzC9cfFnuXb1z1Fpn0qWovwToF+A0KFuECBL/GXFyuN93YNU+
         S76JyqpNUapoY3kZrybvr4A+RsKNx2Cpf/N2Co8sfex8vzZQMrHx/ra9U8+INwDLfEhf
         VOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331578; x=1797936378;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CldAEVUoFuiLiP7cclGKicrRQrvtT+d7hZPxiOYQxoA=;
        b=wozqC/hRkZGAYpPgM39a8VtKuf1tgzMzBZb0qjzmWG+CMOtKpbwjaxPBWf1MasQfpp
         K+0Us97eMOLs0T5UXyEM2P7/XHeIzvYOu+bd4IEw1fkOuzTKoU8tE4QNpURwwyd0PdYL
         Hcw2JUhLULxDvOdS6yfl+8+JYATocpHuwqKmV54XUBuUT/Xg6HKuSS7fD4Kh3b6vPDGi
         3dY4CYx6DDi/3/Ab283Bx+UXOemP1Ij0gqA1FEDnnQdCeuu4+SDEuPSsVFkXfdmDeZhb
         A3WcQwMSC0X0p3vUTLRDVV8RENFxNygEmOY7ASqkFPTni1wLCq/KSoFoSmcnqb3HXzeT
         mNFQ==
X-Forwarded-Encrypted: i=1; AL+hErHrZUi1GKYNW/HaOfkePU0APW3Wgl4nsNOoDSSMtr4kwQZptl2oa8/+uahjMJYoCWZ5nT4UJ3CaTYK7xQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFolt1ld4+X64XnlZdHvtLxKzYj2irKF/bvb4GNnmdCpdCilOh9
	8GVYpJYCXY+4Tqz18WoeJPiEGeFjyrUcHWubGRWOrUKclUjJBpgKbcqgK8A0xp2C8qidIZZYflW
	wPkjhhxizU9+M5wpwMZUXzbWWQsnVHP+sjxUH8RqaQDe/lrRyRF8LXKOZ93gcHVa+3A==
X-Gm-Gg: AZFdTZcHl8DwhGLm2zzUENDHR8mF9khP8335wFxIZmS77Ri/R3adAx4qvTsxackUO1f
	qS8rImjUBGYheV9ps4yxTHQ9LhqafIb+FITKuVpFQAvrIO/1r91itGJK9M0iriak39mbJ+PcTGq
	ISWawCG0uFKRp7kgFkGknUAAU3enO7hrQ2JU+BbLIcRfcO5+04YuYoQ+y8rSUVbDxsv43v0E8w4
	i4YFSh8ppv6uVNMkG7JH14UW8RGMSjTSR33gd42OGYuaEtl/0KpyprFTbWvAP14Bm6T2rzFupYY
	+vKQwcQhsnvaQXBhkPA/bw6fjp4mh9K75lGPh/Vo8CZUIpjEOzTK8mOoMPq0bkuK4to+EK8Nt5r
	WD2b+Jf0drxBmdp3RWnVnx2fOZUxIfmMVewXoiPsaJnVr6rKNlqTVR3F9vvlMFxYQ+gDL0a9pu/
	I=
X-Received: by 2002:a05:6102:160c:b0:7cc:2cd0:e74f with SMTP id ada2fe7eead31-7db8e1e02a3mr3758565137.30.1797331577927;
        Tue, 15 Dec 2026 02:46:17 -0800 (PST)
X-Received: by 2002:a05:6102:160c:b0:7cc:2cd0:e74f with SMTP id ada2fe7eead31-7db8e1e02a3mr3758547137.30.1797331577283;
        Tue, 15 Dec 2026 02:46:17 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm2919259f8f.42.2026.12.15.02.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:16 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:01 +0100
Subject: [PATCH net-next v3 1/3] net: stmmac: implement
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
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-1-1abd8c0394ad@oss.qualcomm.com>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX2ADpROix/DlL
 Q8woPP47f7IFvvpWH9w9UghrJUTxxADqlq6It//JchSj6WqcOLwXp+sPVzVaO2w2aIkYW7huTlv
 iHJwiQpirKwtv+Vwtl3Y1az1QfxOVHw=
X-Proofpoint-GUID: FPmG9eAbWVDtUmZ7ANyAbb9K-GAjI0s7
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b211a7a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2tcU7OmiIZABiOSBUXkA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXzRvT2Q+SLKaj
 8X0LG9QC0OFCEYwgVrmM+XonStfZyw6mZoFpY8FRBfi6diSE0LZDct7WY9rtGOxEa6vFg1ek+xG
 Biwl0I77q/IZQ0ep9oPi/rtrJAMtmTdRakgtxwg+BL7oVSpDkUjgYodWtc77a53MrYhCk33QBS/
 5lCT9i/0vAb5byR/bMcUzitijbSI6X9RlgNIzGxMo9lfZtBE7OEYjmmBpp2E3u1Ho1bwxZAhvPd
 nkuQ0mu7BaCo9V6CxuxeOyWgmtVRzm4rDHNGsFSwtXMPGc95mxyL0XY+xf9/IELvvGQn5g4U5QW
 gvCQW0YQObUEeT6YdtmBSETkzuiqbA9gWeNP7Z1C4sbvNepg5TdKGRMLYusjCcQ0xEi7oz7DsPQ
 DVNb5vNpSV+6RcnvXRrzWNekiQFGDzWU4itzpeZ54uW9twVWQesmREGvucsHm0HgOvOnkI6vaO8
 jQVuU0xUBqsUmofOoLQ==
X-Proofpoint-ORIG-GUID: FPmG9eAbWVDtUmZ7ANyAbb9K-GAjI0s7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

The DesignWare MAC requires the receive clock to be running when the MAC
address and multicast hash filter registers are written. When EEE LPI is
active the PHY may stop RXC, and a filter update issued while RXC is
stopped can be lost, leaving the hardware filter out of sync with the
software address lists. Commit c171e679ee66 ("net: stmmac: Disable EEE RX
clock stop when VLAN is enabled") keeps RXC running only when VLAN
features are enabled, so on other configurations the PHY may still stop
RXC while the filter is being programmed.

ndo_set_rx_mode() is called in atomic context under netif_addr_lock_bh(),
while phylink_rx_clk_stop_block() requires RTNL and may sleep (MDIO
access), so the RXC clock-stop cannot be blocked around those register
writes.

Switch the driver to ndo_set_rx_mode_async(), which runs in process
context under RTNL. The callback blocks PHY RXC clock-stop while it
programs the filter. The async callback runs without netif_addr_lock
held, so pass the unicast/multicast snapshots supplied by the core
through the mac set_filter op instead of walking the live dev->uc/dev->mc
lists. This addresses the FIXME in stmmac_set_rx_mode(), which this patch
removes.

Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
callers; it now takes netif_addr_lock_bh() while programming the filter
and blocks RXC clock-stop around it too. Callers must hold RTNL.

The async callback runs from the unfreezable netdev work under RTNL and
does not take priv->lock, so it could otherwise run concurrently with
stmmac_suspend() and access the MAC and the MDIO bus after the hardware
has been torn down. Take RTNL in stmmac_suspend() before priv->lock and
hold it across the teardown and phylink_suspend(), matching the lock
order in stmmac_resume(). A pending rx-mode update then sees the detached
device and is skipped, and resume reprograms the filter.

The ethtool -t MAC filter selftests change the address lists while
holding RTNL, so with this change the deferred rx-mode update cannot run
before their loopback checks. This is addressed in the next patch.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++++----
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++++----
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++++----
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 40 +++++++++++++---------
 7 files changed, 68 insertions(+), 47 deletions(-)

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
index d458bb177bba..43d9df4fcf78 100644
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
index 889e3975fe1c..10ad63211c1e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6328,23 +6328,30 @@ static void stmmac_tx_timeout(struct net_device *dev, unsigned int txqueue)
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
@@ -7573,7 +7580,7 @@ static const struct net_device_ops stmmac_netdev_ops = {
 	.ndo_change_mtu = stmmac_change_mtu,
 	.ndo_fix_features = stmmac_fix_features,
 	.ndo_set_features = stmmac_set_features,
-	.ndo_set_rx_mode = stmmac_set_rx_mode,
+	.ndo_set_rx_mode_async = stmmac_set_rx_mode_async,
 	.ndo_tx_timeout = stmmac_tx_timeout,
 	.ndo_eth_ioctl = stmmac_ioctl,
 	.ndo_get_stats64 = stmmac_get_stats64,
@@ -8497,6 +8504,8 @@ int stmmac_suspend(struct device *dev)
 	if (!ndev || !netif_running(ndev))
 		goto suspend_bsp;
 
+	rtnl_lock();
+
 	mutex_lock(&priv->lock);
 
 	netif_device_detach(ndev);
@@ -8527,7 +8536,6 @@ int stmmac_suspend(struct device *dev)
 
 	mutex_unlock(&priv->lock);
 
-	rtnl_lock();
 	phylink_suspend(priv->phylink, !!priv->wolopts);
 	rtnl_unlock();
 
@@ -8661,9 +8669,7 @@ int stmmac_resume(struct device *dev)
 
 init_coalesce:
 	stmmac_init_coalesce(priv);
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_rx_mode(ndev);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_vlan_restore(priv);
 

-- 
2.56.1

